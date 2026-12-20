import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/providers/student_provider.dart';
import '../../screens/auth/mobile_money_payment_modal.dart';
import '../payments/payment_settings_service.dart';
import 'bac_blanc_exam_room_screen.dart';
import 'bac_blanc_models.dart';
import 'bac_blanc_service.dart';
import 'bac_blanc_teacher_space_screen.dart';
import 'bac_blanc_transcript_screen.dart';

class BacBlancHubScreen extends ConsumerStatefulWidget {
  final BacBlancService? service;

  const BacBlancHubScreen({super.key, this.service});

  @override
  ConsumerState<BacBlancHubScreen> createState() => _BacBlancHubScreenState();
}

class _BacBlancHubScreenState extends ConsumerState<BacBlancHubScreen> {
  late final BacBlancService _service;

  bool _loading = true;
  int _passPriceFcfa = BacBlancService.defaultPassPriceFcfa;
  List<MockExamSession> _sessions = [];
  MockExamSession? _activeBacSession;
  MockExamSession? _bepcSession;
  List<MockExamSerie> _series = [];
  MockExamSerie? _selectedSerie;
  List<MockExamSubject> _subjects = [];
  final Set<String> _selectedOptionalIds = {};
  MockExamRegistration? _registration;
  List<MockExamSubmission> _submissions = [];
  MockExamTeacherRole? _teacherRole;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? BacBlancService();
    _loadAll();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final price = await _service.fetchPassBacBlancPriceFcfa();
    final sessions = await _service.fetchSessions();
    final series = await _service.fetchSeries();

    final bac = sessions.firstWhere(
      (s) => s.typeExamen == MockExamType.bac && s.isEnabled,
      orElse: () => sessions.first,
    );
    MockExamSession? bepc;
    for (final s in sessions) {
      if (s.typeExamen == MockExamType.bepc) {
        bepc = s;
        break;
      }
    }

    final reg = await _service.fetchStudentRegistration(bac.id);
    final initialSerie = reg != null
        ? series.firstWhere(
            (s) => s.id == reg.serieId,
            orElse: () => series.first,
          )
        : (series.isNotEmpty ? series.first : null);

    final subjects = initialSerie != null
        ? await _service.fetchSubjectsForSerie(
            initialSerie.id,
            serieCode: initialSerie.code,
          )
        : <MockExamSubject>[];

    final subs = reg != null
        ? await _service.fetchSubmissionsForRegistration(reg.id)
        : <MockExamSubmission>[];

    final role = await _service.fetchTeacherRole(bac.id);

