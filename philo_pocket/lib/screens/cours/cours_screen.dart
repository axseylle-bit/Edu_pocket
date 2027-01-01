import 'dart:ui' show ImageFilter;
import '../auth/mobile_money_payment_modal.dart';
import '../../modules/payments/payment_settings_service.dart';
import '../../modules/payments/socrate_announcement_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/models/programmes_officiels.dart';
import '../../core/models/socrate_access_policy.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/math_text_formatter.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

class CoursScreen extends ConsumerStatefulWidget {
  final String? initialNiveau;
  final String? initialDiscipline;
  final String? initialPole;
  final String? initialSerie;
  final bool embeddedInShell;
  final DateTime? referenceDate;

  const CoursScreen({
    super.key,
    this.initialNiveau,
    this.initialDiscipline,
    this.initialPole,
    this.initialSerie,
    this.embeddedInShell = false,
    this.referenceDate,
  });

  @override
  ConsumerState<CoursScreen> createState() => _CoursScreenState();
}

class _CoursScreenState extends ConsumerState<CoursScreen> {
  // Pôle actif : 'science', 'litterature', 'economie', 'arts_sport', ou 'philo'
  late String _pole;
  // Discipline active : 'maths', 'pc', 'svt', 'francais', 'anglais', 'espagnol', 'allemand', 'chinois', 'arabe', 'fang', 'punu', 'myene', 'philo'
  late String _discipline;
  // Classe active pour les sciences / maths : '3ème', '4ème', '5ème', '6ème'
  late String _niveau;
  // Classe active pour la philosophie : '1ère' ou 'Tle'
  String _niveauPhilo = 'Tle';
  // Série active pour la philosophie : 'A', 'B', 'CD', 'STMG'
  String _seriePhilo = 'A';

  String _effectiveScienceSerie() {
    final n = _niveau.trim().toUpperCase();
    if (n.contains('LE')) return 'LE';
    if (n.contains('A1')) return 'A1';
    if (n.contains('A2')) return 'A2';
    if (RegExp(r'\bB\b').hasMatch(n)) return 'B';
    if (RegExp(r'\bC\b').hasMatch(n)) return 'C';
    if (RegExp(r'\bD\b').hasMatch(n)) return 'D';
    if (RegExp(r'\bS\b').hasMatch(n) || n.contains('SI')) return 'S';
    return _seriePhilo;
  }

  final List<Map<String, String>> _seriesPhilo = [
    {'id': 'A', 'label': 'Séries A1-A2 (Lettres · 8h/3h)'},
    {'id': 'B', 'label': 'Série B (SES · 5h/2h)'},
    {'id': 'CD', 'label': 'Séries C & D / 1ère S (3h/2h)'},
    {'id': 'SI', 'label': 'Séries SI – STI – STL (3h/2h)'},
    {'id': 'STMG', 'label': 'Filière STMG (Gestion · 3h)'},
    {'id': 'PRO', 'label': 'Filières PRO (TCG-TGA-STG · 2h)'},
  ];
  bool _isLoading = true;
  List<String> _readCourses = [];

  final List<Map<String, String>> _classesSciences = [
    {'id': '6ème', 'label': '6ème'},
    {'id': '5ème', 'label': '5ème'},
    {'id': '4ème', 'label': '4ème'},
    {'id': '3ème', 'label': '3ème (BEPC)'},
    {'id': '2nde LE', 'label': '2nde LE'},
    {'id': '2nde S', 'label': '2nde S'},
    {'id': '1ère A1', 'label': '1ère A1'},
    {'id': '1ère A2', 'label': '1ère A2'},
    {'id': '1ère B', 'label': '1ère B'},
    {'id': '1ère S', 'label': '1ère S'},
    {'id': 'Tle A1', 'label': 'Tle A1 (Bac)'},
    {'id': 'Tle A2', 'label': 'Tle A2 (Bac)'},
    {'id': 'Tle B', 'label': 'Tle B (Bac)'},
    {'id': 'Tle C', 'label': 'Tle C (Bac)'},
    {'id': 'Tle D', 'label': 'Tle D (Bac)'},
  ];

  final List<Map<String, String>> _classesLitterature = [
    {'id': '6ème', 'label': '6ème'},
    {'id': '5ème', 'label': '5ème'},
    {'id': '4ème', 'label': '4ème'},
    {'id': '3ème', 'label': '3ème (BEPC)'},
    {'id': '2nde', 'label': '2nde'},
    {'id': '1ère', 'label': '1ère'},
    {'id': 'Tle', 'label': 'Terminale (Bac)'},
  ];

