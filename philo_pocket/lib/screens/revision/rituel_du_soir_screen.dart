import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/notion_prompts.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/programmes_officiels.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/ai_service.dart';
import '../../core/services/student_activity_trace_service.dart';
import '../../core/utils/math_text_formatter.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';

class _DailySubjectExchange {
  final String matiere;
  final String studentRecall;
  final String resolvedNotion;
  final String nextProgressionNotion;

  const _DailySubjectExchange({
    required this.matiere,
    required this.studentRecall,
    required this.resolvedNotion,
    required this.nextProgressionNotion,
  });
}

class RituelDuSoirScreen extends ConsumerStatefulWidget {
  static const int maxSessionSeconds = 7 * 60;
  static const String prefsKeyPrefix = 'rituel_edt_v2_';

  /// Date de référence optionnelle (utile pour les tests déterministes par jour).
  final DateTime? referenceDate;

  /// Surcharge optionnelle de l'appel IA (utile pour les tests widgets hors réseau).
  final Future<String> Function(String prompt)? aiSendOverride;

  const RituelDuSoirScreen({
    super.key,
    this.referenceDate,
    this.aiSendOverride,
  });

  @override
  ConsumerState<RituelDuSoirScreen> createState() => _RituelDuSoirScreenState();
}

class _RituelDuSoirScreenState extends ConsumerState<RituelDuSoirScreen> {
  static const Map<int, String> _weekdayLabels = {
    1: 'Lundi',
    2: 'Mardi',
    3: 'Mercredi',
    4: 'Jeudi',
    5: 'Vendredi',
    6: 'Samedi',
  };

  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final AiService _aiService = AiService();

  final List<Map<String, dynamic>> _messages = [];
  bool _isLoading = false;
  bool _isInitializingSchedule = true;
  bool _isFinished = false;
  Timer? _sessionTimer;
  int _remainingSeconds = RituelDuSoirScreen.maxSessionSeconds;
  bool _oneMinuteWarningSent = false;

  // État didactique en 4 temps :
  // 0: Point sur l'emploi du temps du jour (validation / ajustement) & aperçu de demain
  // 1: Échange actif matière par matière (ce que l'élève a retenu en quelques mots)
  // 2: Anticipation des cours de demain selon la progression trimestrielle
  // 3: Synthèse de référence solide prête à recopier dans le Cahier EduPocket
  int _currentStep = 0;

  // Emploi du temps hebdomadaire mémorisé (1 = Lundi .. 6 = Samedi)
  final Map<int, List<String>> _weeklySchedule = {};
  final Map<String, String> _lastNotionBySubject = {};
  DateTime? _calibrationStartDate;
  bool _persistScheduleAdjustmentToday = true;

  late int _todaySchoolDay;
  late int _tomorrowSchoolDay;

  List<String> _matieresAujourdhui = [];
  int _currentMatiereIndex = 0;
  final List<_DailySubjectExchange> _echangesDuJour = [];
  List<String> _matieresDemain = [];
  String _syntheseCahierFinale = '';

  static const List<String> _allKnownSubjects = [
    'Philosophie',
    'Maths',
    'Physique-Chimie',
    'SVT',
    'Français',
    'Histoire-Géo',
    'Anglais',
    'SES',
    'Espagnol',
    'Allemand',
    'Chinois',
    'Arabe',
    'Fang',
    'Punu',
    'Myènè',
    'EPS',
    'Arts plastiques',
    'Musique',
    'Informatique',
    'Comptabilité',
    'Électrotechnique',
    'Mécanique',
  ];

  List<String> _subjectsForStudent(StudentState student) {
    final serie = student.serie.trim().toUpperCase();
    final isPremOrTle =
        student.niveau.trim().isEmpty || student.hasPhilosophyInClass;
    final hasSes = serie == 'B' ||
        serie.contains('ECO') ||
        serie.contains('ÉCO') ||
        serie.contains('SES') ||
        serie.contains('STMG') ||
        serie == 'G1' ||
        serie == 'G2' ||
        serie == 'G3';

    final list = <String>[
      if (isPremOrTle) 'Philosophie',
      if (hasSes) 'SES',
      'Maths',
      if (serie.isEmpty ||
          serie == 'C' ||
          serie == 'D' ||
          serie == 'S' ||
          !student.hasPhilosophyInClass)
        'Physique-Chimie',
      'SVT',
      'Français',
      'Histoire-Géo',
      'Anglais',
      if (serie.isEmpty ||
          serie.startsWith('A') ||
          hasSes ||
          !student.hasPhilosophyInClass)
        'Espagnol',
    ];
    return list;
  }

  bool _isKnownSubject(String raw) {
    final canon = _canonicalSubject(raw);
    return _allKnownSubjects.any(
      (s) => s.toLowerCase() == canon.toLowerCase(),
    );
  }

