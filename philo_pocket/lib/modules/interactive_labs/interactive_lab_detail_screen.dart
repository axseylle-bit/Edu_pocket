import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/academic_progression.dart';
import '../../core/providers/student_provider.dart';
import 'interactive_lab_model.dart';
import 'interactive_labs_service.dart';
import 'widgets/lab_simulation_view.dart';

/// Écran guidé en 6 étapes obligatoires pour chaque TP interactif Sciences :
/// 1. Objectif & Problématique
/// 2. Matériel / Paramètres initiaux
/// 3. Zone de manipulation interactive (+ mode léger hors-ligne)
/// 4. Tableau de mesures / Observations (vérification immédiate)
/// 5. Conclusion / Bilan guidé (+ XP quotidiens & Excels d'assiduité)
/// 6. Pont vers Aleckse pré-rempli avec la notion et les paramètres courants
class InteractiveLabDetailScreen extends ConsumerStatefulWidget {
  final String labId;
  final InteractiveLabsService service;
  final bool useNetwork;
  final bool initialLightweightMode;

  const InteractiveLabDetailScreen({
    super.key,
    required this.labId,
    this.service = const InteractiveLabsService(),
    this.useNetwork = true,
    this.initialLightweightMode = false,
  });

  @override
  ConsumerState<InteractiveLabDetailScreen> createState() =>
      _InteractiveLabDetailScreenState();
}