  @override
  void initState() {
    super.initState();
    // Par défaut, si initialDiscipline est spécifié, on l'utilise
    var initDisc = widget.initialDiscipline?.toLowerCase() ?? '';
    var initPole = widget.initialPole?.toLowerCase() ?? '';

    // L'onglet Cours de la navigation principale crée CoursScreen sans
    // paramètres. Dans ce cas, utiliser le profil de l'élève au lieu de
    // retomber systématiquement sur la philosophie.
    if (initDisc.isEmpty && initPole.isEmpty) {
      try {
        final student = ProviderScope.containerOf(
          context,
          listen: false,
        ).read(studentProvider);
        if (student.isTechnicalStream) {
          initPole = 'technique';
          initDisc = student.serie.trim().isNotEmpty
              ? student.serie.trim().toLowerCase()
              : 'technique';
        } else {
          switch (student.primaryGeneralPole) {
            case 'science':
              initPole = 'science';
              initDisc = 'maths';
            case 'litterature':
              initPole = 'litterature';
              initDisc = 'francais';
            case 'economie':
              initPole = 'economie';
              initDisc = 'histoire_geo';
            case 'arts_sport':
              initPole = 'arts_sport';
              initDisc = 'eps';
          }
        }
      } catch (_) {
        // CoursScreen reste utilisable dans les tests ou hors ProviderScope.
      }
    }

    if (initPole.contains('arts_sport') ||
        initDisc == 'eps' ||
        initDisc.contains('arts_plastiques') ||
        initDisc == 'dessin' ||
        initDisc == 'musique' ||
        initDisc == 'theatre' ||
        initDisc.contains('dramatique')) {
      _pole = 'arts_sport';
      if (initDisc.contains('plastique') || initDisc == 'dessin') {
        _discipline = 'arts_plastiques';
      } else if (initDisc == 'musique') {
        _discipline = 'musique';
      } else if (initDisc == 'theatre' || initDisc.contains('dramatique')) {
        _discipline = 'theatre';
      } else {
        _discipline = 'eps';
      }
    } else if (initPole.contains('economie') ||
        initPole.contains('économie') ||
        initDisc.contains('histoire') ||
        initDisc.contains('geo') ||
        initDisc == 'ses' ||
        initDisc.contains('familiale')) {
      _pole = 'economie';
      if (initDisc.contains('histoire') || initDisc.contains('geo')) {
        _discipline = 'histoire_geo';
      } else if (initDisc.contains('familiale')) {
        _discipline = 'eco_familiale';
      } else if (initDisc == 'ses' ||
          initDisc.contains('economie') ||
          initDisc.contains('économie')) {
        _discipline = 'ses';
      } else {
        _discipline = 'histoire_geo';
      }
    } else if (initPole.contains('litt') ||
        initDisc.contains('franc') ||
        initDisc.contains('litt') ||
        initDisc.contains('anglais') ||
        initDisc.contains('espagnol') ||
        initDisc.contains('allemand') ||
        initDisc.contains('chinois') ||
        initDisc.contains('mandarin') ||
        initDisc.contains('arabe') ||
        initDisc.contains('arabic') ||
        initDisc.contains('fang') ||
        initDisc.contains('punu') ||
        initDisc.contains('yipunu') ||
        initDisc.contains('myene') ||
        initDisc.contains('myènè') ||
        initDisc.contains('omyene') ||
        initDisc.contains('omyènè') ||
        initDisc.contains('german') ||
        initDisc.contains('deutsch')) {
      _pole = 'litterature';
      if (initDisc.contains('anglais') || initDisc.contains('english')) {
        _discipline = 'anglais';
      } else if (initDisc.contains('espagnol')) {
        _discipline = 'espagnol';
      } else if (initDisc.contains('allemand') ||
          initDisc.contains('german') ||
          initDisc.contains('deutsch')) {
        _discipline = 'allemand';
      } else if (initDisc.contains('chinois') || initDisc.contains('mandarin')) {
        _discipline = 'chinois';
      } else if (initDisc.contains('arabe') || initDisc.contains('arabic')) {
        _discipline = 'arabe';
      } else if (initDisc.contains('fang')) {
        _discipline = 'fang';
      } else if (initDisc.contains('punu') || initDisc.contains('yipunu')) {
        _discipline = 'punu';
      } else if (initDisc.contains('myene') ||
          initDisc.contains('myènè') ||
          initDisc.contains('omyene') ||
          initDisc.contains('omyènè')) {
        _discipline = 'myene';
      } else {
        _discipline = 'francais';
      }
    } else if (initPole.contains('philo') || initDisc.contains('philo')) {
      _pole = 'philo';
      _discipline = 'philo';
    } else if (initPole.contains('tech') ||
        initDisc == 'technique' ||
        RegExp(r'^(f[1-4]|g[1-3]|stmg|sti|stl|ti|tga|tcg|mva|cet|cap|bois|maintenance|transit)$')
            .hasMatch(initDisc)) {
      _pole = 'technique';
      _discipline = initDisc.isNotEmpty ? initDisc : 'technique';
    } else if (initPole.contains('science') ||
        initDisc.contains('pc') ||
        initDisc.contains('physique') ||
        initDisc.contains('svt') ||
        initDisc.contains('bio') ||
        initDisc.contains('terre') ||
        initDisc.contains('math')) {
      _pole = 'science';
      if (initDisc.contains('pc') || initDisc.contains('physique')) {
        _discipline = 'pc';
      } else if (initDisc.contains('svt') ||
          initDisc.contains('bio') ||
          initDisc.contains('terre')) {
        _discipline = 'svt';
      } else {
        _discipline = 'maths';
      }
    } else if (initDisc.isNotEmpty || initPole.isNotEmpty) {
      // Une discipline explicitement demandée sans programme dédié reste
      // isolée dans son propre espace en préparation : jamais de repli Philo.
      _pole = initPole.isNotEmpty ? initPole : 'autre';
      _discipline = initDisc.isNotEmpty ? initDisc : _pole;
    } else {
      // Défaut neutre quand aucun contexte n'est fourni : Mathématiques (Pôle Sciences),
      // car PhiloPocket dispose déjà de son espace dédié (/philo-pocket).
      _pole = 'science';
      _discipline = 'maths';
    }

    _niveau = widget.initialNiveau ?? (_discipline == 'philo' ? 'Tle' : '3ème');
    if (widget.initialNiveau != null &&
        (widget.initialNiveau!.contains('1') ||
            widget.initialNiveau!.toLowerCase().contains('prem'))) {
      _niveauPhilo = '1ère';
    } else {
      _niveauPhilo = 'Tle';
    }
    if (widget.initialSerie != null && widget.initialSerie!.trim().isNotEmpty) {
      final serInit = widget.initialSerie!.trim().toUpperCase();
      if (serInit == 'SI' ||
          serInit == 'STMG' ||
          serInit == 'PRO' ||
          serInit == 'A' ||
          serInit == 'B' ||
          serInit == 'CD') {
        _seriePhilo = serInit;
      }
    }
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final data = await SupabaseService().getStudentProfile();
      if (data != null) {
        if (mounted) {
          final niv = data['niveau'] as String?;
          if (niv != null && niv.isNotEmpty && widget.initialNiveau == null) {
            _niveau = niv;
            if (niv.contains('1') || niv.toLowerCase().contains('prem')) {
              _niveauPhilo = '1ère';
            } else if (niv.contains('T') ||
                niv.toLowerCase().contains('term')) {
              _niveauPhilo = 'Tle';
            }
          }
          final s = (data['serie'] as String?)?.toUpperCase() ?? '';
          if (s.startsWith('A')) {
            _seriePhilo = 'A';
          } else if (s.startsWith('B') && !s.contains('BAC')) {
            _seriePhilo = 'B';
          } else if (s.contains('STMG') ||
              s.contains('CFE') ||
              s.contains('CGRH') ||
              s.contains('GSI') ||
              s.startsWith('G')) {
            _seriePhilo = 'STMG';
          } else if (s.contains('PRO') ||
              s.contains('TCG') ||
              s.contains('TGA') ||
              s.contains('STG') ||
              s.contains('CET')) {
            _seriePhilo = 'PRO';
          } else if (s.contains('SI') ||
              s.contains('STI') ||
              s.contains('STL') ||
              s.startsWith('F') ||
              s == 'TI') {
            _seriePhilo = 'SI';
          } else if (s.startsWith('C') ||
              s.startsWith('D') ||
              s.startsWith('S')) {
            _seriePhilo = 'CD';
          }
          setState(() {});
        }
      }

      final readCourses = await SupabaseService().getReadCourses(
        discipline: _discipline,
        niveau: _niveau,
      );
      if (mounted) {
        setState(() {
          _readCourses = readCourses;
        });
      }
    } catch (e) {
      debugPrint('Erreur de chargement du profil: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _getSubscriptionDiscipline() {
    if (_discipline == 'philo') return 'philo';
    if (_pole == 'technique') return 'technique';
    if (_pole == 'arts_sport') return 'arts_sport';
    if (_pole == 'litterature') return 'litterature';
    if (_pole == 'economie') return 'economie';
    return 'science';
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: EduAppBar(
          title: const Text('Mes Cours'),
          showBackButton: !widget.embeddedInShell,
          fallbackRoute: '/hub?view=disciplines',
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    // Récupération hermétique des cours selon la discipline choisie
    final Map<String, List<String>> t1;
    final Map<String, List<String>> t2;
    final Map<String, List<String>> t3;

    if (_pole == 'arts_sport' || _pole == 'technique' || _pole == 'autre') {
      // Aucun programme standardisé de ces disciplines n'est encore embarqué.
      // Les supports sont accessibles dans les ressources IPN / bibliothèque.
      t1 = const {};
      t2 = const {};
      t3 = const {};
    } else if (_discipline == 'philo') {
      final isPremiere = _niveauPhilo.contains('1') ||
          _niveauPhilo.toLowerCase().contains('prem');
      if (isPremiere) {
        t1 = ProgrammeOfficiel.getPhilosophiePremiereNotions(1,
            serie: _seriePhilo);
        t2 = ProgrammeOfficiel.getPhilosophiePremiereNotions(2,
            serie: _seriePhilo);
        t3 = ProgrammeOfficiel.getPhilosophiePremiereNotions(3,
            serie: _seriePhilo);
      } else {
        t1 = ProgrammeOfficiel.getPhilosophieTerminaleNotions(1,
            serie: _seriePhilo);
        t2 = ProgrammeOfficiel.getPhilosophieTerminaleNotions(2,
            serie: _seriePhilo);
        t3 = ProgrammeOfficiel.getPhilosophieTerminaleNotions(3,
            serie: _seriePhilo);
      }
    } else if (_discipline == 'histoire_geo') {
      t1 = ProgrammeOfficiel.getHistoireGeoNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getHistoireGeoNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getHistoireGeoNotions(_niveau, 3);
    } else if (_discipline == 'ses') {
      t1 = ProgrammeOfficiel.getSesNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getSesNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getSesNotions(_niveau, 3);
    } else if (_discipline == 'eco_familiale') {
      t1 = ProgrammeOfficiel.getEconomieFamilialeNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getEconomieFamilialeNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getEconomieFamilialeNotions(_niveau, 3);
    } else if (_discipline == 'pc') {
      t1 = ProgrammeOfficiel.getPhysiqueChimieNotions(_niveau, 1, serie: _seriePhilo);
      t2 = ProgrammeOfficiel.getPhysiqueChimieNotions(_niveau, 2, serie: _seriePhilo);
      t3 = ProgrammeOfficiel.getPhysiqueChimieNotions(_niveau, 3, serie: _seriePhilo);
    } else if (_discipline == 'svt') {
      t1 = ProgrammeOfficiel.getSvtNotions(_niveau, 1, serie: _seriePhilo);
      t2 = ProgrammeOfficiel.getSvtNotions(_niveau, 2, serie: _seriePhilo);
      t3 = ProgrammeOfficiel.getSvtNotions(_niveau, 3, serie: _seriePhilo);
    } else if (_discipline == 'francais' || _discipline == 'litterature') {
      t1 = ProgrammeOfficiel.getFrancaisNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getFrancaisNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getFrancaisNotions(_niveau, 3);
    } else if (_discipline == 'anglais') {
      t1 = ProgrammeOfficiel.getAnglaisNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getAnglaisNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getAnglaisNotions(_niveau, 3);
    } else if (_discipline == 'espagnol') {
      t1 = ProgrammeOfficiel.getEspagnolNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getEspagnolNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getEspagnolNotions(_niveau, 3);
    } else if (_discipline == 'allemand') {
      t1 = ProgrammeOfficiel.getAllemandNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getAllemandNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getAllemandNotions(_niveau, 3);
    } else if (_discipline == 'chinois') {
      t1 = ProgrammeOfficiel.getChinoisNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getChinoisNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getChinoisNotions(_niveau, 3);
    } else if (_discipline == 'arabe') {
      t1 = ProgrammeOfficiel.getArabeNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getArabeNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getArabeNotions(_niveau, 3);
    } else if (_discipline == 'fang') {
      t1 = ProgrammeOfficiel.getFangNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getFangNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getFangNotions(_niveau, 3);
    } else if (_discipline == 'punu') {
      t1 = ProgrammeOfficiel.getPunuNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getPunuNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getPunuNotions(_niveau, 3);
    } else if (_discipline == 'myene') {
      t1 = ProgrammeOfficiel.getMyeneNotions(_niveau, 1);
      t2 = ProgrammeOfficiel.getMyeneNotions(_niveau, 2);
      t3 = ProgrammeOfficiel.getMyeneNotions(_niveau, 3);
    } else if (_discipline == 'maths') {
      // Mathématiques strictes
      t1 = ProgrammeOfficiel.getMathematiquesNotions(_niveau, 1, serie: _seriePhilo);
      t2 = ProgrammeOfficiel.getMathematiquesNotions(_niveau, 2, serie: _seriePhilo);
      t3 = ProgrammeOfficiel.getMathematiquesNotions(_niveau, 3, serie: _seriePhilo);
    } else {
      // Toute discipline sans programme embarqué reste isolée (0 chapitre)
      // au lieu de basculer sur les Mathématiques ou la Philosophie.
      t1 = const {};
      t2 = const {};
      t3 = const {};
    }

    final totalCourses =
        t1.values.fold<int>(0, (prev, list) => prev + list.length) +
            t2.values.fold<int>(0, (prev, list) => prev + list.length) +
            t3.values.fold<int>(0, (prev, list) => prev + list.length);

    final titleHeader = _discipline == 'philo'
        ? 'Philo Pocket · Vaisseau Amiral Solo'
        : _pole == 'technique'
            ? '${_disciplineLabel(_discipline)} · Technique & Pro'
            : _pole == 'arts_sport'
                ? '${_disciplineLabel(_discipline)} · $_niveau'
                : _pole == 'litterature'
                    ? 'Pôle Littérature et Langues · ${_disciplineLabel(_discipline == 'litterature' ? 'francais' : _discipline)} · $_niveau'
                    : _pole == 'economie'
                        ? '${_disciplineLabel(_discipline)} · $_niveau'
                        : (_discipline == 'pc'
                            ? 'Physique-Chimie · $_niveau'
                            : _discipline == 'svt'
                                ? 'S.V.T. · $_niveau'
                                : _discipline == 'maths'
                                    ? 'Mathématiques · $_niveau'
                                    : _disciplineLabel(_discipline));

    final studentState = ref.watch(studentProvider);
    final hasFullAccess = studentState.canInspectAllCourses;

    final backFallback = _discipline == 'philo'
        ? '/philo-pocket'
        : '/discipline-space?discipline=$_discipline&pole=$_pole';

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(titleHeader),
        centerTitle: true,
        showBackButton: !widget.embeddedInShell,
        fallbackRoute: backFallback,
        breadcrumbs: widget.embeddedInShell
            ? null
            : [
                const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
                if (_discipline == 'philo')
                  const EduBreadcrumbItem('Philosophie', route: '/philo-pocket')
                else
                  EduBreadcrumbItem(
                    _disciplineLabel(_discipline),
                    route: '/discipline-space?discipline=$_discipline&pole=$_pole',
                  ),
                const EduBreadcrumbItem('Cours'),
              ],
        actions: [
          IconButton(
            tooltip: hasFullAccess
                ? 'Offres & Paliers de formation (Super Admin)'
                : 'Offres & Paliers de formation',
            icon: const Icon(Icons.workspace_premium_rounded,
                color: Colors.amber),
            onPressed: () => (_pole == 'economie' ||
                    _pole == 'litterature' ||
                    _pole == 'arts_sport')
                ? context.push(Uri(
                    path: '/subscription',
                    queryParameters: {
                      'discipline': _getSubscriptionDiscipline(),
                    },
                  ).toString())
                : _showTiersComparisonModal(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        children: [
          // 1. EN-TÊTE OU SÉLECTEUR DU PÔLE
          if (_discipline == 'philo') ...[
            _buildPhiloSoloHeaderCard(),
          ] else if (_pole == 'technique' || _pole == 'autre') ...[
            _buildDisciplinePreparationHeader(),
          ] else if (_pole == 'arts_sport') ...[
            _buildArtsSportDisciplineTabs(),
          ] else if (_pole == 'litterature') ...[
            _buildLitteratureDisciplineTabs(),
          ] else if (_pole == 'economie') ...[
            _buildEconomyDisciplineTabs(),
          ] else ...[
            _buildScienceDisciplineTabs(),
            if (_pole == 'science') ...[
              const SizedBox(height: 12),
              _buildScientificInventionsBanner(context),
            ],
          ],

          const SizedBox(height: 14),
          // 2. BANNIÈRE OFFRES & PALIERS DE FORMATION (masquée pour Contributeurs, DPF et IP hors Super Admin)
          if (hasFullAccess ||
              (!studentState.isContributor &&
                  !studentState.isDpfDirector &&
                  !studentState.isIpInspector)) ...[
            _buildSubscriptionBanner(context, isAdminView: hasFullAccess),
            if (!hasFullAccess &&
                (_discipline == 'philo' &&
                        SocrateAccessPolicy.shouldShowSocrateNotice(
                            studentState) ||
                    const {'maths', 'pc', 'svt'}.contains(_discipline) &&
                        SocrateAccessPolicy.shouldShowScienceNotice(
                            studentState, _discipline))) ...[
              const SizedBox(height: 12),
              SocrateAnnouncementCard(
                hasPaidInscription:
                    SocrateAccessPolicy.hasPaidSocrateInscription(
                  studentState.activePalierKeys,
                ),
                now: widget.referenceDate,
                compact: true,
              ),
            ],
          ],

          const SizedBox(height: 14),

          // 3. SÉLECTEUR DE CLASSE (Première / Terminale en Philo ; Collège en Sciences)
          if (_discipline == 'philo') ...[
            _buildPhiloClassSelector(),
            const SizedBox(height: 14),
          ] else if (_pole != 'technique' &&
              _pole != 'arts_sport' &&
              _pole != 'autre') ...[
            _buildCollegeClassSelector(),
            const SizedBox(height: 14),
          ],

          // Résumé du compteur de cours
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '$totalCourses chapitres au programme',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _discipline == 'philo'
                          ? AppColors.primary.withValues(alpha: 0.1)
                          : const Color(0xFF00897B).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _discipline == 'philo'
                          ? 'Socle Philo Gabon'
                          : 'Paliers Socle IPN ($_niveau)',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: _discipline == 'philo'
                            ? AppColors.primary
                            : const Color(0xFF00897B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (totalCourses > 0) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progression dans ${_disciplineLabel(_discipline)} : ${_readCourses.length.clamp(0, totalCourses)} / $totalCourses',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 5),
                  LinearProgressIndicator(
                    value: (_readCourses.length / totalCourses).clamp(0.0, 1.0),
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 10),

          // 4. LISTE DES COURS PAR TRIMESTRE (ou état "En préparation")
          if (totalCourses == 0)
            _buildEmptyPreparationCard(context)
          else ...[
            _buildTrimestreSection(context, '1er Trimestre', t1, trimestre: 1),
            _buildTrimestreSection(context, '2e Trimestre', t2, trimestre: 2),
            _buildTrimestreSection(context, '3e Trimestre', t3, trimestre: 3),
          ],
        ],
      ),
    );
  }

  Widget _buildDisciplinePreparationHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.techBlueprintDark.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.precision_manufacturing_rounded,
              color: AppColors.techBlueprintDark,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _disciplineLabel(_discipline),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _pole == 'technique'
                      ? 'Filière Enseignement Technique & Professionnel'
                      : 'Espace disciplinaire dédié',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyPreparationCard(BuildContext context) {
    final isTech = _pole == 'technique';
    final label = _disciplineLabel(_discipline);
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.hourglass_top_rounded, color: Colors.amber.shade800),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Cours de $label en préparation',
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Les fiches rédigées de cette discipline sont en cours d’intégration avec nos enseignants contributeurs. En attendant, accède aux progressions officielles IPN ou révise avec ALECKSE.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textMuted,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: () => context.push(
                  Uri(
                    path: '/ipn',
                    queryParameters: {
                      'discipline': _discipline,
                      'pole': _pole,
                      'order': isTech ? 'technique' : 'general',
                    },
                  ).toString(),
                ),
                icon: const Icon(Icons.route_rounded, size: 18),
                label: const Text('Progressions IPN'),
              ),
              if (isTech)
                OutlinedButton.icon(
                  onPressed: () => context.push('/library?cycle=technique'),
                  icon: const Icon(Icons.menu_book_rounded, size: 18),
                  label: const Text('Mémentos Techniques'),
                ),
              OutlinedButton.icon(
                onPressed: () => context.push(
                  Uri(
                    path: '/chat',
                    queryParameters: {'subject': label},
                  ).toString(),
                ),
                icon: const Icon(Icons.smart_toy_rounded, size: 18),
                label: const Text('Demander à ALECKSE'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhiloSoloHeaderCard() {
    final isStudentPhiloOnly = ref.watch(studentProvider).isStudentPhiloOnlyMode;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.25),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.account_balance_rounded,
                    color: Colors.amber, size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Philo Pocket · Vaisseau Amiral Solo',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Matière autonome phare · Notions constitutives de la progression',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!isStudentPhiloOnly) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    _pole = 'science';
                    _discipline = 'maths';
                    _niveau = '3ème';
                  });
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.science_rounded,
                          color: Colors.cyanAccent, size: 14),
                      SizedBox(width: 5),
                      Text(
                        'Pôle Sciences ➔',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  setState(() {
                    _pole = 'litterature';
                    _discipline = 'francais';
                    _niveau = '3ème';
                  });
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.menu_book_rounded,
                          color: Color(0xFFFFB74D), size: 14),
                      SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          'Pôle Littérature et Langues ➔',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  setState(() {
                    _pole = 'economie';
                    _discipline = 'histoire_geo';
                    _niveau = '3ème';
                  });
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.trending_up_rounded,
                          color: Color(0xFF81C784), size: 14),
                      SizedBox(width: 5),
                      Text(
                        'Pôle Économie ➔',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  setState(() {
                    _pole = 'arts_sport';
                    _discipline = 'eps';
                    _niveau = '3ème';
                  });
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.palette_rounded,
                          color: Color(0xFFCE93D8), size: 14),
                      SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          'Pôle Arts, Culture et EPS ➔',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          ],
        ],
      ),
    );
  }

  Widget _buildScientificInventionsBanner(BuildContext context) {
    final routeParam = switch (_discipline) {
      'maths' => '?discipline=maths&lock=1',
      'pc' => '?discipline=physique_chimie&lock=1',
      'svt' => '?discipline=svt&lock=1',
      'histoire_geo' => '?discipline=histoire&lock=1',
      _ => '',
    };
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: const Key('cours_scientific_inventions_banner'),
        borderRadius: BorderRadius.circular(18),
        onTap: () => context.push('/chat-scientifiques$routeParam'),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1E56A0), Color(0xFF0F766E)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Row(
            children: [
              Icon(Icons.forum_rounded, color: Colors.white, size: 22),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chat des Scientifiques · APC & Persévérance',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Dialogue avec les pionniers de ta progression IPN',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded,
                  color: Colors.white, size: 14),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScienceDisciplineTabs() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF00897B).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.science_rounded,
                    size: 18, color: Color(0xFF00897B)),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'PÔLE SCIENTIFIQUE (Séries C & D)',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00897B),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              // Tab 1 : Mathématiques
              Expanded(
                child: _disciplineButton(
                  id: 'maths',
                  label: '📏 Maths',
                  isSelected: _discipline == 'maths',
                  activeColor: const Color(0xFF00897B),
                ),
              ),
              const SizedBox(width: 6),
              // Tab 2 : Physique-Chimie
              Expanded(
                child: _disciplineButton(
                  id: 'pc',
                  label: '⚡ Physique',
                  isSelected: _discipline == 'pc',
                  activeColor: Colors.blue.shade700,
                ),
              ),
              const SizedBox(width: 6),
              // Tab 3 : S.V.T.
              Expanded(
                child: _disciplineButton(
                  id: 'svt',
                  label: '🧬 S.V.T.',
                  isSelected: _discipline == 'svt',
                  activeColor: Colors.green.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(height: 1),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              alignment: WrapAlignment.spaceBetween,
              children: [
                if (!ref.watch(studentProvider).isStudentPhiloOnlyMode)
                InkWell(
                  onTap: () {
                    setState(() {
                      _pole = 'litterature';
                      _discipline = 'francais';
                      _niveau = '3ème';
                    });
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.menu_book_rounded,
                            size: 14, color: Color(0xFFE65100)),
                        SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            'Pôle Littérature et Langues ➔',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE65100),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      _pole = 'philo';
                      _discipline = 'philo';
                    });
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_stories,
                            size: 14, color: AppColors.primary),
                        SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            'Philo Pocket ➔',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLitteratureDisciplineTabs() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE65100).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.menu_book_rounded,
                    size: 18, color: Color(0xFFE65100)),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'PÔLE LITTÉRATURE ET LANGUES',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE65100),
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              // Tab 1 : Français & Lettres
              Expanded(
                child: _disciplineButton(
                  id: 'francais',
                  label: '📖 Français',
                  isSelected: _discipline == 'francais',
                  activeColor: const Color(0xFFE65100),
                ),
              ),
              const SizedBox(width: 6),
              // Tab 2 : Anglais LV1
              Expanded(
                child: _disciplineButton(
                  id: 'anglais',
                  label: '🇬🇧 Anglais',
                  isSelected: _discipline == 'anglais',
                  activeColor: Colors.indigo.shade700,
                ),
              ),
              const SizedBox(width: 6),
              // Tab 3 : Espagnol LV2
              Expanded(
                child: _disciplineButton(
                  id: 'espagnol',
                  label: '🇪🇸 Espagnol',
                  isSelected: _discipline == 'espagnol',
                  activeColor: Colors.deepPurple.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              // Tab 4 : Allemand LV2
              Expanded(
                child: _disciplineButton(
                  id: 'allemand',
                  label: '🇩🇪 Allemand',
                  isSelected: _discipline == 'allemand',
                  activeColor: Colors.brown.shade700,
                ),
              ),
              const SizedBox(width: 6),
              // Tab 5 : Chinois Mandarin LV2
              Expanded(
                child: _disciplineButton(
                  id: 'chinois',
                  label: '🇨🇳 Chinois',
                  isSelected: _discipline == 'chinois',
                  activeColor: const Color(0xFFC62828),
                ),
              ),
              const SizedBox(width: 6),
              // Tab 6 : Arabe Littéraire LV2
              Expanded(
                child: _disciplineButton(
                  id: 'arabe',
                  label: '🕌 Arabe',
                  isSelected: _discipline == 'arabe',
                  activeColor: const Color(0xFF00695C),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            '🇬🇦 LANGUES NATIONALES DU GABON (Patrimoine & Identité)',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _disciplineButton(
                  id: 'fang',
                  label: '🇬🇦 Fang',
                  isSelected: _discipline == 'fang',
                  activeColor: AppColors.primary,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _disciplineButton(
                  id: 'punu',
                  label: '🇬🇦 Punu',
                  isSelected: _discipline == 'punu',
                  activeColor: const Color(0xFF8D4E17),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _disciplineButton(
                  id: 'myene',
                  label: '🇬🇦 Myènè',
                  isSelected: _discipline == 'myene',
                  activeColor: const Color(0xFF1565C0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(height: 1),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              alignment: WrapAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      _pole = 'science';
                      _discipline = 'maths';
                      _niveau = '3ème';
                    });
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.science_rounded,
                            size: 14, color: Color(0xFF00897B)),
                        SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            'Pôle Sciences (Maths, PC, SVT) ➔',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF00897B),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      _pole = 'philo';
                      _discipline = 'philo';
                    });
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_stories,
                            size: 14, color: AppColors.primary),
                        SizedBox(width: 4),
                        Text(
                          'Philo Pocket ➔',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEconomyDisciplineTabs() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PÔLE ÉCONOMIQUE & SCIENCES HUMAINES',
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xFF0288D1)),
          ),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
                child: _disciplineButton(
                    id: 'histoire_geo',
                    label: 'Hist-Géo',
                    isSelected: _discipline == 'histoire_geo',
                    activeColor: const Color(0xFF0288D1))),
            const SizedBox(width: 6),
            Expanded(
                child: _disciplineButton(
                    id: 'ses',
                    label: 'Économie (SES)',
                    isSelected: _discipline == 'ses',
                    activeColor: const Color(0xFF00897B))),
            const SizedBox(width: 6),
            Expanded(
                child: _disciplineButton(
                    id: 'eco_familiale',
                    label: 'Éco Fam.',
                    isSelected: _discipline == 'eco_familiale',
                    activeColor: const Color(0xFF8D6E63))),
          ]),
        ],
      ),
    );
  }

  Widget _disciplineButton({
    required String id,
    required String label,
    required bool isSelected,
    required Color activeColor,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _discipline = id;
        });
        SupabaseService()
            .getReadCourses(discipline: id, niveau: _niveau)
            .then((courses) {
          if (mounted) setState(() => _readCourses = courses);
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textDark,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  String _disciplineLabel(String discipline) {
    switch (discipline) {
      case 'eps':
        return 'Éducation physique et sportive';
      case 'arts_plastiques':
        return 'Arts plastiques / dessin';
      case 'musique':
        return 'Musique';
      case 'theatre':
        return 'Théâtre / art dramatique';
      case 'histoire_geo':
        return 'Histoire-Géographie';
      case 'ses':
        return 'Économie (S.E.S)';
      case 'eco_familiale':
        return 'Économie Familiale';
      case 'francais':
        return 'Français';
      case 'anglais':
        return 'Anglais';
      case 'espagnol':
        return 'Espagnol';
      case 'allemand':
        return 'Allemand';
      case 'chinois':
        return 'Chinois';
      case 'arabe':
        return 'Arabe';
      case 'fang':
        return 'Fang';
      case 'punu':
        return 'Punu';
      case 'myene':
        return 'Myènè';
      case 'maths':
        return 'Mathématiques';
      case 'pc':
        return 'Physique-Chimie';
      case 'svt':
        return 'SVT';
      case 'philo':
        return 'Philosophie';
      case 'technique':
        return 'Enseignement Technique & Pro';
      default:
        return discipline.trim().isEmpty
            ? 'Discipline'
            : discipline.trim().toUpperCase();
    }
  }

  Widget _buildArtsSportDisciplineTabs() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('PÔLE ARTS, CULTURE ET EPS',
              style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7B1FA2),
                  letterSpacing: 0.5)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _disciplineButton(
                  id: 'eps',
                  label: 'EPS',
                  isSelected: _discipline == 'eps',
                  activeColor: const Color(0xFF7B1FA2)),
              _disciplineButton(
                  id: 'arts_plastiques',
                  label: 'Arts plastiques',
                  isSelected: _discipline == 'arts_plastiques',
                  activeColor: const Color(0xFF7B1FA2)),
              _disciplineButton(
                  id: 'musique',
                  label: 'Musique',
                  isSelected: _discipline == 'musique',
                  activeColor: const Color(0xFF7B1FA2)),
              _disciplineButton(
                  id: 'theatre',
                  label: 'Théâtre',
                  isSelected: _discipline == 'theatre',
                  activeColor: const Color(0xFF7B1FA2)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionBanner(
    BuildContext context, {
    bool isAdminView = false,
  }) {
    final isPhilo = _discipline == 'philo';
    final isLitt = _pole == 'litterature';

    final isEconomy = _pole == 'economie';
    final isArtsSport = _pole == 'arts_sport';
    final isTechnique = _pole == 'technique';
    final title = isPhilo
        ? 'Philo Pocket (Vaisseau Amiral Solo)'
        : isTechnique
            ? 'Offres Filières Techniques & Professionnelles'
            : isLitt
                ? 'Offres Pôle Littérature et Langues'
                : isEconomy
                    ? 'Offres Pôle Économique & Sciences Humaines'
                    : isArtsSport
                        ? 'Pôle Arts, Culture et EPS'
                        : 'Offres Pôle Sciences (Maths + Physique-Chimie + SVT)';
    final cfg = PaymentSettingsService().currentConfig;
    final platonShort = MobileMoneyPaymentConfig.formatFcfaShort(cfg.platonPriceFcfa);
    final aristoteShort = MobileMoneyPaymentConfig.formatFcfaShort(cfg.aristotePriceFcfa);
    final poleShort = MobileMoneyPaymentConfig.formatFcfaShort(cfg.poleUniquePriceFcfa);
    final techEssShort = MobileMoneyPaymentConfig.formatFcfaShort(cfg.techEssentielPriceFcfa);
    final techConfShort = MobileMoneyPaymentConfig.formatFcfaShort(cfg.techConfortPriceFcfa);
    final subtitle = isPhilo
        ? 'Socrate (Gratuit) · Platon ($platonShort) · Aristote ($aristoteShort)'
        : isTechnique
            ? 'Héron (Gratuit) · Léonard de Vinci ($techEssShort) · Gustave Eiffel ($techConfShort)'
            : isLitt
                ? 'Palier Unique ($poleShort/mois) · Programmes officiels 100% gratuits'
                : isEconomy
                    ? 'Histoire-Géo · S.E.S · Économie familiale · Palier unique $poleShort/mois'
                    : isArtsSport
                        ? 'EPS · Arts plastiques · Musique · Théâtre'
                        : 'Pack 3 Matières réunies : $platonShort (Essentiel) · $aristoteShort (Confort)';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.workspace_premium_rounded,
                color: Colors.amber, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isAdminView ? 'Super Admin · $subtitle' : subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (isEconomy || isLitt || isArtsSport || isTechnique) {
                context.push(Uri(
                    path: '/subscription',
                    queryParameters: {
                      'discipline': _getSubscriptionDiscipline(),
                    }).toString());
              } else {
                _showTiersComparisonModal(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Voir les offres',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhiloClassSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Sélecteur de Classe (Première / Terminale)
        const Padding(
          padding: EdgeInsets.only(left: 4.0, bottom: 6.0),
          child: Text(
            'Classe au programme :',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: ChoiceChip(
                label: const Center(child: Text('Classe de Première')),
                selected: _niveauPhilo == '1ère',
                selectedColor: AppColors.primary,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: _niveauPhilo == '1ère'
                      ? Colors.white
                      : AppColors.textDark,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.5,
                ),
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _niveauPhilo = '1ère';
                    });
                  }
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ChoiceChip(
                label: const Center(child: Text('Classe de Terminale (Bac)')),
                selected: _niveauPhilo == 'Tle',
                selectedColor: AppColors.primary,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color:
                      _niveauPhilo == 'Tle' ? Colors.white : AppColors.textDark,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.5,
                ),
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _niveauPhilo = 'Tle';
                    });
                  }
                },
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // 2. Sélecteur officiel de Série / Filière (IPN Gabon)
        const Padding(
          padding: EdgeInsets.only(left: 4.0, bottom: 6.0),
          child: Text(
            'Série du Baccalauréat (programme adapté selon la filière) :',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _seriesPhilo.map((item) {
              final isSelected = _seriePhilo == item['id'];
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(item['label']!),
                  selected: isSelected,
                  selectedColor: const Color(0xFF6A4C93),
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textDark,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 12,
                  ),
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _seriePhilo = item['id']!;
                      });
                    }
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildCollegeClassSelector() {
    final classes = _pole == 'science' ? _classesSciences : _classesLitterature;
    final selectedColor = _pole == 'litterature'
        ? const Color(0xFFE65100)
        : _pole == 'economie'
            ? const Color(0xFF0288D1)
            : const Color(0xFF00897B);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4.0, bottom: 6.0),
          child: Text(
            'Classe au programme :',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: classes.map((c) {
              final normalizedNiveau = _niveau.trim().toLowerCase();
              final normalizedId = c['id']!.trim().toLowerCase();
              final isSelected = normalizedNiveau == normalizedId ||
                  (normalizedNiveau.startsWith('3') && normalizedId == '3ème') ||
                  (normalizedNiveau.startsWith('4') && normalizedId == '4ème') ||
                  (normalizedNiveau.startsWith('5') && normalizedId == '5ème') ||
                  (normalizedNiveau.startsWith('6') && normalizedId == '6ème') ||
                  ((normalizedNiveau == 'tle' || normalizedNiveau == 'terminale') &&
                      (normalizedId == 'tle' || normalizedId == 'tle d')) ||
                  ((normalizedNiveau == '1ère' || normalizedNiveau == '1ere') &&
                      normalizedId == '1ère') ||
                  ((normalizedNiveau == '2nde' || normalizedNiveau == '2de') &&
                      (normalizedId == '2nde' || normalizedId == '2nde s'));

              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(c['label']!),
                  selected: isSelected,
                  selectedColor: selectedColor,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textDark,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 12,
                  ),
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _niveau = c['id']!;
                      });
                      SupabaseService()
                          .getReadCourses(
                              discipline: _discipline, niveau: c['id'])
                          .then((courses) {
                        if (mounted) setState(() => _readCourses = courses);
                      });
                    }
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildTrimestreSection(BuildContext context, String title,
      Map<String, List<String>> segmentsMap,
      {int trimestre = 1}) {
    if (segmentsMap.isEmpty) return const SizedBox.shrink();

    final Color badgeColor = _discipline == 'philo'
        ? AppColors.primary
        : _discipline == 'pc'
            ? Colors.blue.shade700
            : _discipline == 'svt'
                ? Colors.green.shade700
                : _pole == 'economie'
                    ? const Color(0xFF0288D1)
                    : _pole == 'litterature'
                        ? ((_discipline == 'fang' ||
                                _discipline == 'punu' ||
                                _discipline == 'myene')
                            ? AppColors.primary
                            : const Color(0xFFE65100))
                        : const Color(0xFF00897B);

    final IconData sectionIcon = _discipline == 'philo'
        ? Icons.auto_stories_rounded
        : _discipline == 'pc'
            ? Icons.science_rounded
            : _discipline == 'svt'
                ? Icons.biotech_rounded
                : _pole == 'economie'
                    ? Icons.account_balance_rounded
                    : _pole == 'litterature'
                        ? ((_discipline == 'francais' ||
                                _discipline == 'litterature')
                            ? Icons.menu_book_rounded
                            : Icons.translate_rounded)
                        : Icons.calculate_rounded;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 4.0),
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: badgeColor,
            ),
          ),
        ),
        ...segmentsMap.entries.map((entry) {
          final segment = entry.key;
          final notions = entry.value;
          final segmentMonthLabel = _discipline == 'philo'
              ? ProgrammeOfficiel.getPhilosophieMoisLabelForNotions(
                  niveau: _niveauPhilo,
                  serie: _seriePhilo,
                  notions: notions,
                )
              : null;

          return Card(
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 12.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: ExpansionTile(
              initiallyExpanded: true,
              shape: const Border(),
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  sectionIcon,
                  color: badgeColor,
                  size: 20,
                ),
              ),
              title: Text(
                segment,
                style: const TextStyle(
                  fontWeight:
                      FontWeight.bold, // SEGMENTS DE CONNAISSANCE EN GRAS
                  fontSize: 14.5,
                ),
              ),
              subtitle: Text(
                _discipline == 'philo'
                    ? (segmentMonthLabel != null
                        ? 'Segment de connaissance officiel IPN · $segmentMonthLabel'
                        : 'Segment de connaissance officiel IPN')
                    : '${notions.length} séquence${notions.length > 1 ? 's' : ''}',
                style:
                    const TextStyle(fontSize: 11.5, color: AppColors.textMuted),
              ),
              children: notions.map((notion) {
                final studentState = ref.read(studentProvider);
                final isRead = _readCourses.contains(notion);
                final lowerNotion = notion.toLowerCase();
                final isSegmentIntro =
                    lowerNotion.startsWith('introduction au segment') ||
                    lowerNotion.startsWith('introduction générale') ||
                    lowerNotion.startsWith('introduction generale');
                final isScienceDisc =
                    const {'maths', 'pc', 'svt'}.contains(_discipline);
                final notionMonthLabel = _discipline == 'philo'
                    ? ProgrammeOfficiel.getPhilosophieMoisLabelForNotion(
                        niveau: _niveauPhilo,
                        serie: _seriePhilo,
                        notion: notion,
                      )
                    : isScienceDisc
                        ? SocrateAccessPolicy.getScienceMoisLabelForNotion(
                            discipline: _discipline,
                            niveau: _niveau,
                            serie: _effectiveScienceSerie(),
                            notion: notion,
                            trimestre: trimestre,
                          )
                        : null;
                final socrateAccess = _discipline == 'philo'
                    ? SocrateAccessPolicy.evaluatePhiloNotionAccess(
                        student: studentState,
                        niveau: _niveauPhilo,
                        serie: _seriePhilo,
                        notion: notion,
                        now: widget.referenceDate,
                        effectiveDate: PaymentSettingsService()
                            .currentConfig
                            .effectiveSocrateDate,
                      )
                    : isScienceDisc
                        ? SocrateAccessPolicy.evaluateScienceNotionAccess(
                            student: studentState,
                            discipline: _discipline,
                            niveau: _niveau,
                            serie: _effectiveScienceSerie(),
                            notion: notion,
                            trimestre: trimestre,
                            now: widget.referenceDate,
                            effectiveDate: PaymentSettingsService()
                                .currentConfig
                                .effectiveSocrateDate,
                          )
                        : null;
                final isLocked = socrateAccess?.isLocked == true;
                final hasPaidSocrate =
                    SocrateAccessPolicy.hasPaidSocrateInscription(
                  studentState.activePalierKeys,
                );

                final rowContent = Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 12.0),
                  child: Row(
                    children: [
                      Icon(
                        isLocked
                            ? Icons.lock_rounded
                            : (isRead
                                ? Icons.check_circle_rounded
                                : (isSegmentIntro
                                    ? Icons.bookmark_added_rounded
                                    : Icons.menu_book_rounded)),
                        size: 20,
                        color: isLocked
                            ? const Color(0xFF64748B)
                            : (isRead
                                ? Colors.green
                                : (isSegmentIntro
                                    ? AppColors.accent
                                    : badgeColor)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              MathTextFormatter.format(notion),
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight
                                    .normal, // NOTIONS PAS EN GRAS, AU NORMAL
                                fontStyle: isSegmentIntro
                                    ? FontStyle.italic
                                    : FontStyle.normal,
                                color: isLocked
                                    ? const Color(0xFF475569)
                                    : (isRead
                                        ? Colors.black87
                                        : AppColors.textDark),
                              ),
                            ),
                            if (notionMonthLabel != null) ...[
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: badgeColor.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'IPN · $notionMonthLabel',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                    color: badgeColor,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      Icon(
                        isLocked
                            ? Icons.lock_outline_rounded
                            : Icons.chevron_right_rounded,
                        size: 20,
                        color: isLocked
                            ? const Color(0xFF64748B)
                            : Colors.grey.shade400,
                      ),
                    ],
                  ),
                );

                return InkWell(
                  onTap: () async {
                    if (isLocked && socrateAccess != null) {
                      await showSocrateLockedCourseModal(
                        context,
                        notionTitle: notion,
                        access: socrateAccess,
                        hasPaidInscription: hasPaidSocrate,
                      );
                      return;
                    }
                    await context
                        .push(Uri(path: '/course-viewer', queryParameters: {
                      'notion': notion,
                      'discipline': _discipline,
                      'niveau': _discipline == 'philo' ? _niveauPhilo : _niveau,
                      'serie': _seriePhilo,
                    }).toString());
                    _loadData();
                  },
                  child: isLocked && socrateAccess != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              ImageFiltered(
                                imageFilter: ImageFilter.blur(
                                  sigmaX: 4.5,
                                  sigmaY: 4.5,
                                ),
                                child: Opacity(
                                  opacity: 0.65,
                                  child: rowContent,
                                ),
                              ),
                              Positioned.fill(
                                child: Container(
                                  color: const Color(0xFFF1F5F9)
                                      .withValues(alpha: 0.55),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white
                                            .withValues(alpha: 0.92),
                                        borderRadius:
                                            BorderRadius.circular(999),
                                        border: Border.all(
                                          color: const Color(0xFF94A3B8),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.lock_rounded,
                                            size: 14,
                                            color: Color(0xFF475569),
                                          ),
                                          const SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              socrateAccess.badgeLabel,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 11.2,
                                                fontWeight: FontWeight.w700,
                                                color: Color(0xFF334155),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : rowContent,
                );
              }).toList(),
            ),
          );
        }),
      ],
    );
  }

  void _showTiersComparisonModal(BuildContext context) {
    final isPhilo = _discipline == 'philo';
    final isMaths = _discipline == 'maths';
    final isSvt = _discipline == 'svt';
    final disciplineTitle = isPhilo
        ? 'Philo Pocket (Vaisseau Amiral Solo)'
        : (isMaths
            ? 'Pôle Sciences : Mathématiques ($_niveau)'
            : (isSvt
                ? 'Pôle Sciences : S.V.T. ($_niveau)'
                : 'Pôle Sciences : Physique-Chimie ($_niveau)'));
    final tierDiscipline = _getSubscriptionDiscipline();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => Container(
        height: MediaQuery.of(context).size.height * 0.88,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.workspace_premium_rounded,
                      color: Colors.amber, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Paliers & Offres de Formation',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Programme officiel IPN : $disciplineTitle',
                        style: const TextStyle(
                            fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(sheetCtx),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView(
                children: [
                  // --- PALIER 1 : DÉCOUVERTE / SOCRATE (GRATUIT · INSCRIPTION 1 000 F) ---
                  Opacity(
                    opacity: isPhilo ? 0.90 : 1.0,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isPhilo
                            ? const Color(0xFFF1F5F9)
                            : Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isPhilo
                              ? const Color(0xFF94A3B8)
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  isPhilo
                                      ? 'Palier 1 : Socrate (Actuel)'
                                      : 'Palier 1 : Découverte (Actuel)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: isPhilo
                                        ? const Color(0xFF334155)
                                        : AppColors.textDark,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: isPhilo
                                      ? const Color(0xFF64748B)
                                      : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  isPhilo ? 'Cours gratuit' : 'Gratuit (0 F)',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: isPhilo
                                        ? Colors.white
                                        : AppColors.textDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (isPhilo) ...[
                            const SizedBox(height: 6),
                            Text(
                              SocrateAccessPolicy.shortFeeMention(
                                feeFcfa: PaymentSettingsService()
                                    .currentConfig
                                    .socrateInscriptionPriceFcfa,
                                effectiveDate: PaymentSettingsService()
                                    .currentConfig
                                    .effectiveSocrateDate,
                                now: widget.referenceDate,
                              ),
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF92400E),
                              ),
                            ),
                            const SizedBox(height: 10),
                            SocrateAnnouncementCard(
                              hasPaidInscription: SocrateAccessPolicy
                                  .hasPaidSocrateInscription(
                                ref.read(studentProvider).activePalierKeys,
                              ),
                              now: widget.referenceDate,
                              compact: true,
                              onPayPressed: () {
                                Navigator.pop(sheetCtx);
                                openSocrateInscriptionPaymentModal(context);
                              },
                            ),
                          ],
                          const SizedBox(height: 8),
                          if (isPhilo) ...[
                            const Text(
                                '• Fiches de cours simples conformes IPN (déblocage progressif mois par mois)',
                                style: TextStyle(fontSize: 12)),
                            const Text(
                                '• Quiz d\'évaluation (5 questions par notion)',
                                style: TextStyle(fontSize: 12)),
                            const Text(
                                '• ALECKSE accès limité (5 requêtes / jour)',
                                style: TextStyle(fontSize: 12)),
                          ] else ...[
                            const Text(
                                '• 🏆 Section III Complète : Situations sommatives notées sur 20 points',
                                style: TextStyle(fontSize: 12)),
                            const Text(
                                '• 📐 Grille critériée officielle IPN (C1, C2, C3, C4) & barèmes d\'harmonisation',
                                style: TextStyle(fontSize: 12)),
                            const Text(
                                '• 📚 Annales d\'examen d\'État résolues et commentées',
                                style: TextStyle(fontSize: 12)),
                            const Text(
                                '• ⚡ Mode 100% Hors-ligne (téléchargement PDF intégral et révision sans internet)',
                                style: TextStyle(fontSize: 12)),
                            const Text(
                                '• 🤖 Mentor IA ALECKSE Grand Confort (150 requêtes / jour) 24h/24',
                                style: TextStyle(fontSize: 12)),
                          ],
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pop(sheetCtx);
                                MobileMoneyPaymentModal.show(
                                  context,
                                  tierTitle:
                                      'Palier Confort ($disciplineTitle)',
                                  tierKey: isPhilo ? 'aristote' : 'confort',
                                  amountFcfa: PaymentSettingsService()
                                      .currentConfig
                                      .aristotePriceFcfa,
                                  onSuccess: () {},
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6A4C93),
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 11),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              icon: const Icon(Icons.rocket_launch, size: 18),
                              label: Text(
                                'Débloquer le Confort (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.aristotePriceFcfa)})',
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Center(
                    child: TextButton.icon(
                      onPressed: () {
                        Navigator.pop(sheetCtx);
                        context.push(Uri(
                          path: '/subscription',
                          queryParameters: {'discipline': tierDiscipline},
                        ).toString());
                      },
                      icon: const Icon(Icons.open_in_new, size: 16),
                      label: const Text(
                        'Voir les formules trimestrielles & annuelles complètes',
                        style: TextStyle(fontSize: 12.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