    if (!mounted) return;
    setState(() {
      _passPriceFcfa = price;
      _sessions = sessions;
      _activeBacSession = bac;
      _bepcSession = bepc;
      _series = series;
      _selectedSerie = initialSerie;
      _subjects = subjects;
      _registration = reg;
      _submissions = subs;
      _teacherRole = role;
      if (reg != null) {
        _selectedOptionalIds
          ..clear()
          ..addAll(reg.matieresFacultativesIds);
      }
      _loading = false;
    });
  }

  Future<void> _onSelectSerie(MockExamSerie serie) async {
    setState(() => _selectedSerie = serie);
    final subjects = await _service.fetchSubjectsForSerie(
      serie.id,
      serieCode: serie.code,
    );
    if (!mounted) return;
    setState(() {
      _subjects = subjects;
      _selectedOptionalIds.clear();
    });
  }

  Future<void> _buyPassBacBlanc() async {
    final session = _activeBacSession;
    final serie = _selectedSerie;
    if (session == null || serie == null) return;

    final optionalIds = _selectedOptionalIds.toList();

    await MobileMoneyPaymentModal.show(
      context,
      tierTitle: 'Pass Bac Blanc (${serie.code})',
      tierKey: 'pass_bac_blanc_${session.id}',
      amountFcfa: session.prixFcfa > 0 ? session.prixFcfa : _passPriceFcfa,
      metadata: {
        'session_id': session.id,
        'serie_id': serie.id,
        'serie_code': serie.code,
        'matieres_facultatives_ids': optionalIds,
      },
      onPaymentSubmitted: (paymentId) async {
        try {
          final reg = await _service.registerPassRequest(
            session: session,
            serie: serie,
            matieresFacultativesIds: optionalIds,
            paiementId: paymentId,
          );
          if (!mounted) return;
          setState(() => _registration = reg);
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            SnackBar(
              content: Text(
                reg.isPaid
                    ? 'Mode Super Admin : Pass Bac Blanc débloqué (Table ${reg.numeroTableVirtuel}).'
                    : 'Inscription enregistrée en attente de validation du paiement Mobile Money.',
              ),
              backgroundColor: reg.isPaid ? Colors.green : AppColors.primary,
            ),
          );
        } catch (e) {
          debugPrint('registerPassRequest error: $e');
          if (!mounted) return;
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            const SnackBar(
              content: Text(
                'Paiement enregistré, mais impossible de finaliser votre pré-inscription pour le moment. Contactez le support avec votre référence SMS.',
              ),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 6),
            ),
          );
        }
      },
      onSuccess: () {},
    );
  }

  Future<void> _openExamRoom(MockExamSubject subject) async {
    final session = _activeBacSession;
    final reg = _registration;
    if (session == null || reg == null) return;

    final paper = await _service.fetchPaperForSubject(
      sessionId: session.id,
      subject: subject,
    );
    if (!paper.isValidated) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Le sujet officiel n\'est pas encore validé par le Secrétariat de composition.',
          ),
        ),
      );
      return;
    }

    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BacBlancExamRoomScreen(
          session: session,
          registration: reg,
          subject: subject,
          paper: paper,
          service: _service,
        ),
      ),
    );
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);
    final session = _activeBacSession;
    final isTeacherOrAdmin =
        student.hasFullAccess || (_teacherRole?.hasAnyAccess ?? false);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: const Text('Bac Blanc Simulé'),
        fallbackRoute: '/philo-pocket',
        actions: [
          if (isTeacherOrAdmin && session != null)
            IconButton(
              tooltip: 'Espace Enseignant Bac Blanc',
              icon: const Icon(Icons.admin_panel_settings_outlined),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BacBlancTeacherSpaceScreen(
                      session: session,
                      service: _service,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : session == null
              ? const Center(child: Text('Aucune session disponible.'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _buildSessionHeaderCard(session),
                    if (_bepcSession != null ||
                        _sessions.every((s) => s.typeExamen != MockExamType.bepc)) ...[
                      const SizedBox(height: 10),
                      _buildMaskedBepcCard(),
                    ],
                    const SizedBox(height: 16),
                    if (_registration != null && _registration!.isPendingPayment) ...[
                      _buildPendingRegistrationCard(session),
                      const SizedBox(height: 14),
                    ],
                    if (_registration == null || !_registration!.isPaid)
                      _buildPassRegistrationCard(session)
                    else ...[
                      _buildConvocationCard(student.userName, _registration!),
                      const SizedBox(height: 14),
                      _buildSubjectsPlanningCard(),
                      const SizedBox(height: 14),
                      ElevatedButton.icon(
                        onPressed: _selectedSerie == null
                            ? null
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => BacBlancTranscriptScreen(
                                      session: session,
                                      serie: _selectedSerie!,
                                      registration: _registration!,
                                      subjects: _subjects,
                                      submissions: _submissions,
                                      studentName: student.userName,
                                    ),
                                  ),
                                );
                              },
                        icon: const Icon(Icons.fact_check_outlined),
                        label: const Text('Consulter mon Relevé de notes & PV'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ],
                  ],
                ),
    );
  }

  Widget _buildSessionHeaderCard(MockExamSession session) {
    final price = session.prixFcfa > 0 ? session.prixFcfa : _passPriceFcfa;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.sapphireNight, AppColors.aristoteViolet],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.edit_document, color: Colors.amber),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  session.titre,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Pass Bac Blanc séparé · ${MobileMoneyPaymentConfig.formatFcfa(price)} / session',
            style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          const Text(
            'Sujets officiels intégraux · Durée adaptée au clavier · Surveillance anti-triche · Correction hybride Aleckse & Enseignants.',
            style: TextStyle(color: Colors.white70, fontSize: 12.5),
          ),
        ],
      ),
    );
  }

  Widget _buildMaskedBepcCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.lock_clock_outlined, color: Colors.black54, size: 18),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'BEPC Blanc National — Ouvrira bientôt',
              style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingRegistrationCard(MockExamSession session) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.hourglass_top_rounded, color: Colors.amber.shade800),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Pass Bac Blanc en attente de validation',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Votre demande d’inscription et votre preuve de dépôt sont enregistrées. Dès validation par l’équipe EduPocket, votre convocation officielle et le planning des épreuves se débloqueront ici.',
            style: TextStyle(fontSize: 12.5, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _loadAll,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Actualiser le statut'),
          ),
        ],
      ),
    );
  }

  Widget _buildPassRegistrationCard(MockExamSession session) {
    final optionalSubjects = _subjects.where((s) => s.estFacultative).toList();
    final price = session.prixFcfa > 0 ? session.prixFcfa : _passPriceFcfa;
    final registrationOpen = session.isRegistrationOpenAt(DateTime.now());

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Inscription au Pass Bac Blanc',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Le Bac Blanc est un forfait séparé (non inclus dans Platon ou Aristote). Clôture des inscriptions 48h avant le début de la session.',
              style: TextStyle(fontSize: 12.5, color: Colors.black54),
            ),
            const SizedBox(height: 14),
            const Text(
              'Choisis ta série :',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _series.map((s) {
                final selected = _selectedSerie?.id == s.id;
                return ChoiceChip(
                  label: Text('Série ${s.code}'),
                  selected: selected,
                  onSelected: (_) => _onSelectSerie(s),
                );
              }).toList(),
            ),
            if (optionalSubjects.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Matière(s) facultative(s) (seuls les points > 10 comptent) :',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const SizedBox(height: 6),
              ...optionalSubjects.map((opt) {
                return CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(opt.nomMatiere),
                  value: _selectedOptionalIds.contains(opt.id),
                  onChanged: (checked) {
                    setState(() {
                      if (checked == true) {
                        _selectedOptionalIds.add(opt.id);
                      } else {
                        _selectedOptionalIds.remove(opt.id);
                      }
                    });
                  },
                );
              }),
            ],
            const SizedBox(height: 14),
            ElevatedButton.icon(
              onPressed: registrationOpen ? _buyPassBacBlanc : null,
              icon: const Icon(Icons.payment_rounded),
              label: Text(
                registrationOpen
                    ? (_registration?.isPendingPayment == true
                        ? 'Renvoyer une preuve de dépôt (${MobileMoneyPaymentConfig.formatFcfa(price)})'
                        : 'Réserver le Pass Bac Blanc (${MobileMoneyPaymentConfig.formatFcfa(price)})')
                    : 'Inscriptions clôturées (48h avant la session)',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConvocationCard(String studentName, MockExamRegistration reg) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.badge_outlined, color: AppColors.primary),
                SizedBox(width: 8),
                Text(
                  'Convocation virtuelle officielle',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text('Candidat : $studentName'),
            Text('Série : ${_selectedSerie?.code ?? '-'}'),
            Text('Numéro de table : ${reg.numeroTableVirtuel}'),
            Text(
              'Code d\'anonymat : ${reg.codeAnonymat}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectsPlanningCard() {
    final subBySubject = {for (final s in _submissions) s.subjectId: s};
    final now = DateTime.now();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Planning des épreuves (3 à 4 jours)',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5),
        ),
        const SizedBox(height: 8),
        ..._subjects.map((subj) {
          if (subj.estFacultative &&
              !_registration!.matieresFacultativesIds.contains(subj.id)) {
            return const SizedBox.shrink();
          }
          final copy = subBySubject[subj.id];
          final isOpen = subj.isOpenAt(now);
          final isLocked = copy?.isLocked ?? false;

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              title: Text(
                '${subj.nomMatiere} · Coef ${subj.coefficient}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Durée clavier : ${subj.dureeMinutes} min (officielle ${subj.dureeOfficielleMinutes ~/ 60}h)'
                '${copy?.effectiveGrade != null ? ' · Note : ${copy!.effectiveGrade!.toStringAsFixed(1)}/20' : ''}',
              ),
              trailing: isLocked
                  ? Chip(label: Text(copy!.statut.label))
                  : ElevatedButton(
                      onPressed: isOpen ? () => _openExamRoom(subj) : null,
                      child: Text(isOpen ? 'Composer' : 'À venir'),
                    ),
            ),
          );
        }),
      ],
    );
  }
}