  bool _isGreetingOrSmallTalk(String text) {
    final cleaned = text
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r"[!.,;:?\u2019']"), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.isEmpty) return false;
    return RegExp(
      r'^(cc|coucou|salut|slt|bjr|bonjour|bsr|bonsoir|hello|hey|hi|yo|wesh|ca va|ça va|cv|merci|ok|d accord|daccord|test|allo|allô)(\s+(aleckse|toi|ca va|ça va|cv|merci))?$',
    ).hasMatch(cleaned);
  }

  bool _isQuestionText(String text) {
    final low = text.trim().toLowerCase();
    if (low.endsWith('?')) return true;
    return RegExp(
      r'^(est ce|est-ce|estce|es ce|es-ce|pourquoi|pkoi|pk|comment|c est quoi|cest quoi|qu est|quelle|quelles|quel|quels|on voit|voit on|ai je|ai-je)\b',
    ).hasMatch(low.replaceAll("'", ' '));
  }

  final Set<String> _selectedChips = {};
  final Set<String> _tomorrowSelectedChips = {};

  DateTime get _now => widget.referenceDate ?? DateTime.now();

  int get _currentTrimester => CampusProgressionState.trimesterForDate(_now);

  int get _currentPhiloMois => ProgrammeOfficiel.getPhilosophieMoisForDate(_now);

  String get _currentPhiloMoisLabel =>
      ProgrammeOfficiel.formatPhiloMois(_currentPhiloMois);

  bool _studentHasPhilo(StudentState student) {
    final n = student.niveau.trim().toLowerCase();
    return n.isEmpty ||
        n.contains('1') ||
        n.contains('prem') ||
        n.contains('tle') ||
        n.contains('term');
  }

  int get _calibrationWeekNumber {
    final start = _calibrationStartDate ?? _now;
    final diffDays = _now.difference(DateTime(start.year, start.month, start.day)).inDays;
    if (diffDays < 0) return 1;
    return (diffDays ~/ 7) + 1;
  }

  bool get _isInCalibrationPhase => _calibrationWeekNumber <= 3;

  String get _todayDayLabel => _weekdayLabels[_todaySchoolDay] ?? 'Aujourd\'hui';

  String get _tomorrowDayLabel => _weekdayLabels[_tomorrowSchoolDay] ?? 'Demain';

  @override
  void initState() {
    super.initState();
    _computeSchoolDays();
    _loadMemorizedScheduleAndStart();
    _startSessionTimer();
  }

  @override
  void dispose() {
    _sessionTimer?.cancel();
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _computeSchoolDays() {
    final wd = _now.weekday; // 1 = Lundi .. 7 = Dimanche
    if (wd == 7) {
      _todaySchoolDay = (_weeklySchedule[6]?.isNotEmpty ?? false) ? 6 : 5;
      _tomorrowSchoolDay = 1;
    } else if (wd == 6) {
      _todaySchoolDay = 6;
      _tomorrowSchoolDay = 1;
    } else if (wd == 5) {
      _todaySchoolDay = 5;
      _tomorrowSchoolDay = (_weeklySchedule[6]?.isNotEmpty ?? false) ? 6 : 1;
    } else {
      _todaySchoolDay = wd;
      _tomorrowSchoolDay = wd + 1;
    }
  }

  String _storageKeyForStudent(StudentState student) {
    final rawId = '${student.userName}_${student.niveau}_${student.serie}'
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9_]+'), '_');
    return '${RituelDuSoirScreen.prefsKeyPrefix}$rawId';
  }

  Future<void> _loadMemorizedScheduleAndStart() async {
    final student = ref.read(studentProvider);
    try {
      final prefs = await SharedPreferences.getInstance();
      final rawJson = prefs.getString(_storageKeyForStudent(student));
      if (rawJson != null && rawJson.isNotEmpty) {
        final decoded = jsonDecode(rawJson);
        if (decoded is Map<String, dynamic>) {
          final sched = decoded['schedule'];
          if (sched is Map) {
            for (final entry in sched.entries) {
              final day = int.tryParse(entry.key.toString());
              if (day != null && day >= 1 && day <= 6 && entry.value is List) {
                final list = (entry.value as List)
                    .map((e) => _canonicalSubject(e.toString()))
                    .where((s) => s.isNotEmpty && _isKnownSubject(s))
                    .toSet()
                    .toList();
                if (list.isNotEmpty) {
                  _weeklySchedule[day] = list;
                }
              }
            }
          }
          final lastNotions = decoded['lastNotions'];
          if (lastNotions is Map) {
            for (final entry in lastNotions.entries) {
              final val = entry.value?.toString().trim() ?? '';
              if (val.isNotEmpty) {
                _lastNotionBySubject[entry.key.toString()] = val;
              }
            }
          }
          final startIso = decoded['calibrationStart']?.toString();
          if (startIso != null) {
            _calibrationStartDate = DateTime.tryParse(startIso);
          }
        }
      }
      if (_calibrationStartDate == null) {
        _calibrationStartDate = _now;
        await _saveMemorizedSchedule();
      }
    } catch (_) {
      _calibrationStartDate ??= _now;
    }

    _computeSchoolDays();
    final memorizedToday = _weeklySchedule[_todaySchoolDay] ?? const [];
    final memorizedTomorrow = _weeklySchedule[_tomorrowSchoolDay] ?? const [];

    _selectedChips
      ..clear()
      ..addAll(memorizedToday);
    _tomorrowSelectedChips
      ..clear()
      ..addAll(memorizedTomorrow);

    // Pendant les 3 premières semaines, toute validation enrichit/ajuste l'emploi du temps.
    // Au-delà de 3 semaines, un ajustement ponctuel (prof absent) reste local au jour par défaut
    // sauf si l'élève coche la mise à jour permanente.
    _persistScheduleAdjustmentToday =
        _isInCalibrationPhase || memorizedToday.isEmpty;

    if (!mounted) return;
    setState(() {
      _isInitializingSchedule = false;
      _messages
        ..clear()
        ..add({
          'isMe': false,
          'text': _buildOpeningGreeting(
            student: student,
            memorizedToday: memorizedToday,
            memorizedTomorrow: memorizedTomorrow,
          ),
        });
    });

    await _initAiTutor();
  }

  Future<void> _saveMemorizedSchedule() async {
    final student = ref.read(studentProvider);
    try {
      final prefs = await SharedPreferences.getInstance();
      final payload = <String, dynamic>{
        'calibrationStart': (_calibrationStartDate ?? _now).toIso8601String(),
        'schedule': {
          for (final entry in _weeklySchedule.entries)
            if (entry.value.isNotEmpty) entry.key.toString(): entry.value,
        },
        'lastNotions': _lastNotionBySubject,
      };
      await prefs.setString(_storageKeyForStudent(student), jsonEncode(payload));
    } catch (_) {}
  }

  String _buildOpeningGreeting({
    required StudentState student,
    required List<String> memorizedToday,
    required List<String> memorizedTomorrow,
  }) {
    final prenom = student.userName.isNotEmpty && student.userName != 'Élève'
        ? student.userName
        : 'champion';
    final phaseBadge = _isInCalibrationPhase
        ? 'Semaine $_calibrationWeekNumber/3 de mémorisation de ton emploi du temps'
        : 'Emploi du temps mémorisé';

    final tomorrowPreview = memorizedTomorrow.isNotEmpty
        ? _buildTomorrowBriefPreview(memorizedTomorrow, student)
        : "Nous enregistrerons aussi tout à l'heure tes cours prévus demain **$_tomorrowDayLabel** pour compléter ton emploi du temps.";

    if (memorizedToday.isNotEmpty) {
      return "Bonsoir $prenom ! 🌙 C'est l'heure de notre **Rituel du Soir** (*$phaseBadge*).\n\n"
          "📅 **Point sur ta journée ($_todayDayLabel)** :\n"
          "D'après ton emploi du temps, tes matières prévues aujourd'hui étaient : **${memorizedToday.join(', ')}**.\n\n"
          "🔭 **Aperçu de demain ($_tomorrowDayLabel)** : $tomorrowPreview\n\n"
          "👉 **Faisons le point sur ta progression réelle** : ces cours ont-ils bien été vus aujourd'hui, ou souhaites-tu ajuster (cours reporté, retard, remplacement) ? Valide ou ajuste ta sélection ci-dessous.";
    }

    return "Bonsoir $prenom ! 🌙 C'est l'heure de notre **Rituel du Soir** (*$phaseBadge*).\n\n"
        "📅 Pour mémoriser précisément ton emploi du temps du **$_todayDayLabel** sur ces premières semaines, indique-moi les disciplines abordées aujourd'hui *(tu peux aussi cliquer sur l'icône calendrier en haut pour pré-remplir toute ta semaine)*.\n\n"
        "🔭 **Aperçu de demain ($_tomorrowDayLabel)** : $tomorrowPreview\n\n"
        "👉 **Quelles matières as-tu effectivement vues aujourd'hui ?**";
  }

  String _buildTomorrowBriefPreview(
    List<String> tomorrowSubjects,
    StudentState student,
  ) {
    final previews = tomorrowSubjects.map((subj) {
      final next = _nextExpectedNotionForSubject(subj, student);
      return next != null ? '**$subj** (*$next*)' : '**$subj**';
    }).join(', ');
    return "tu as prévu $previews.";
  }

  Future<void> _initAiTutor() async {
    final student = ref.read(studentProvider);
    final progressionContext = _buildStudentProgressionContext(student);
    await _aiService.initRituelSoir(
      studentNiveau: student.niveau,
      studentSerie: student.serie,
      initialModelMessage:
          _messages.isNotEmpty ? _messages.first['text'] as String : null,
      progressionContext: progressionContext,
    );
  }

  String _buildStudentProgressionContext(StudentState student) {
    final buffer = StringBuffer()
      ..writeln(
          'Classe : ${student.niveau} | Série/Filière : ${student.serie} | Trimestre en cours : Trimestre $_currentTrimester')
      ..writeln('Jour du bilan : $_todayDayLabel | Prochain jour de cours : $_tomorrowDayLabel');
    if (_studentHasPhilo(student)) {
      buffer.writeln(
        ProgrammeOfficiel.buildPhilosophiePositionSummary(
          niveau: student.niveau,
          serie: student.serie,
          referenceDate: _now,
          lastSeenNotion: _lastNotionBySubject['Philosophie'],
        ),
      );
    }
    if (_weeklySchedule.isNotEmpty) {
      buffer.writeln('Emploi du temps mémorisé :');
      for (final day in _weekdayLabels.keys) {
        final list = _weeklySchedule[day];
        if (list != null && list.isNotEmpty) {
          buffer.writeln('- ${_weekdayLabels[day]} : ${list.join(', ')}');
        }
      }
    }
    return buffer.toString().trim();
  }

  String _canonicalSubject(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    final low = trimmed.toLowerCase();
    if (low.contains('philo')) return 'Philosophie';
    if (low.contains('math')) return 'Maths';
    if (low.contains('phys') || low == 'pc' || low.contains('chim')) {
      return 'Physique-Chimie';
    }
    if (low.contains('svt') || low.contains('bio') || low.contains('terre')) {
      return 'SVT';
    }
    if (low.contains('fran') || low.contains('litt')) return 'Français';
    if (low.contains('hist') || low.contains('géo') || low.contains('geo')) {
      return 'Histoire-Géo';
    }
    if (low.contains('angl') || low.contains('engl')) return 'Anglais';
    if (low == 'ses' || low.contains('éco') || low.contains('eco')) {
      return 'SES';
    }
    if (low.contains('espa')) return 'Espagnol';
    if (low.contains('allem')) return 'Allemand';
    if (low.contains('chin')) return 'Chinois';
    if (low.contains('arab')) return 'Arabe';
    if (low.contains('fang')) return 'Fang';
    if (low.contains('punu')) return 'Punu';
    if (low.contains('myen') || low.contains('myèn')) return 'Myènè';
    if (low.contains('eps') || low.contains('sport')) return 'EPS';
    if (low.contains('info')) return 'Informatique';
    if (low.contains('compta')) return 'Comptabilité';
    if (low.contains('électro') || low.contains('electro')) {
      return 'Électrotechnique';
    }
    if (low.contains('méca') || low.contains('meca')) return 'Mécanique';
    return trimmed[0].toUpperCase() + trimmed.substring(1);
  }

  List<String> _parseSubjectsFromInput(
    String userText, {
    required Set<String> activeChips,
    List<String> fallbackList = const [],
  }) {
    final lower = userText.toLowerCase();
    final isConfirmationOnly = RegExp(
      r'^(oui|ok|c est bon|cest bon|exact|valide|pareil|tout vu|ras|confirme)\b',
    ).hasMatch(lower.replaceAll("'", ' '));

    if (isConfirmationOnly && activeChips.isNotEmpty) {
      return activeChips.toList();
    }

    final detected = <String>{};
    for (final chip in activeChips) {
      final canon = _canonicalSubject(chip);
      if (_isKnownSubject(canon)) {
        detected.add(canon);
      }
    }

    // Si l'élève a tapé explicitement d'autres matières connues dans le champ texte
    final textMatches = <String>{};
    for (final s in _allKnownSubjects) {
      final lowS = s.toLowerCase();
      final probe = lowS.length >= 4 ? lowS.substring(0, 4) : lowS;
      if (lowS.length <= 3) {
        if (RegExp('\\b${RegExp.escape(lowS)}\\b').hasMatch(lower)) {
          textMatches.add(s);
        }
      } else if (lower.contains(probe)) {
        textMatches.add(s);
      }
    }
    if (RegExp(r'\bpc\b').hasMatch(lower)) {
      textMatches.add('Physique-Chimie');
    }
    if (RegExp(r'\bhg\b').hasMatch(lower)) {
      textMatches.add('Histoire-Géo');
    }

    if (textMatches.isNotEmpty && activeChips.isEmpty) {
      detected.addAll(textMatches);
    } else if (textMatches.isNotEmpty &&
        !userText.contains(',') &&
        activeChips.toSet().containsAll(textMatches)) {
      // L'élève a cliqué sur Valider les chips pré-sélectionnées
    } else if (textMatches.isNotEmpty && userText != activeChips.join(', ')) {
      // Saisie manuelle d'ajustement par texte
      detected
        ..clear()
        ..addAll(textMatches);
    }

    if (detected.isEmpty && fallbackList.isNotEmpty && isConfirmationOnly) {
      return List<String>.from(fallbackList);
    }
    return detected.toList();
  }

  /// Récupère la liste ordonnée des notions du trimestre pour une matière donnée.
  List<String> _getTrimesterNotionsForSubject(
    String subject,
    StudentState student, {
    int? trimesterOverride,
  }) {
    final trim = trimesterOverride ?? _currentTrimester;
    final niv = student.niveau.trim().isEmpty ? 'Tle' : student.niveau.trim();
    final serie = student.serie.trim().isEmpty ? 'A' : student.serie.trim();
    final canon = _canonicalSubject(subject);

    Map<String, List<String>> rawMap = const {};
    switch (canon) {
      case 'Philosophie':
        final isPrem =
            niv.contains('1') || niv.toLowerCase().contains('prem');
        rawMap = isPrem
            ? ProgrammeOfficiel.getPhilosophiePremiereNotions(trim, serie: serie)
            : ProgrammeOfficiel.getPhilosophieTerminaleNotions(trim,
                serie: serie);
        break;
      case 'Maths':
        rawMap = ProgrammeOfficiel.getMathematiquesNotions(niv, trim);
        break;
      case 'Physique-Chimie':
        rawMap = ProgrammeOfficiel.getPhysiqueChimieNotions(niv, trim);
        break;
      case 'SVT':
        rawMap = ProgrammeOfficiel.getSvtNotions(niv, trim);
        break;
      case 'Français':
        rawMap = ProgrammeOfficiel.getFrancaisNotions(niv, trim);
        break;
      case 'Histoire-Géo':
        rawMap = ProgrammeOfficiel.getHistoireGeoNotions(niv, trim);
        break;
      case 'SES':
        rawMap = ProgrammeOfficiel.getSesNotions(niv, trim);
        break;
      case 'Anglais':
        rawMap = ProgrammeOfficiel.getAnglaisNotions(niv, trim);
        break;
      case 'Espagnol':
        rawMap = ProgrammeOfficiel.getEspagnolNotions(niv, trim);
        break;
      case 'Allemand':
        rawMap = ProgrammeOfficiel.getAllemandNotions(niv, trim);
        break;
      case 'Chinois':
        rawMap = ProgrammeOfficiel.getChinoisNotions(niv, trim);
        break;
      case 'Arabe':
        rawMap = ProgrammeOfficiel.getArabeNotions(niv, trim);
        break;
      case 'Fang':
        rawMap = ProgrammeOfficiel.getFangNotions(niv, trim);
        break;
      case 'Punu':
        rawMap = ProgrammeOfficiel.getPunuNotions(niv, trim);
        break;
      case 'Myènè':
        rawMap = ProgrammeOfficiel.getMyeneNotions(niv, trim);
        break;
      default:
        rawMap = const {};
    }

    final notions = <String>[];
    for (final list in rawMap.values) {
      for (final item in list) {
        if (!item.toLowerCase().startsWith('introduction au segment') &&
            !item.toLowerCase().startsWith('palier ')) {
          notions.add(item);
        }
      }
    }
    return notions;
  }

  String? _nextExpectedNotionForSubject(
    String subject,
    StudentState student, {
    String? afterNotion,
  }) {
    final canon = _canonicalSubject(subject);
    final notions = _getTrimesterNotionsForSubject(canon, student);
    if (notions.isEmpty) return null;

    final refNotion = afterNotion ?? _lastNotionBySubject[canon];
    if (refNotion == null || refNotion.trim().isEmpty) {
      if (canon == 'Philosophie' && _studentHasPhilo(student)) {
        final monthNotions = ProgrammeOfficiel.getPhilosophieNotionsForMois(
          niveau: student.niveau,
          serie: student.serie,
          mois: _currentPhiloMois,
        );
        if (monthNotions.isNotEmpty) return monthNotions.first;
      }
      return notions.first;
    }

    final refLow = refNotion.toLowerCase();
    final idx = notions.indexWhere(
      (n) =>
          n.toLowerCase() == refLow ||
          n.toLowerCase().contains(refLow) ||
          refLow.contains(n.toLowerCase()),
    );
    if (idx == -1) return notions.first;
    if (idx + 1 < notions.length) return notions[idx + 1];

    // Fin du trimestre courant -> regarder le début du trimestre suivant
    if (_currentTrimester < 3) {
      final nextTrimNotions = _getTrimesterNotionsForSubject(
        canon,
        student,
        trimesterOverride: _currentTrimester + 1,
      );
      if (nextTrimNotions.isNotEmpty) return nextTrimNotions.first;
    }
    return notions.last;
  }

  List<String> _suggestedNotionsForCurrentSubject(StudentState student) {
    if (_currentStep != 1 ||
        _currentMatiereIndex < 0 ||
        _currentMatiereIndex >= _matieresAujourdhui.length) {
      return const [];
    }
    final subj = _matieresAujourdhui[_currentMatiereIndex];
    final all = _getTrimesterNotionsForSubject(subj, student);
    if (all.isEmpty) return const [];

    final last = _lastNotionBySubject[_canonicalSubject(subj)];
    if (last != null) {
      final idx = all.indexWhere((n) => n.toLowerCase() == last.toLowerCase());
      if (idx != -1) {
        final start = idx.clamp(0, all.length - 1);
        return all.skip(start).take(3).toList();
      }
    }
    return all.take(3).toList();
  }

  String _detectNotionFromStudentRecall(
    String subject,
    String studentRecall,
    StudentState student,
  ) {
    final notions = _getTrimesterNotionsForSubject(subject, student);
    final recallLow = studentRecall.toLowerCase();

    for (final n in notions) {
      final nLow = n.toLowerCase();
      if (recallLow.contains(nLow)) {
        return n;
      }
      final keywords = nLow
          .split(RegExp(r'[^a-zàâçéèêëîïôûùüÿœæ0-9]+'))
          .where((w) => w.length >= 5)
          .toList();
      if (keywords.any((kw) => recallLow.contains(kw))) {
        return n;
      }
    }

    final last = _lastNotionBySubject[_canonicalSubject(subject)];
    if (last != null && notions.contains(last)) {
      return last;
    }
    if (notions.isNotEmpty) {
      return notions.first;
    }
    return 'Séance du jour en $subject';
  }

  void _startSessionTimer() {
    _sessionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _isFinished) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        timer.cancel();
        _finishByTimeLimit();
        return;
      }
      setState(() {
        _remainingSeconds--;
      });
      if (_remainingSeconds == 60 && !_oneMinuteWarningSent) {
        _oneMinuteWarningSent = true;
        setState(() {
          _messages.add({
            'isMe': false,
            'text':
                '⏱️ **Dernière minute !** Le Rituel du Soir dure 7 minutes maximum pour préserver ton sommeil. Finalisons l\'anticipation de demain pour générer ta synthèse Cahier EduPocket !',
          });
        });
        _scrollToBottom();
      }
    });
  }

  Future<void> _finishByTimeLimit() async {
    if (_isFinished || !mounted) return;
    final student = ref.read(studentProvider);
    final hasParticipated = _currentStep >= 1 || _echangesDuJour.isNotEmpty;

    if (hasParticipated && _syntheseCahierFinale.trim().isEmpty) {
      _matieresDemain = _tomorrowSelectedChips.isNotEmpty
          ? _tomorrowSelectedChips.toList()
          : (_weeklySchedule[_tomorrowSchoolDay] ?? const []);
      _syntheseCahierFinale = _buildCleanFallbackCahierSynthesis(
        student: student,
        anticipationNote: '',
      );
    }

    setState(() {
      _remainingSeconds = 0;
      _isFinished = true;
      _currentStep = 3;
      _messages.add({
        'isMe': false,
        'text': hasParticipated
            ? '⏱️ **Temps écoulé (7 minutes max atteintes) !**\n\n'
                'Voici ta **Synthèse de référence** propre à recopier dans ton Cahier EduPocket :\n\n'
                '$_syntheseCahierFinale'
            : '⏱️ **Temps écoulé (7 minutes max atteintes) !**\n'
                'La séance se referme pour préserver ton repos. À demain soir pour faire le point sur ta journée !',
      });
    });
    _scrollToBottom();

    if (hasParticipated) {
      final notifier = ref.read(studentProvider.notifier);
      await notifier.addCreditsEva(50);
      await notifier.recordDailyEffort(DailyEffortTask.synthesisOrAleckse);
      StudentActivityTraceService.record(
        eventType: 'rituel_aleckse',
        discipline: 'general',
        notionTitle: _matieresAujourdhui.join(', '),
        nextNotionTitle: _matieresDemain.join(', '),
        durationSeconds: 420,
      );
    }
  }

  String _formatRemainingTime() {
    final mins = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        }
      });
    });
  }

  final Map<String, int> _recallRetries = {};

  Future<String?> _askAleckse(String prompt) async {
    if (widget.aiSendOverride != null) {
      return widget.aiSendOverride!(prompt);
    }
    return _aiService.sendMessage(prompt);
  }

  Future<void> _handleUserSubmit([String? textOverride]) async {
    final rawInput = (textOverride ?? _inputController.text).trim();
    final hasChipFallback = (_currentStep == 0 && _selectedChips.isNotEmpty) ||
        (_currentStep == 2 && _tomorrowSelectedChips.isNotEmpty);
    if ((rawInput.isEmpty && !hasChipFallback) || _isLoading) return;

    final effectiveText = rawInput.isNotEmpty
        ? rawInput
        : (_currentStep == 0
            ? 'Cours validés : ${_selectedChips.join(', ')}'
            : 'Demain : ${_tomorrowSelectedChips.join(', ')}');

    _inputController.clear();
    setState(() {
      _messages.add({'isMe': true, 'text': effectiveText});
      _isLoading = true;
    });
    _scrollToBottom();

    if (_currentStep == 0) {
      await _processStep0ValidateToday(effectiveText);
    } else if (_currentStep == 1) {
      await _processStep1DebriefMatiere(effectiveText);
    } else if (_currentStep == 2) {
      await _processStep2AnticipateAndSummarize(effectiveText);
    } else {
      await _sendFreeAiMessage(effectiveText);
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  // ÉTAPE 0 : Validation / ajustement des cours vus aujourd'hui & mémorisation EDT
  Future<void> _processStep0ValidateToday(String userText) async {
    final student = ref.read(studentProvider);
    final previousMemorized = _weeklySchedule[_todaySchoolDay] ?? const [];

    // 1. Si l'élève salue simplement (ex: "cc", "bonjour", "salut") sans sélectionner de matière
    if (_selectedChips.isEmpty && _isGreetingOrSmallTalk(userText)) {
      final suggested = _subjectsForStudent(student).take(4).join(', ');
      _messages.add({
        'isMe': false,
        'text':
            "Coucou ! 😊 Ravie de te retrouver pour ce petit point du soir.\n\n"
            "👉 Pour démarrer, **touche ci-dessous les matières que tu as vues aujourd'hui** (ou écris-les, par exemple : *$suggested*).",
      });
      return;
    }

    // 2. Si l'élève pose une vraie question à l'étape 0 (ex: "est-ce qu'on voit SES dans ma filière ?")
    if (_selectedChips.isEmpty && _isQuestionText(userText)) {
      String? aiReply;
      try {
        aiReply = await _askAleckse(
          "L'élève (${student.niveau}, série ${student.serie}) démarre son Rituel du Soir et te pose cette question avant de choisir ses matières du jour : « $userText ».\n"
          "Réponds-lui directement, clairement et chaleureusement en 2 à 3 phrases maximum (en tenant compte de sa classe et sa série au Gabon), puis invite-le simplement à sélectionner les matières vues aujourd'hui.",
        );
      } catch (_) {
        aiReply = null;
      }
      _messages.add({
        'isMe': false,
        'text': (aiReply != null && aiReply.trim().isNotEmpty)
            ? aiReply.trim()
            : "Bonne question ! En **${student.niveau} ${student.serie}**, les matières principales proposées ci-dessous correspondent à ton parcours.\n\n"
                "👉 Touche les matières que tu as vues aujourd'hui (ou écris-les) pour qu'on commence ton bilan.",
      });
      return;
    }

    final confirmedSubjects = _parseSubjectsFromInput(
      userText,
      activeChips: _selectedChips,
      fallbackList: previousMemorized,
    );

    // 3. Si aucune matière scolaire valide n'a été reconnue, ne jamais mémoriser un mot aléatoire
    if (confirmedSubjects.isEmpty) {
      final suggested = _subjectsForStudent(student).take(4).join(', ');
      _messages.add({
        'isMe': false,
        'text':
            "Je n'ai pas reconnu de matière scolaire dans « *$userText* » 🙂\n\n"
            "👉 Sélectionne les matières vues aujourd'hui dans la liste ci-dessous ou écris leur nom (ex. **$suggested**).",
      });
      return;
    }

    _matieresAujourdhui = confirmedSubjects;
    _selectedChips
      ..clear()
      ..addAll(confirmedSubjects);

    if (_persistScheduleAdjustmentToday || previousMemorized.isEmpty) {
      _weeklySchedule[_todaySchoolDay] = List<String>.from(confirmedSubjects);
      await _saveMemorizedSchedule();
    }

    _currentStep = 1;
    _currentMatiereIndex = 0;
    _echangesDuJour.clear();

    final firstSubject = _matieresAujourdhui.first;
    final expectedNotion = _nextExpectedNotionForSubject(firstSubject, student);
    final philoMonthSuffix = firstSubject == 'Philosophie' &&
            expectedNotion != null &&
            _studentHasPhilo(student)
        ? ' (${ProgrammeOfficiel.getPhilosophieMoisLabelForNotion(niveau: student.niveau, serie: student.serie, notion: expectedNotion) ?? _currentPhiloMoisLabel} IPN)'
        : '';
    final hintLine = expectedNotion != null
        ? "\n*(Repère de progression Trimestre $_currentTrimester$philoMonthSuffix : **$expectedNotion** — dis-moi si vous avez vu ce chapitre ou un autre en cas de décalage.)*"
        : '';

    final savedNote = (_persistScheduleAdjustmentToday || previousMemorized.isEmpty)
        ? " *(emploi du temps du **$_todayDayLabel** mémorisé)*"
        : " *(ajustement pris en compte pour aujourd'hui sans modifier ton emploi du temps habituel)*";

    _messages.add({
      'isMe': false,
      'text':
          "Merci ! Point du jour enregistré : **${_matieresAujourdhui.join(', ')}**$savedNote.\n\n"
          "Faisons maintenant le tour rapide de chaque cours pour ancrer ce que tu as compris avant que je te rédige ta synthèse finale.\n\n"
          "📘 **Cours 1/${_matieresAujourdhui.length} — $firstSubject**\n"
          "En quelques mots simples, **quelle notion avez-vous abordée aujourd'hui et qu'en as-tu retenu d'essentiel ?**$hintLine",
    });
  }

  // ÉTAPE 1 : L'élève exprime en quelques mots ce qu'il a retenu de chaque cours
  Future<void> _processStep1DebriefMatiere(String eleveResponse) async {
    final student = ref.read(studentProvider);
    final matiere = _matieresAujourdhui[_currentMatiereIndex];
    final total = _matieresAujourdhui.length;

    final expectedNotion = _nextExpectedNotionForSubject(matiere, student);
    final nextNotion = _nextExpectedNotionForSubject(
          matiere,
          student,
          afterNotion: expectedNotion,
        ) ??
        'Approfondissement et exercices d\'application';

    String? rawAiReply;
    try {
      rawAiReply = await _askAleckse(
        _buildStep1DebriefAiPrompt(
          matiere: matiere,
          eleveResponse: eleveResponse,
          expectedNotion: expectedNotion,
          nextNotion: nextNotion,
          student: student,
        ),
      );
    } catch (_) {
      rawAiReply = null;
    }

    final parsed = _parseStep1AiDecision(
      rawAiReply: rawAiReply,
      matiere: matiere,
      eleveResponse: eleveResponse,
      expectedNotion: expectedNotion,
      nextNotion: nextNotion,
      student: student,
    );

    if (parsed.status == _Step1Status.absent) {
      _recallRetries.remove(matiere);
      _currentMatiereIndex++;
      if (_currentMatiereIndex < total) {
        _appendNextSubjectPrompt(parsed.replyText, total, student);
        return;
      }
      final transitionNote = _echangesDuJour.isEmpty
          ? "${parsed.replyText}\n\nComme il n'y a pas eu cours à synthétiser aujourd'hui, préparons directement ta journée de demain."
          : parsed.replyText;
      _advanceToTomorrowStep(student, transitionNote);
      return;
    }

    if (parsed.status == _Step1Status.relance) {
      final attempts = (_recallRetries[matiere] ?? 0) + 1;
      _recallRetries[matiere] = attempts;
      if (attempts < 3) {
        _messages.add({'isMe': false, 'text': parsed.replyText});
        return;
      }
      _messages.add({
        'isMe': false,
        'text':
            "Pas de souci, on laisse **$matiere** de côté pour ce soir : aucune synthèse ne sera inventée pour ce cours. Pense à le revoir demain.",
      });
      _currentMatiereIndex++;
      if (_currentMatiereIndex < total) {
        _appendNextSubjectPrompt('', total, student);
        return;
      }
      if (_echangesDuJour.isEmpty) {
        _messages.add({
          'isMe': false,
          'text':
              "Sans résumé de tes cours, je ne peux pas rédiger ta synthèse. Reviens quand tu auras revu ce que tu as appris aujourd'hui 📚",
        });
        _currentMatiereIndex = total - 1;
        _recallRetries.clear();
        return;
      }
      _advanceToTomorrowStep(student, '');
      return;
    }

    // Statut VALIDE : l'élève a réellement partagé ce qu'il a retenu.
    final resolvedNotion = _detectNotionFromStudentRecall(
      matiere,
      eleveResponse,
      student,
    );
    _lastNotionBySubject[_canonicalSubject(matiere)] = resolvedNotion;

    final resolvedNextNotion = _nextExpectedNotionForSubject(
          matiere,
          student,
          afterNotion: resolvedNotion,
        ) ??
        nextNotion;

    _echangesDuJour.add(
      _DailySubjectExchange(
        matiere: matiere,
        studentRecall: eleveResponse,
        resolvedNotion: resolvedNotion,
        nextProgressionNotion: resolvedNextNotion,
      ),
    );
    await _saveMemorizedSchedule();

    _currentMatiereIndex++;

    if (_currentMatiereIndex < total) {
      _appendNextSubjectPrompt(parsed.replyText, total, student);
      return;
    }

    _advanceToTomorrowStep(student, parsed.replyText);
  }

  void _appendNextSubjectPrompt(
    String feedbackLine,
    int total,
    StudentState student,
  ) {
    final nextMatiere = _matieresAujourdhui[_currentMatiereIndex];
    final expectedNextSubjectNotion =
        _nextExpectedNotionForSubject(nextMatiere, student);
    final hintLine = expectedNextSubjectNotion != null
        ? "\n*(Repère de progression : **$expectedNextSubjectNotion** — précise s'il y a un décalage.)*"
        : '';
    final prefix = feedbackLine.trim().isEmpty ? '' : '$feedbackLine\n\n---\n\n';
    _messages.add({
      'isMe': false,
      'text':
          "$prefix📘 **Cours ${_currentMatiereIndex + 1}/$total — $nextMatiere**\n"
          "En quelques mots, **qu'avez-vous vu dans ce cours aujourd'hui et qu'as-tu retenu ?**$hintLine",
    });
  }

  String _buildStep1DebriefAiPrompt({
    required String matiere,
    required String eleveResponse,
    required String? expectedNotion,
    required String nextNotion,
    required StudentState student,
  }) {
    final expectedText = expectedNotion ?? 'progression du Trimestre $_currentTrimester';
    final philoSituation = matiere == 'Philosophie' && _studentHasPhilo(student)
        ? '\nPosition IPN Philosophie : ${ProgrammeOfficiel.buildPhilosophiePositionSummary(niveau: student.niveau, serie: student.serie, referenceDate: _now, lastSeenNotion: _lastNotionBySubject['Philosophie'])}'
        : '';
    return "DÉBRIEFING EN COURS — Matière : $matiere (${student.niveau}, ${student.serie}, Trimestre $_currentTrimester).\n"
        "Repère de progression : $expectedText | Suite prévue : $nextNotion.$philoSituation\n"
        "Message exact de l'élève : « $eleveResponse »\n\n"
        "Réponds directement à ce que l'élève vient d'écrire (2 à 3 phrases maximum, ton humain, naturel et bienveillant, sans réponse toute faite) :\n"
        "- Si l'élève pose une question sur sa filière ou demande si cette matière fait partie de sa série (${student.niveau} ${student.serie} au Gabon, ex: SES uniquement en série B / STMG), réponds d'abord directement et honnêtement à sa question ; si la matière n'est pas dans sa série, termine par [STATUT:ABSENT] pour passer à la suite.\n"
        "- Si l'élève explique qu'il n'y a pas eu cours (professeur absent, cours annulé, élève absent), reconnais-le simplement sans lui demander de résumé.\n"
        "- IMPORTANT : Si l'élève donne SEULEMENT le nom de la matière ou le titre d'un chapitre sans expliquer en au moins une phrase ce qu'il a compris ou retenu (une idée clé, une définition, un auteur, un exemple), NE VALIDE JAMAIS : encourage-le et demande-lui de formuler en 1 ou 2 phrases ce qu'il a retenu, puis termine par [STATUT:RELANCE].\n"
        "- S'il donne un vrai résumé ou une idée clé du cours (avec ses propres mots), réagis précisément à ce qu'il a dit (valide ce qui est juste, clarifie brièvement si besoin) sans rédiger la synthèse finale, puis termine par [STATUT:VALIDE].\n"
        "- S'il reste vague ou sans contenu sur le cours, réponds à sa remarque et pose une question courte pour l'aider à formuler en 1 ou 2 phrases ce qu'il a retenu.\n\n"
        "Termine impérativement ta réponse sur une nouvelle ligne par EXACTEMENT l'une de ces 3 balises :\n"
        "[STATUT:ABSENT]\n"
        "[STATUT:VALIDE]\n"
        "[STATUT:RELANCE]";
  }

  _Step1Decision _parseStep1AiDecision({
    required String? rawAiReply,
    required String matiere,
    required String eleveResponse,
    required String? expectedNotion,
    required String nextNotion,
    required StudentState student,
  }) {
    final raw = (rawAiReply ?? '').trim();
    final hasExplicitTag = raw.contains('[STATUT:ABSENT]') ||
        raw.contains('[STATUT:VALIDE]') ||
        raw.contains('[STATUT:RELANCE]');
    final isCahierMock = raw.contains('===DEBUT_CAHIER===');

    _Step1Status status;
    if (raw.contains('[STATUT:ABSENT]')) {
      status = _Step1Status.absent;
    } else if (raw.contains('[STATUT:VALIDE]')) {
      // Verrou pédagogique : ne jamais valider si l'élève n'a donné que le nom
      // de la matière ou le titre du chapitre sans dire ce qu'il en a retenu.
      status = _hasRealStudentExplanation(matiere, eleveResponse, student)
          ? _Step1Status.valide
          : _Step1Status.relance;
    } else if (raw.contains('[STATUT:RELANCE]')) {
      status = _Step1Status.relance;
    } else if (_isAbsenceMessage(eleveResponse)) {
      status = _Step1Status.absent;
    } else if (_isSubstantiveRecall(matiere, eleveResponse, student)) {
      status = _Step1Status.valide;
    } else {
      status = _Step1Status.relance;
    }

    var cleanText = raw
        .replaceAll('[STATUT:ABSENT]', '')
        .replaceAll('[STATUT:VALIDE]', '')
        .replaceAll('[STATUT:RELANCE]', '')
        .trim();

    final forcedRelanceOnShortTitle =
        raw.contains('[STATUT:VALIDE]') && status == _Step1Status.relance;

    if (cleanText.isEmpty ||
        isCahierMock ||
        forcedRelanceOnShortTitle ||
        (!hasExplicitTag && status == _Step1Status.absent)) {
      if (status == _Step1Status.absent) {
        cleanText =
            "C'est noté pour **$matiere** : pas de cours aujourd'hui. Aucune synthèse ne sera inventée sur cette matière.";
      } else if (status == _Step1Status.valide) {
        final resolved = _detectNotionFromStudentRecall(matiere, eleveResponse, student);
        cleanText = _buildWarmTutorStep1Rebound(
          matiere: matiere,
          resolvedNotion: resolved,
          nextNotion: nextNotion,
        );
      } else {
        final trimmed = eleveResponse.trim();
        final looksLikeJustSubjectOrTitle =
            trimmed.isNotEmpty && trimmed.split(RegExp(r'\s+')).length <= 6;
        cleanText = looksLikeJustSubjectOrTitle
            ? "Bien noté pour **$matiere** ! Avant de valider ta révision et de passer à la suite, dis-moi avec tes propres mots **en 1 ou 2 phrases** ce que tu as retenu de ce cours (une définition, une idée clé, un auteur ou un exemple vu en classe) 🙂"
            : "Je n'ai pas encore de résumé de ton cours de **$matiere** 🙂\n"
                "Dis-moi en une ou deux phrases ce que tu en as retenu (une définition, une idée, un exemple), ou touche une notion ci-dessous pour l'insérer et la compléter.";
      }
    }

    return _Step1Decision(status: status, replyText: cleanText);
  }

  bool _isAbsenceMessage(String text) {
    final low = text.toLowerCase();
    return low.contains('absent') ||
        low.contains('absente') ||
        low.contains('pas eu cours') ||
        low.contains('pas de cours') ||
        low.contains('annulé') ||
        low.contains('annule') ||
        low.contains('pas venu') ||
        low.contains('pas venue') ||
        low.contains('pas fait cours');
  }

  /// Vérifie que l'élève a réellement formulé une explication ou une idée retenue
  /// (et non simplement répété le nom de la matière ou le titre brut d'un chapitre).
  bool _hasRealStudentExplanation(
    String subject,
    String text,
    StudentState student,
  ) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return false;
    final allTokens = trimmed
        .toLowerCase()
        .split(RegExp(r'[^a-zàâçéèêëîïôûùüÿœæ0-9]+'))
        .where((w) => w.isNotEmpty)
        .toList();
    // Une vraie phrase retenue comporte au moins 6 mots (ex: "j'ai retenu que...")
    if (allTokens.length < 6) return false;

    final low = trimmed.toLowerCase();
    final subjectLow = subject.toLowerCase();
    final subjectCanonLow = _canonicalSubject(subject).toLowerCase();
    if (low == subjectLow || low == subjectCanonLow) return false;

    // Si le texte est identique à un titre de notion du programme (clic puce sans phrase), refuser.
    final notions = _getTrimesterNotionsForSubject(subject, student);
    for (final n in notions) {
      if (low == n.trim().toLowerCase()) return false;
    }

    const filler = {
      'cours', 'vu', 'vue', 'vus', 'aujourd', 'hui', 'aujourd\'hui', 'chapitre',
      'notion', 'avons', 'avait', 'cest', 'quon', 'dans', 'pour', 'avec',
      'nous', 'fait', 'etait', 'était', 'rien', 'tout', 'dit', 'parle', 'parlé',
      'madame', 'monsieur', 'prof', 'professeur', 'oui', 'non', 'bien', 'cela',
      'cette', 'comme', 'mais', 'donc', 'sur', 'les', 'des', 'une', 'que',
      'qui', 'est', 'sont', 'ont', 'mon', 'ton', 'son', 'notre',
    };
    final meaningful = allTokens
        .where((w) =>
            w.length >= 4 &&
            !filler.contains(w) &&
            w != subjectLow &&
            w != subjectCanonLow)
        .toSet();
    return meaningful.length >= 3;
  }

  /// Une réponse est « substantielle » si elle contient une vraie phrase
  /// d'explication (et pas seulement le nom de la matière ou le titre brut).
  bool _isSubstantiveRecall(
    String subject,
    String text,
    StudentState student,
  ) {
    return _hasRealStudentExplanation(subject, text, student);
  }

  void _advanceToTomorrowStep(StudentState student, String feedbackLine) {
    _recallRetries.clear();
    // Toutes les matières du jour ont été débriefées -> Étape 2 : Anticipation de demain
    _currentStep = 2;
    final memorizedTomorrow = _weeklySchedule[_tomorrowSchoolDay] ?? const [];
    _tomorrowSelectedChips
      ..clear()
      ..addAll(memorizedTomorrow);

    final String tomorrowPromptBlock;
    if (memorizedTomorrow.isNotEmpty) {
      final details = memorizedTomorrow.map((subj) {
        final next = _nextExpectedNotionForSubject(subj, student);
        final monthTag = subj == 'Philosophie' &&
                next != null &&
                _studentHasPhilo(student)
            ? ' (${ProgrammeOfficiel.getPhilosophieMoisLabelForNotion(niveau: student.niveau, serie: student.serie, notion: next) ?? _currentPhiloMoisLabel})'
            : '';
        return next != null
            ? "• **$subj** → prochaine notion prévue au Trimestre $_currentTrimester$monthTag : *$next*"
            : "• **$subj** → suite de la progression en cours";
      }).join('\n');

      tomorrowPromptBlock =
          "🔭 **Anticipons ta journée de demain ($_tomorrowDayLabel)** :\n"
          "D'après ton emploi du temps et ta progression actuelle, voici ce qui t'attend :\n"
          "$details\n\n"
          "👉 **Confirme ou ajuste tes matières de demain ci-dessous**, et dis-moi en quelques mots si un thème particulier est prévu ou ce que t'évoque cette suite — je rédigerai juste après ta **Synthèse de référence complète à recopier dans ton Cahier EduPocket** !";
    } else {
      tomorrowPromptBlock =
          "🔭 **Anticipons ta journée de demain ($_tomorrowDayLabel)** :\n"
          "Sélectionne ou tape les matières que tu auras demain **$_tomorrowDayLabel** *(je les mémoriserai dans ton emploi du temps)* et précise si ton professeur a annoncé un chapitre particulier.\n\n"
          "👉 Dès ta validation, je t'aiderai à anticiper les notions de demain et je rédigerai **toute ta Synthèse de référence prête à recopier dans ton Cahier EduPocket** !";
    }

    _messages.add({
      'isMe': false,
      'text': feedbackLine.isEmpty
          ? tomorrowPromptBlock
          : "$feedbackLine\n\n---\n\n$tomorrowPromptBlock",
    });
  }

  String _buildWarmTutorStep1Rebound({
    required String matiere,
    required String resolvedNotion,
    required String nextNotion,
  }) {
    return "Bien reçu pour **$matiere** (*$resolvedNotion*) ! "
        "Je garde l'essentiel de ce point et je le reformulerai proprement, sans aucune approximation, dans ta synthèse finale *(la suite logique dans ta progression portera sur : $nextNotion)*.";
  }

  // ÉTAPE 2 -> 3 : Anticipation de demain + Synthèse de Référence solide pour le Cahier EduPocket
  Future<void> _processStep2AnticipateAndSummarize(String eleveResponse) async {
    final student = ref.read(studentProvider);
    final previousTomorrow = _weeklySchedule[_tomorrowSchoolDay] ?? const [];

    _matieresDemain = _parseSubjectsFromInput(
      eleveResponse,
      activeChips: _tomorrowSelectedChips,
      fallbackList:
          previousTomorrow.isNotEmpty ? previousTomorrow : _matieresAujourdhui,
    );

    _tomorrowSelectedChips
      ..clear()
      ..addAll(_matieresDemain);

    // Mémorisation de l'emploi du temps du lendemain (pendant les 3 premières semaines ou s'il était vide)
    if (_isInCalibrationPhase || previousTomorrow.isEmpty) {
      _weeklySchedule[_tomorrowSchoolDay] = List<String>.from(_matieresDemain);
      await _saveMemorizedSchedule();
    }

    final synthesisPrompt = _buildFinalSynthesisAiPrompt(
      student: student,
      tomorrowStudentInput: eleveResponse,
    );

    String? rawAiReply;
    try {
      rawAiReply = await _askAleckse(synthesisPrompt);
    } catch (_) {
      rawAiReply = null;
    }

    final extractedCahier = _extractCleanCahierBlock(rawAiReply);
    final fallbackCahier = _buildCleanFallbackCahierSynthesis(
      student: student,
      anticipationNote: eleveResponse,
    );

    _syntheseCahierFinale =
        (extractedCahier != null && extractedCahier.trim().isNotEmpty)
            ? extractedCahier.trim()
            : fallbackCahier;

    final chatPresentation = (rawAiReply != null && rawAiReply.trim().isNotEmpty)
        ? rawAiReply
            .replaceAll('===DEBUT_CAHIER===', '')
            .replaceAll('===FIN_CAHIER===', '')
            .trim()
        : "Bravo pour cet échange structuré ! Tu es prêt(e) à aborder tes cours de **$_tomorrowDayLabel** avec une longueur d'avance.\n\n"
            "Voici ta **Synthèse de référence**, rédigée sans aucune hésitation et prête à être recopiée telle quelle dans ton **Cahier EduPocket** :\n\n"
            "$_syntheseCahierFinale";

    _currentStep = 3;
    _isFinished = true;
    _sessionTimer?.cancel();

    await ref.read(studentProvider.notifier).addCreditsEva(50);
    await ref
        .read(studentProvider.notifier)
        .recordDailyEffort(DailyEffortTask.synthesisOrAleckse);
    StudentActivityTraceService.record(
      eventType: 'rituel_aleckse',
      discipline: 'general',
      notionTitle: _matieresAujourdhui.join(', '),
      nextNotionTitle: _matieresDemain.join(', '),
      durationSeconds: (420 - _remainingSeconds).clamp(0, 420),
    );

    _messages.add({
      'isMe': false,
      'text': "$chatPresentation\n\n"
          "---\n"
          "🏆 **Rituel du Soir validé (+50 Crédits EVA) !** Touche **Voir mon Cahier EduPocket** pour copier ou recopier ta synthèse propre.",
    });

    if (mounted) {
      _showCelebrationDialog();
    }
  }

  String _buildFinalSynthesisAiPrompt({
    required StudentState student,
    required String tomorrowStudentInput,
  }) {
    final dateStr =
        '${_now.day.toString().padLeft(2, '0')}/${_now.month.toString().padLeft(2, '0')}/${_now.year}';
    final buffer = StringBuffer()
      ..writeln(
          'Nous arrivons à la conclusion du Rituel du Soir ($dateStr — $_todayDayLabel) pour un élève de ${student.niveau} (série/filière : ${student.serie}, Trimestre $_currentTrimester).')
      ..writeln()
      ..writeln('COURS VUS AUJOURD\'HUI ET RETOURS BRUTS DE L\'ÉLÈVE :');

    for (final e in _echangesDuJour) {
      final philoGuide = e.matiere == 'Philosophie'
          ? ' | Mois IPN officiel : ${ProgrammeOfficiel.getPhilosophieMoisLabelForNotion(niveau: student.niveau, serie: student.serie, notion: e.resolvedNotion) ?? _currentPhiloMoisLabel} | Repère didactique IPN : ${NotionPrompts.getPromptForNotion(e.resolvedNotion)}'
          : '';
      buffer.writeln(
        '- Matière : ${e.matiere} | Notion identifiée dans la progression : "${e.resolvedNotion}" | '
        'Prochaine notion dans la progression trimestrielle : "${e.nextProgressionNotion}" | '
        'Ce que l\'élève a dit avec ses mots : "${e.studentRecall}"$philoGuide',
      );
    }

    buffer
      ..writeln()
      ..writeln('COURS PRÉVUS DEMAIN ($_tomorrowDayLabel) :');
    for (final subj in _matieresDemain) {
      final next = _nextExpectedNotionForSubject(subj, student) ??
          'Suite de la progression du Trimestre $_currentTrimester';
      buffer.writeln(
          '- $subj : notion attendue selon la progression trimestrielle = "$next"');
    }
    buffer
      ..writeln('Précision de l\'élève pour demain : "$tomorrowStudentInput"')
      ..writeln()
      ..writeln('TA MISSION MAINTENANT :')
      ..writeln(
          '1. Commence par 2 phrases bienveillantes qui aident l\'élève à anticiper concrètement ses cours de demain ($_tomorrowDayLabel).')
      ..writeln(
          '2. Ensuite, place entre les balises exactes ===DEBUT_CAHIER=== et ===FIN_CAHIER=== la SYNTHÈSE DE RÉFÉRENCE prête à être recopiée telle quelle dans le Cahier EduPocket :')
      ..writeln(
          '   - Pour CHAQUE notion abordée aujourd\'hui :')
      ..writeln(
          '     a) Reformule le concept de manière claire, pédagogique et rigoureuse (SANS JAMAIS reprendre les hésitations, erreurs, approximations ou questions de l\'élève).')
      ..writeln(
          '     b) Explique brièvement son utilité pratique ou son importance dans le programme officiel.')
      ..writeln(
          '     c) Enchaîne brièvement sur la notion clé qui sera abordée à la séance suivante / demain, en cohérence avec la progression trimestrielle.')
      ..writeln(
          '   - Termine le bloc cahier par une courte rubrique "CAP SUR DEMAIN ($_tomorrowDayLabel)" indiquant pour chaque matière de demain la notion clé à anticiper et la question directrice à garder en tête.')
      ..writeln(
          '   - Rappel : zéro balise LaTeX (\$), uniquement du texte propre et rigoureux.');

    return buffer.toString();
  }

  String? _extractCleanCahierBlock(String? rawAiReply) {
    if (rawAiReply == null || rawAiReply.trim().isEmpty) return null;
    final startIdx = rawAiReply.indexOf('===DEBUT_CAHIER===');
    final endIdx = rawAiReply.indexOf('===FIN_CAHIER===');
    if (startIdx != -1 && endIdx != -1 && endIdx > startIdx) {
      return rawAiReply
          .substring(startIdx + '===DEBUT_CAHIER==='.length, endIdx)
          .trim();
    }
    return rawAiReply.trim();
  }

  /// Synthèse de référence locale garantie propre (sans aucune reprise brute des hésitations de l'élève)
  /// utilisée uniquement si le réseau / serveur IA est indisponible.
  String _buildCleanFallbackCahierSynthesis({
    required StudentState student,
    required String anticipationNote,
  }) {
    final dateStr =
        '${_now.day.toString().padLeft(2, '0')}/${_now.month.toString().padLeft(2, '0')}/${_now.year}';
    final nivLabel =
        student.niveau.trim().isEmpty ? 'Secondaire' : student.niveau.trim();
    final serieLabel =
        student.serie.trim().isEmpty ? '' : ' (${student.serie.trim()})';

    final buffer = StringBuffer()
      ..writeln(
          '📓 CAHIER EDUPOCKET — SYNTHÈSE DE RÉFÉRENCE ($dateStr · $_todayDayLabel)')
      ..writeln('Classe : $nivLabel$serieLabel · Trimestre $_currentTrimester')
      ..writeln('════════════════════════════════════════');

    buffer.writeln('\n📌 I. SYNTHÈSE DES NOTIONS DU JOUR\n');
    for (final e in _echangesDuJour) {
      buffer
        ..writeln('▶ ${e.matiere.toUpperCase()} — ${e.resolvedNotion}')
        ..writeln(
            '• L\'essentiel à retenir : ${_rigorousConceptSummary(e.matiere, e.resolvedNotion)}')
        ..writeln(
            '• Importance au programme : ${_practicalImportanceSummary(e.matiere, e.resolvedNotion)}')
        ..writeln(
            '• Suite dans la progression : Cette notion prépare directement l\'étude de « ${e.nextProgressionNotion} ».\n');
    }

    buffer.writeln('🔭 II. CAP SUR DEMAIN (${_tomorrowDayLabel.toUpperCase()})\n');
    if (_matieresDemain.isEmpty) {
      buffer.writeln(
          '• Relire attentivement les définitions clés ci-dessus pour consolider les acquis de la semaine.');
    } else {
      for (final subj in _matieresDemain) {
        final next = _nextExpectedNotionForSubject(subj, student) ??
            'Suite de la séquence du Trimestre $_currentTrimester';
        buffer.writeln(
          '• [$subj] Notion à anticiper : « $next » — Identifier dès l\'ouverture du cours la définition centrale et le lien avec la leçon précédente.',
        );
      }
    }

    return buffer.toString().trim();
  }

  String _rigorousConceptSummary(String matiere, String notion) {
    if (matiere == 'Philosophie') {
      final guide = NotionPrompts.getPromptForNotion(notion);
      final cleanGuide = guide
          .replaceAll(RegExp(r'^Question directrice\s*:\s*'), 'Problème directeur : ')
          .replaceAll("Guide l'élève sur", 'Maîtriser')
          .replaceAll('Rappelle ', 'Comprendre ')
          .replaceAll('Problématise ', 'Analyser ')
          .replaceAll('Oppose ', 'Articuler et confronter ')
          .replaceAll('Interroge ', 'Examiner rigoureusement ')
          .replaceAll('Demande si ', 'Déterminer dans quelle mesure ')
          .replaceAll('Distingue ', 'Distinguer rigoureusement ')
          .replaceAll('Aborde ', 'Maîtriser ');
      return cleanGuide;
    }
    return 'Maîtriser les définitions exactes, les propriétés fondamentales et la méthode de résolution associées au chapitre « $notion » du programme officiel IPN.';
  }

  String _practicalImportanceSummary(String matiere, String notion) {
    switch (matiere) {
      case 'Philosophie':
        return 'Notion structurante du programme IPN mobilisable en dissertation (conceptualisation, problématisation, argumentation) comme à l\'explication de texte.';
      case 'Maths':
      case 'Physique-Chimie':
      case 'SVT':
        return 'Indispensable pour justifier rigoureusement les étapes d\'un exercice d\'application, d\'un travail pratique et des situations d\'intégration évaluées.';
      case 'Français':
        return 'Renforce la précision de l\'expression écrite, l\'analyse méthodique des textes et la qualité de l\'argumentation aux épreuves officielles.';
      default:
        return 'Constitue un repère clé de la progression trimestrielle pour réussir les évaluations de classe et relier les savoirs à des situations concrètes.';
    }
  }

  Future<void> _sendFreeAiMessage(String text) async {
    try {
      final reply = await _askAleckse(text);
      _messages.add({
        'isMe': false,
        'text': reply ??
            'Je reste à ton écoute ! Tu peux ouvrir ton Cahier EduPocket en bas à gauche pour recopier ta synthèse.',
      });
    } on AleckseException catch (e) {
      _messages.add({'isMe': false, 'text': e.userMessage});
    } catch (_) {
      _messages.add({
        'isMe': false,
        'text':
            'Garde précieusement ta synthèse dans ton Cahier EduPocket pour tes cours de demain !',
      });
    }
  }

  void _showCelebrationDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Colors.amber, Colors.orangeAccent],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.withValues(alpha: 0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.workspace_premium,
                size: 46,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Synthèse du Soir Prête ! 🎉',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              '+50 Crédits EVA',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w900,
                color: Color(0xFF6A4C93),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'ALECKSE a rédigé ta synthèse de référence propre et structurée, prête à être recopiée telle quelle dans ton Cahier EduPocket.',
              style: TextStyle(
                fontSize: 13.5,
                color: AppColors.textMuted,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  _openCahierBottomSheet();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A4C93),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.menu_book),
                label: const Text(
                  'Voir mon Cahier EduPocket',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openCahierBottomSheet() {
    final ficheText = _syntheseCahierFinale.trim().isNotEmpty
        ? _syntheseCahierFinale.trim()
        : _buildCleanFallbackCahierSynthesis(
            student: ref.read(studentProvider),
            anticipationNote: '',
          );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(ctx).size.height * 0.84,
        ),
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.edit_note, color: Color(0xFF6A4C93), size: 28),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Mon Cahier EduPocket',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Synthèse de référence rédigée par ALECKSE — prête à recopier telle quelle dans ton cahier :',
              style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
            ),
            const SizedBox(height: 14),
            Flexible(
              child: SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.blueGrey.shade200),
                  ),
                  child: SelectableText(
                    ficheText,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.48,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: ficheText));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        '📋 Synthèse de référence copiée dans le presse-papiers !',
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B4D3E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.copy, size: 18),
                label: const Text('Copier la synthèse'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openWeeklyScheduleSheet() async {
    final draft = <int, Set<String>>{
      for (final day in _weekdayLabels.keys)
        day: Set<String>.from(_weeklySchedule[day] ?? const []),
    };
    int activeDay = _todaySchoolDay;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final currentDaySet = draft[activeDay]!;
          return Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.85,
            ),
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF0F172A),
              borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_month_rounded,
                      color: Colors.amber,
                      size: 24,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Mon Emploi du Temps (Lundi – Samedi)',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                Text(
                  _isInCalibrationPhase
                      ? 'Semaine $_calibrationWeekNumber/3 : renseigne ou ajuste tes matières par jour afin qu\'ALECKSE te les propose automatiquement chaque soir.'
                      : 'Emploi du temps mémorisé : tu peux ajuster un jour si ton planning de classe a changé.',
                  style: const TextStyle(color: Colors.white70, fontSize: 12.5),
                ),
                const SizedBox(height: 14),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _weekdayLabels.entries.map((entry) {
                      final isSelected = entry.key == activeDay;
                      final count = draft[entry.key]?.length ?? 0;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(
                            count > 0
                                ? '${entry.value} ($count)'
                                : entry.value,
                          ),
                          selected: isSelected,
                          selectedColor: Colors.amber,
                          backgroundColor: const Color(0xFF1E293B),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.black : Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          onSelected: (_) {
                            setSheetState(() {
                              activeDay = entry.key;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 14),
                Flexible(
                  child: SingleChildScrollView(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _subjectsForStudent(ref.read(studentProvider)).map((subj) {
                        final checked = currentDaySet.contains(subj);
                        return FilterChip(
                          label: Text(subj),
                          selected: checked,
                          selectedColor: const Color(0xFF6A4C93),
                          backgroundColor: const Color(0xFF1E293B),
                          checkmarkColor: Colors.amber,
                          labelStyle: TextStyle(
                            color: checked ? Colors.white : Colors.white70,
                            fontWeight:
                                checked ? FontWeight.bold : FontWeight.normal,
                          ),
                          onSelected: (val) {
                            setSheetState(() {
                              if (val) {
                                currentDaySet.add(subj);
                              } else {
                                currentDaySet.remove(subj);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      _weeklySchedule.clear();
                      for (final entry in draft.entries) {
                        if (entry.value.isNotEmpty) {
                          _weeklySchedule[entry.key] = entry.value.toList();
                        }
                      }
                      _computeSchoolDays();
                      await _saveMemorizedSchedule();
                      if (!mounted) return;
                      final student = ref.read(studentProvider);
                      final memToday =
                          _weeklySchedule[_todaySchoolDay] ?? const [];
                      final memTomorrow =
                          _weeklySchedule[_tomorrowSchoolDay] ?? const [];
                      setState(() {
                        if (_currentStep == 0) {
                          _selectedChips
                            ..clear()
                            ..addAll(memToday);
                          if (_messages.length == 1) {
                            _messages[0] = {
                              'isMe': false,
                              'text': _buildOpeningGreeting(
                                student: student,
                                memorizedToday: memToday,
                                memorizedTomorrow: memTomorrow,
                              ),
                            };
                          }
                        }
                        _tomorrowSelectedChips
                          ..clear()
                          ..addAll(memTomorrow);
                      });
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.save_rounded, size: 18),
                    label: const Text(
                      'Mémoriser mon emploi du temps',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);
    final suggestedNotions = _suggestedNotionsForCurrentSubject(student);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: EduAppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        fallbackRoute: '/hub?view=disciplines',
        breadcrumbDark: true,
        titleSpacing: 0,
        breadcrumbs: const [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Rituel du Soir'),
        ],
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🌙 Le Rituel du Soir',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
            ),
            Text(
              '$_todayDayLabel • 7 min max',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11.5, color: Colors.amber.shade300),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Mon emploi du temps',
            visualDensity: VisualDensity.compact,
            icon: const Icon(
              Icons.calendar_month_rounded,
              color: Colors.amber,
              size: 20,
            ),
            onPressed: _openWeeklyScheduleSheet,
          ),
          Container(
            margin: const EdgeInsets.only(right: 6, top: 10, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _remainingSeconds <= 60
                  ? Colors.redAccent.withValues(alpha: 0.22)
                  : Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _remainingSeconds <= 60
                    ? Colors.redAccent
                    : Colors.white24,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.timer_outlined,
                  size: 13,
                  color: _remainingSeconds <= 60
                      ? Colors.redAccent.shade100
                      : Colors.white,
                ),
                const SizedBox(width: 3),
                Text(
                  _formatRemainingTime(),
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                    color: _remainingSeconds <= 60
                        ? Colors.redAccent.shade100
                        : Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 10, top: 10, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.6)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.stars, color: Colors.amber, size: 14),
                const SizedBox(width: 3),
                Text(
                  '${student.creditsEva} EVA',
                  style: const TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: _isInitializingSchedule
            ? const Center(
                child: CircularProgressIndicator(color: Colors.amber),
              )
            : Column(
                children: [
                  _buildStepIndicator(),
                  Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final msg = _messages[index];
                        final isMe = msg['isMe'] == true;
                        return _buildMessageBubble(
                          msg['text'] as String,
                          isMe,
                        );
                      },
                    ),
                  ),
                  if (_isLoading)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.amber,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              _currentStep == 2
                                  ? 'ALECKSE rédige ta synthèse de référence pour le Cahier EduPocket...'
                                  : 'ALECKSE t\'écoute et note ta progression...',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (_currentStep == 0)
                    _buildSubjectSelectionPanel(isTomorrow: false),
                  if (_currentStep == 1 && suggestedNotions.isNotEmpty)
                    _buildProgressionNotionHints(suggestedNotions),
                  if (_currentStep == 2)
                    _buildSubjectSelectionPanel(isTomorrow: true),
                  _buildInputBar(),
                ],
              ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: const Color(0xFF1E293B),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _stepChip('1. Point du jour', _currentStep == 0, _currentStep > 0),
            const Icon(Icons.chevron_right, color: Colors.white24, size: 16),
            _stepChip(
              _matieresAujourdhui.isNotEmpty
                  ? '2. Retenu (${_echangesDuJour.length}/${_matieresAujourdhui.length})'
                  : '2. Retenu',
              _currentStep == 1,
              _currentStep > 1,
            ),
            const Icon(Icons.chevron_right, color: Colors.white24, size: 16),
            _stepChip('3. Anticiper demain', _currentStep == 2, _currentStep > 2),
            const Icon(Icons.chevron_right, color: Colors.white24, size: 16),
            _stepChip('4. Cahier EduPocket', _currentStep == 3, _isFinished),
          ],
        ),
      ),
    );
  }

  Widget _stepChip(String label, bool isActive, bool isDone) {
    final borderColor = isActive
        ? Colors.amber
        : (isDone ? Colors.greenAccent.withValues(alpha: 0.6) : Colors.white12);
    final textColor = isActive
        ? Colors.amber
        : (isDone ? Colors.greenAccent.shade200 : Colors.white54);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isActive
            ? Colors.amber.withValues(alpha: 0.18)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildProgressionNotionHints(List<String> notions) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 6),
      color: const Color(0xFF1E293B),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Repères de ta progression (touche une notion pour l\'insérer, puis dis ce que tu as retenu) :',
            style: TextStyle(color: Colors.white70, fontSize: 11.5),
          ),
          const SizedBox(height: 5),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: notions.map((notion) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    label: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 260),
                      child: Text(
                        notion,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontSize: 11.5),
                      ),
                    ),
                    backgroundColor: const Color(0xFF0F172A),
                    side: const BorderSide(color: Colors.white24),
                    onPressed: () {
                      final current = _inputController.text.trim();
                      final nextText = current.isEmpty
                          ? '$notion — j\'ai retenu que '
                          : '$notion : $current';
                      _inputController.value = TextEditingValue(
                        text: nextText,
                        selection:
                            TextSelection.collapsed(offset: nextText.length),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectSelectionPanel({required bool isTomorrow}) {
    final student = ref.watch(studentProvider);
    final subjects = _subjectsForStudent(student);
    final activeSet = isTomorrow ? _tomorrowSelectedChips : _selectedChips;
    final dayLabel = isTomorrow ? _tomorrowDayLabel : _todayDayLabel;
    final hadMemorizedToday =
        (_weeklySchedule[_todaySchoolDay] ?? const []).isNotEmpty;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      color: const Color(0xFF1E293B),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isTomorrow
                ? 'Cours prévus demain ($dayLabel) — valide ou ajuste :'
                : (hadMemorizedToday
                    ? 'Cours prévus ce $dayLabel — valide si tout a été vu ou ajuste :'
                    : 'Sélectionne tes matières vues ce $dayLabel :'),
            style: const TextStyle(color: Colors.white70, fontSize: 11.5),
          ),
          const SizedBox(height: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 110),
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: subjects.map((subject) {
                  final canon = _canonicalSubject(subject);
                  final isSelected = activeSet.contains(canon) ||
                      activeSet.contains(subject);
                  return FilterChip(
                    label: Text(canon),
                    selected: isSelected,
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    selectedColor: const Color(0xFF6A4C93),
                    backgroundColor: const Color(0xFF0F172A),
                    checkmarkColor: Colors.amber,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontSize: 11.5,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFF8B5CF6)
                            : Colors.white24,
                      ),
                    ),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          activeSet.add(canon);
                        } else {
                          activeSet
                            ..remove(canon)
                            ..remove(subject);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ),
          ),
          if (!isTomorrow && hadMemorizedToday && !_isInCalibrationPhase) ...[
            const SizedBox(height: 4),
            InkWell(
              onTap: () {
                setState(() {
                  _persistScheduleAdjustmentToday =
                      !_persistScheduleAdjustmentToday;
                });
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: _persistScheduleAdjustmentToday,
                    visualDensity: VisualDensity.compact,
                    activeColor: Colors.amber,
                    checkColor: Colors.black,
                    onChanged: (val) {
                      setState(() {
                        _persistScheduleAdjustmentToday = val ?? false;
                      });
                    },
                  ),
                  Flexible(
                    child: Text(
                      'Enregistrer aussi ce changement pour tous les $_todayDayLabel',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (activeSet.isNotEmpty) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isLoading
                    ? null
                    : () => _handleUserSubmit(activeSet.join(', ')),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.check_circle_outline, size: 17),
                label: Text(
                  isTomorrow
                      ? 'Confirmer demain & générer ma synthèse (${activeSet.length})'
                      : 'Valider mes cours du jour (${activeSet.length})',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageBubble(String text, bool isMe) {
    final safeText = text.trim().isEmpty
        ? 'Réponse indisponible. Reformule ta réponse.'
        : text;
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.84,
        ),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF6A4C93) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(isMe ? 18 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 18),
          ),
          border: Border.all(
            color: isMe
                ? const Color(0xFF8B5CF6).withValues(alpha: 0.5)
                : Colors.white12,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isMe) ...[
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AleckseMiniAvatar(
                    size: 22,
                    borderWidth: 1.4,
                    borderColor: Colors.amber,
                  ),
                  SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'ALECKSE • Tutrice Pédagogique',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
            ],
            if (isMe)
              Text(
                safeText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.45,
                ),
              )
            else
              MarkdownBody(
                data: MathTextFormatter.format(safeText),
                selectable: true,
                styleSheet:
                    MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
                  p: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.45,
                  ),
                  h1: const TextStyle(
                    color: Colors.amber,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  h2: const TextStyle(
                    color: Colors.amber,
                    fontSize: 16.5,
                    fontWeight: FontWeight.bold,
                  ),
                  h3: const TextStyle(
                    color: Colors.amber,
                    fontSize: 15.5,
                    fontWeight: FontWeight.bold,
                  ),
                  h4: const TextStyle(
                    color: Colors.white,
                    fontSize: 14.5,
                    fontWeight: FontWeight.bold,
                  ),
                  h5: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  h6: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                  ),
                  strong: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  em: const TextStyle(
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                  del: const TextStyle(
                    color: Colors.white70,
                    decoration: TextDecoration.lineThrough,
                  ),
                  a: const TextStyle(
                    color: Colors.amber,
                    decoration: TextDecoration.underline,
                  ),
                  blockquote: const TextStyle(
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                  blockquoteDecoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: const Border(
                      left: BorderSide(color: Colors.amber, width: 3),
                    ),
                  ),
                  code: const TextStyle(
                    color: Colors.amber,
                    backgroundColor: Color(0xFF0F172A),
                    fontFamily: 'monospace',
                  ),
                  codeblockDecoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  tableHead: const TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                  ),
                  tableBody: const TextStyle(
                    color: Colors.white,
                  ),
                  listBullet: const TextStyle(color: Colors.amber),
                  horizontalRuleDecoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.white24, width: 1),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    final hint = switch (_currentStep) {
      0 => 'Ou tape un ajustement (ex: Philosophie, Français)...',
      1 => 'Dis en quelques mots ce que tu as retenu...',
      2 => 'Précise le chapitre de demain ou valide ci-dessus...',
      _ => 'Pose une question complémentaire à ALECKSE...',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF1E293B),
        border: Border(top: BorderSide(color: Colors.white10)),
      ),
      child: Row(
        children: [
          if (_isFinished)
            IconButton(
              icon: const Icon(Icons.menu_book, color: Colors.amber),
              tooltip: 'Voir mon Cahier EduPocket',
              onPressed: _openCahierBottomSheet,
            ),
          Expanded(
            child: TextField(
              controller: _inputController,
              style: const TextStyle(color: Colors.white, fontSize: 13.5),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: Colors.white38, fontSize: 12.5),
                filled: true,
                fillColor: const Color(0xFF0F172A),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Colors.white24),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Colors.white12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Colors.amber),
                ),
              ),
              onSubmitted: (_) => _handleUserSubmit(),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.amber,
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.black, size: 18),
              onPressed: _handleUserSubmit,
            ),
          ),
        ],
      ),
    );
  }
}

enum _Step1Status { valide, relance, absent }

class _Step1Decision {
  final _Step1Status status;
  final String replyText;
  const _Step1Decision({required this.status, required this.replyText});
}