class _InteractiveLabDetailScreenState
    extends ConsumerState<InteractiveLabDetailScreen> {
  InteractiveLab? _lab;
  bool _notFound = false;
  late bool _lightweightMode;
  Map<String, double> _params = {};
  final List<LabMeasurementRecord> _records = [];
  String? _selectedOrganelle;
  int? _selectedOptionIndex;
  bool _conclusionValidated = false;
  bool _wrongAttempt = false;
  LabProgressSnapshot _progress =
      const LabProgressSnapshot(completedIds: {}, totalXp: 0);

  @override
  void initState() {
    super.initState();
    _lightweightMode = widget.initialLightweightMode;
    final local = widget.service.getByIdSync(widget.labId);
    if (local != null) {
      _lab = local;
      _initParamsFromLab(local);
    }
    _loadData();
  }

  void _initParamsFromLab(InteractiveLab lab) {
    _params = {
      for (final p in lab.parameters) p.key: p.initial,
    };
  }

  Future<void> _loadData() async {
    final results = await Future.wait([
      widget.service.fetchById(widget.labId, useNetwork: widget.useNetwork),
      widget.service.loadProgress(),
    ]);
    final loaded = results[0] as InteractiveLab?;
    final progress = results[1] as LabProgressSnapshot;
    if (!mounted) return;
    setState(() {
      _lab = loaded;
      _notFound = loaded == null;
      _progress = progress;
      if (loaded != null && _params.isEmpty) {
        _initParamsFromLab(loaded);
      }
      if (loaded != null && progress.isCompleted(loaded.id)) {
        _conclusionValidated = true;
      }
    });
  }

  void _recordCurrentMeasurement() {
    final lab = _lab;
    if (lab == null) return;
    final reading = evaluateLabReading(lab, _params);
    setState(() {
      _records.add(
        LabMeasurementRecord(
          summary: reading.summary,
          observedValue: reading.valueText,
          isVerified: reading.isValid,
        ),
      );
    });
  }

  Future<void> _validateConclusion() async {
    final lab = _lab;
    if (lab == null || _selectedOptionIndex == null) return;
    if (_selectedOptionIndex != lab.correctOptionIndex) {
      setState(() => _wrongAttempt = true);
      return;
    }

    setState(() {
      _wrongAttempt = false;
      _conclusionValidated = true;
    });

    final result = await widget.service.markLabCompleted(lab);
    if (result.newlyAwarded) {
      try {
        await ref
            .read(studentProvider.notifier)
            .recordDailyEffort(DailyEffortTask.quizOrTd);
      } catch (_) {}
    }

    if (!mounted) return;
    setState(() => _progress = result.snapshot);
    if (result.newlyAwarded) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.success,
          content: Text(
            '+${lab.xpReward} XP · TP validé et ajouté à ton assiduité !',
          ),
        ),
      );
    }
  }

  void _askAleckse(InteractiveLab lab) {
    final reading = evaluateLabReading(lab, _params);
    final prompt =
        'Dans le TP « ${lab.title} » (${lab.officialClassLabel}, notion IPN : ${lab.notionIpn}), '
        'j’ai testé les paramètres : ${reading.summary} et obtenu : ${reading.valueText}. '
        'Peux-tu m’expliquer clairement le phénomène et la formule à retenir ?';
    final uri = Uri(
      path: '/chat',
      queryParameters: {
        'notion': prompt,
        'subject': lab.subject.label,
      },
    ).toString();
    context.push(uri);
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);
    final theme = LabPavilionTheme.fromPavilion(student.pavilion);
    final lab = _lab;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F3),
      appBar: EduAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textDark,
        fallbackRoute: '/tp-sciences',
        title: Text(
          lab?.subject.label ?? 'TP Interactif',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          const EduBreadcrumbItem('TP Sciences', route: '/tp-sciences'),
          EduBreadcrumbItem(lab?.title ?? 'Atelier'),
        ],
        actions: [
          if (lab != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.badgeBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: theme.border),
                  ),
                  child: Text(
                    lab.officialClassLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: theme.badgeText,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: lab == null
            ? (_notFound
                ? _buildNotFound(context)
                : const Center(child: CircularProgressIndicator()))
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // En-tête officiel du TP (intitulé de classe affiché à l'intérieur)
                    _buildHeader(lab, theme),
                    const SizedBox(height: 14),

                    // Étape 1 : Objectif & Problématique
                    _StepCard(
                      stepNumber: 1,
                      title: 'Objectif & Problématique',
                      accent: lab.subject.color,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lab.problemStatement,
                            style: const TextStyle(
                              fontSize: 13.5,
                              height: 1.45,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Source IPN : ${lab.ipnSourceDoc}',
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Étape 2 : Matériel / Paramètres initiaux
                    _StepCard(
                      stepNumber: 2,
                      title: 'Matériel & paramètres initiaux',
                      accent: theme.accent,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: lab.materials
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 5),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(Icons.check_circle_outline_rounded,
                                        size: 16, color: lab.subject.color),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        item,
                                        style: const TextStyle(fontSize: 12.8),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Étape 3 : Zone de manipulation interactive
                    _StepCard(
                      stepNumber: 3,
                      title: 'Zone de manipulation interactive',
                      accent: lab.subject.color,
                      child: LabSimulationView(
                        lab: lab,
                        values: _params,
                        theme: theme,
                        lightweightMode: _lightweightMode,
                        selectedOrganelle: _selectedOrganelle,
                        onOrganelleTap: (id) =>
                            setState(() => _selectedOrganelle = id),
                        onParameterChanged: (key, val) =>
                            setState(() => _params[key] = val),
                        onToggleLightweight: () => setState(
                          () => _lightweightMode = !_lightweightMode,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Étape 4 : Tableau de mesures / Observations
                    _StepCard(
                      stepNumber: 4,
                      title: 'Tableau de mesures & observations',
                      accent: theme.accent,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            lab.measurementHint,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            key: const Key('record_lab_measurement_button'),
                            onPressed: _recordCurrentMeasurement,
                            icon: const Icon(Icons.add_chart_rounded, size: 18),
                            label: const Text('Relever cette mesure'),
                          ),
                          if (_records.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            ..._records.asMap().entries.map(
                                  (e) => Container(
                                    margin: const EdgeInsets.only(bottom: 6),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF0FDF4),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: AppColors.success
                                            .withValues(alpha: 0.35),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          '#${e.key + 1}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 11.5,
                                            color: AppColors.success,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            '${e.value.summary} → ${e.value.observedValue}',
                                            style: const TextStyle(
                                              fontSize: 11.8,
                                              color: Color(0xFF1F2937),
                                            ),
                                          ),
                                        ),
                                        const Icon(
                                          Icons.check_circle_rounded,
                                          size: 16,
                                          color: AppColors.success,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Étape 5 : Conclusion / Bilan guidé
                    _StepCard(
                      stepNumber: 5,
                      title: 'Conclusion & bilan guidé',
                      accent: lab.subject.color,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            lab.conclusionQuestion,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ...lab.conclusionOptions.asMap().entries.map((e) {
                            final selected = _selectedOptionIndex == e.key;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: InkWell(
                                key: Key('conclusion_option_${e.key}'),
                                borderRadius: BorderRadius.circular(12),
                                onTap: () => setState(() {
                                  _selectedOptionIndex = e.key;
                                  _wrongAttempt = false;
                                }),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? lab.subject.softBg
                                        : const Color(0xFFF8FAFC),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: selected
                                          ? lab.subject.color
                                          : AppColors.border,
                                      width: selected ? 1.6 : 1,
                                    ),
                                  ),
                                  child: Text(
                                    e.value,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF1F2937),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                          if (_wrongAttempt)
                            const Padding(
                              padding: EdgeInsets.only(bottom: 8),
                              child: Text(
                                'Pas tout à fait : observe à nouveau tes mesures puis réessaie.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ElevatedButton.icon(
                            key: const Key('validate_lab_conclusion_button'),
                            onPressed: _conclusionValidated
                                ? null
                                : _validateConclusion,
                            icon: Icon(
                              _conclusionValidated
                                  ? Icons.verified_rounded
                                  : Icons.fact_check_rounded,
                              size: 18,
                            ),
                            label: Text(
                              _conclusionValidated
                                  ? 'TP validé (+${lab.xpReward} XP · ${_progress.excelTierLabel})'
                                  : 'Valider ma conclusion (+${lab.xpReward} XP)',
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _conclusionValidated
                                  ? AppColors.success
                                  : lab.subject.color,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: AppColors.success,
                              disabledForegroundColor: Colors.white,
                            ),
                          ),
                          if (_conclusionValidated) ...[
                            const SizedBox(height: 10),
                            Container(
                              key: const Key('lab_validated_law_box'),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color:
                                      AppColors.success.withValues(alpha: 0.4),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'À retenir pour le cours',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.success,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    lab.expectedConclusion,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      height: 1.42,
                                      color: Color(0xFF1F2937),
                                    ),
                                  ),
                                  if (lab.formula.isNotEmpty) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      lab.formula,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: lab.subject.color,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Étape 6 : Pont vers Aleckse (quota du forfait respecté automatiquement)
                    _StepCard(
                      stepNumber: 6,
                      title: 'Approfondir avec Aleckse',
                      accent: AppColors.primary,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ElevatedButton.icon(
                            key: const Key('ask_aleckse_lab_button'),
                            onPressed: () => _askAleckse(lab),
                            icon: const Icon(Icons.auto_awesome_rounded,
                                size: 18),
                            label: const Text(
                              'Demander une explication à Aleckse',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Pré-rempli avec la notion et tes paramètres actuels · soumis au quota quotidien de ton forfait.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHeader(InteractiveLab lab, LabPavilionTheme theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.bgTop, theme.bgBottom],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${lab.subject.label} · ${lab.officialClassLabel}',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: lab.subject.color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            lab.title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            lab.notionIpn,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotFound(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off_rounded,
                size: 44, color: AppColors.textMuted),
            const SizedBox(height: 10),
            const Text(
              'TP introuvable',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('Retour aux TP'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final int stepNumber;
  final String title;
  final Color accent;
  final Widget child;

  const _StepCard({
    required this.stepNumber,
    required this.title,
    required this.accent,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$stepNumber',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}
