import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../modules/teacher_onboarding/widgets/teacher_access_gate.dart';

class DisciplineWorkspaceScreen extends ConsumerWidget {
  final String disciplineId;
  final String? poleId;
  final String? label;

  const DisciplineWorkspaceScreen({
    super.key,
    required this.disciplineId,
    this.poleId,
    this.label,
  });

  bool get isPole => const {
        'science',
        'litterature',
        'economie',
        'arts_sport',
      }.contains(disciplineId);

  bool get isTechnique =>
      (poleId ?? '').toLowerCase() == 'technique' ||
      _techFiliereIds.contains(disciplineId.toLowerCase());

  String get title {
    if (label != null && label!.trim().isNotEmpty) return label!;
    return _catalog[disciplineId]?.title ?? 'Espace ${_pretty(disciplineId)}';
  }

  String get subtitle => isPole
      ? 'Choisis une discipline pour ouvrir son espace dédié.'
      : isTechnique
          ? 'Espace spécialisé de la voie Technique & Professionnelle.'
          : 'Un espace dédié pour apprendre, progresser et réviser.';

  Color get accent => isTechnique
      ? AppColors.techBlueprintDark
      : (_catalog[disciplineId]?.color ?? AppColors.primary);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final student = ref.watch(studentProvider);
    final children = _catalog[disciplineId]?.children ?? const <String>[];
    final discipline = _catalog[disciplineId] ??
        _DisciplineDefinition(
          id: disciplineId,
          title: title,
          icon: isTechnique
              ? Icons.precision_manufacturing_rounded
              : Icons.school_rounded,
          color: accent,
          pole: poleId ?? (isTechnique ? 'technique' : 'general'),
        );

    final hasCourses = _hasCourse(discipline.id);
    final hasProgramme = _hasProgrammeOnly(discipline.id);
    final hasProgression = _hasProgression(discipline.id, isTechnique);
    final hasResources = isTechnique || discipline.id == 'philo';

    if (student.isStudentPhiloOnlyMode &&
        !isTechnique &&
        !const {
          'philo',
          'science',
          'maths',
          'pc',
          'svt',
          'litterature',
          'francais',
        }.contains(discipline.id)) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8F7F3),
        appBar: EduAppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: AppColors.textDark,
          fallbackRoute: '/hub?view=disciplines',
          title: Text(title),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withValues(alpha: 0.16),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.hourglass_top_rounded,
                        color: AppColors.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '$title — Bientôt',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Cet espace est en cours de préparation par nos Enseignants Contributeurs. En attendant, le Pôle Sciences (Maths, Physique-Chimie, SVT), le Pôle Littérature & Langues (Français), PhiloPocket et les matières générales de la voie Technique & Pro sont déjà ouverts.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: AppColors.textMuted,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => context.go(
                          '/discipline-space?discipline=science&pole=science&label=P%C3%B4le%20Sciences',
                        ),
                        icon: const Icon(Icons.science_rounded, size: 18),
                        label: const Text('Explorer le Pôle Sciences'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.poleSciences,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => context.go('/hub?view=disciplines'),
                      child: const Text('Retour à mes disciplines'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F3),
      appBar: EduAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textDark,
        fallbackRoute: '/hub?view=disciplines',
        title: Text(title),
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          if (poleId != null && poleId!.trim().isNotEmpty && !isPole && !isTechnique)
            EduBreadcrumbItem(
              _catalog[poleId!]?.title ?? _pretty(poleId!),
              route: '/discipline-space?discipline=$poleId',
            ),
          EduBreadcrumbItem(title),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          if (student.isUnvalidatedTeacher)
            TeacherGuestStatusBanner(studentState: student),
          _buildHeader(discipline),
          const SizedBox(height: 20),
          if (const {'science', 'maths', 'pc', 'svt'}.contains(discipline.id)) ...[
            if (student.isAdmin) ...[
              _buildScienceAdminPreviewBar(context, ref, student),
              const SizedBox(height: 12),
            ],
            _buildScientistsChatCard(context, discipline.id),
            const SizedBox(height: 12),
            _buildInteractiveLabsCard(context, discipline.id),
            const SizedBox(height: 18),
          ],
          if (const {'economie', 'histoire_geo'}.contains(discipline.id)) ...[
            _buildScientistsChatCard(context, 'histoire_geo'),
            const SizedBox(height: 12),
            _buildHistoryVoyagesCard(context),
            const SizedBox(height: 18),
          ],
          if (children.isNotEmpty) ...[
            const _SectionLabel('DISCIPLINES DE CET ESPACE'),
            const SizedBox(height: 10),
            ...children.map((id) => _buildDisciplineTile(context, id)),
            const SizedBox(height: 18),
          ],
          if (isTechnique && !isPole) ...[
            _buildTechnicalCommonCoreSection(context, discipline, student),
            const SizedBox(height: 18),
          ],
          if (!isPole) ...[
            const _SectionLabel('ESPACES DE TRAVAIL'),
            const SizedBox(height: 10),
            Builder(
              builder: (context) {
                final isTeacherLocked =
                    student.isTeacherLockedFromDiscipline(discipline.id);
                final isDiffDisc =
                    isTeacherLocked && !student.isUnvalidatedTeacher;
                final isPhiloProgression = discipline.id == 'philo';
                final ipnUri = Uri(
                  path: '/ipn',
                  queryParameters: {
                    'discipline': discipline.id,
                    'pole': (isTechnique || discipline.pole == 'technique')
                        ? 'technique'
                        : discipline.pole,
                    'order': (isTechnique || discipline.pole == 'technique')
                        ? 'technique'
                        : 'general',
                  },
                ).toString();
                return Column(
                  children: [
                    _buildSpaceTile(
                      context,
                      icon: isTeacherLocked
                          ? Icons.lock_outline_rounded
                          : Icons.menu_book_rounded,
                      title: 'Espace cours',
                      description: isTeacherLocked
                          ? kTeacherPartnerLockedMessage
                          : (hasCourses
                              ? 'Cours, fiches et notions de ${discipline.title}.'
                              : hasProgramme
                                  ? 'Programme officiel de ${discipline.title} (cours détaillés en préparation).'
                                  : 'Les cours de ${discipline.title} sont en cours de rédaction.'),
                      status: isTeacherLocked
                          ? 'Verrouillé'
                          : (hasCourses
                              ? 'Disponible'
                              : (hasProgramme ? 'Programme' : 'En préparation')),
                      onTap: isTeacherLocked
                          ? () => showTeacherLockedDialog(
                                context,
                                featureTitle: 'Cours complets — ${discipline.title}',
                                isPending: student.isTeacherPending,
                                isDifferentDiscipline: isDiffDisc,
                                teacherDiscipline: student.teacherDiscipline,
                              )
                          : ((hasCourses || hasProgramme)
                              ? () => _openCourses(context, discipline, student)
                              : null),
                    ),
                    _buildSpaceTile(
                      context,
                      icon: (isTeacherLocked && !isPhiloProgression)
                          ? Icons.lock_outline_rounded
                          : Icons.route_rounded,
                      title: 'Espace progression',
                      description: (isTeacherLocked && !isPhiloProgression)
                          ? kTeacherPartnerLockedMessage
                          : 'Progression officielle et parcours annuel de ${discipline.title}.',
                      status: (isTeacherLocked && !isPhiloProgression)
                          ? 'Verrouillé'
                          : (hasProgression ? 'Disponible' : 'En préparation'),
                      onTap: (isTeacherLocked && !isPhiloProgression)
                          ? () => showTeacherLockedDialog(
                                context,
                                featureTitle:
                                    'Progressions détaillées — ${discipline.title}',
                                isPending: student.isTeacherPending,
                                isDifferentDiscipline: isDiffDisc,
                                teacherDiscipline: student.teacherDiscipline,
                              )
                          : (hasProgression
                              ? () => context.push(ipnUri)
                              : null),
                    ),
                    _buildSpaceTile(
                      context,
                      icon: isTeacherLocked
                          ? Icons.lock_outline_rounded
                          : Icons.edit_note_rounded,
                      title: 'Espace exercices',
                      description: isTeacherLocked
                          ? kTeacherPartnerLockedMessage
                          : 'TD guidés, annales et entraînement progressif.',
                      status: isTeacherLocked
                          ? 'Verrouillé'
                          : (discipline.id == 'philo'
                              ? 'Disponible'
                              : 'En préparation'),
                      onTap: isTeacherLocked
                          ? () => showTeacherLockedDialog(
                                context,
                                featureTitle: 'Exercices & Quiz élèves',
                                isPending: student.isTeacherPending,
                                isDifferentDiscipline: isDiffDisc,
                                teacherDiscipline: student.teacherDiscipline,
                              )
                          : (discipline.id == 'philo'
                              ? () => context.push('/td')
                              : null),
                    ),
                    _buildSpaceTile(
                      context,
                      icon: isTeacherLocked
                          ? Icons.lock_outline_rounded
                          : Icons.folder_copy_outlined,
                      title: 'Espace ressources',
                      description: isTeacherLocked
                          ? kTeacherPartnerLockedMessage
                          : (isTechnique
                              ? 'Dictionnaires techniques normalisés (CEI, SYSCOHADA, ISO-OSI) et guides.'
                              : 'Documents, supports pédagogiques et ressources de référence.'),
                      status: isTeacherLocked
                          ? 'Verrouillé'
                          : (hasResources ? 'Disponible' : 'En préparation'),
                      onTap: isTeacherLocked
                          ? () => showTeacherLockedDialog(
                                context,
                                featureTitle: 'Ressources pédagogiques',
                                isPending: student.isTeacherPending,
                                isDifferentDiscipline: isDiffDisc,
                                teacherDiscipline: student.teacherDiscipline,
                              )
                          : (hasResources
                              ? () => context.push(
                                    isTechnique
                                        ? '/library?cycle=technique'
                                        : '/library',
                                  )
                              : null),
                    ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader(_DisciplineDefinition discipline) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [discipline.color, discipline.color.withValues(alpha: 0.72)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: discipline.color.withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(discipline.icon, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white70, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScienceAdminPreviewBar(
    BuildContext context,
    WidgetRef ref,
    StudentState student,
  ) {
    final notifier = ref.read(studentProvider.notifier);
    final preview = student.adminPreviewTier;
    final options = <(String, SubscriptionTier?)>[
      ('Admin', null),
      ('Gratuit', SubscriptionTier.gratuit),
      ('Essentiel', SubscriptionTier.essentiel),
      ('Confort', SubscriptionTier.confort),
    ];

    return Container(
      key: const Key('science_admin_preview_bar'),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.poleSciences.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.visibility_outlined,
                  size: 16, color: AppColors.poleSciences),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  preview == null
                      ? 'Aperçu formules · Mode Admin (tout débloqué)'
                      : 'Aperçu actif : ${preview.name}',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.poleSciences,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.push('/subscription?discipline=science'),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                ),
                child: const Text(
                  'Formules',
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: options.map((opt) {
              final selected = preview == opt.$2;
              return ChoiceChip(
                key: Key('science_preview_chip_${opt.$1.toLowerCase()}'),
                label: Text(
                  opt.$1,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : AppColors.textDark,
                  ),
                ),
                selected: selected,
                selectedColor: AppColors.poleSciences,
                backgroundColor: const Color(0xFFF1F5F9),
                visualDensity: VisualDensity.compact,
                onSelected: (_) => notifier.setAdminPreviewTier(opt.$2),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildScientistsChatCard(
    BuildContext context,
    String disciplineId,
  ) {
    final isHistory = disciplineId == 'histoire_geo';
    final routeParam = switch (disciplineId) {
      'maths' => '?discipline=maths&lock=1',
      'pc' => '?discipline=physique_chimie&lock=1',
      'svt' => '?discipline=svt&lock=1',
      'histoire_geo' => '?discipline=histoire&lock=1',
      _ => '',
    };
    final gradientColors = isHistory
        ? const [Color(0xFF9A3412), Color(0xFFB45309)]
        : const [Color(0xFF1E56A0), Color(0xFF0F766E)];
    final cardTitle = isHistory
        ? 'Chat des Historiens & Pionniers'
        : 'Chat des Scientifiques';
    final cardSubtitle = isHistory
        ? 'Dialogue APC, sources historiques & persévérance · Hérodote, Ibn Khaldoun, Cheikh Anta Diop…'
        : 'Dialogue APC, progression IPN & persévérance · remplace les fiches statiques';

    return InkWell(
      key: Key(isHistory
          ? 'open_historians_chat_card'
          : 'open_scientific_inventions_card'),
      borderRadius: BorderRadius.circular(20),
      onTap: () => context.push('/chat-scientifiques$routeParam'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradientColors.first.withValues(alpha: 0.22),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                isHistory ? Icons.history_edu_rounded : Icons.forum_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cardTitle,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    cardSubtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11.8,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildInteractiveLabsCard(
    BuildContext context,
    String disciplineId,
  ) {
    final subjectParam = switch (disciplineId) {
      'maths' => '?subject=maths',
      'pc' => '?subject=physique_chimie',
      'svt' => '?subject=svt',
      _ => '',
    };
    return InkWell(
      key: const Key('open_interactive_labs_card'),
      borderRadius: BorderRadius.circular(20),
      onTap: () => context.push('/tp-sciences$subjectParam'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F766E), Color(0xFF15803D)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0F766E).withValues(alpha: 0.22),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.science_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TP Interactifs Sciences',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Manipuler, mesurer & conclure · PC, Maths & SVT (IPN)',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11.8,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryVoyagesCard(BuildContext context) {
    return InkWell(
      key: const Key('open_history_voyages_card'),
      borderRadius: BorderRadius.circular(20),
      onTap: () => context.push('/voyages-histoire'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF8A5A2B), Color(0xFF1F7A54)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF8A5A2B).withValues(alpha: 0.22),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.museum_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Voyages dans l’Histoire',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    '9 dioramas 3D · Périodes, civilisations & XP (Histoire seule)',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11.8,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildDisciplineTile(BuildContext context, String id) {
    final item = _catalog[id]!;
    final hasDirectCourses = _hasCourse(item.id);
    return _buildSpaceTile(
      context,
      icon: item.icon,
      title: item.title,
      description: hasDirectCourses
          ? 'Ouvrir directement les cours de ${item.title}.'
          : 'Ouvrir l’espace dédié de ${item.title}.',
      status: hasDirectCourses ? 'Cours' : 'Ouvrir',
      onTap: () => context.push(
        hasDirectCourses
            ? '/cours?discipline=${item.id}&pole=${item.pole}'
            : '/discipline-space?discipline=${item.id}&pole=${item.pole}',
      ),
    );
  }

  Widget _buildSpaceTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required String status,
    VoidCallback? onTap,
  }) {
    final enabled = onTap != null;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: AppColors.border.withValues(alpha: 0.8)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: accent.withValues(alpha: enabled ? 0.12 : 0.07),
          foregroundColor: enabled ? accent : AppColors.textMuted,
          child: Icon(icon),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: enabled ? AppColors.textDark : AppColors.textMuted,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(description),
        ),
        trailing: Chip(
          label: Text(status, style: const TextStyle(fontSize: 10)),
          visualDensity: VisualDensity.compact,
          backgroundColor: enabled
              ? accent.withValues(alpha: 0.1)
              : AppColors.border.withValues(alpha: 0.45),
          side: BorderSide.none,
        ),
      ),
    );
  }

  void _openCourses(
    BuildContext context,
    _DisciplineDefinition discipline,
    StudentState student,
  ) {
    if (discipline.id == 'philo') {
      context.push('/philo-pocket');
      return;
    }
    final targetNiveau =
        (!student.isTechnicalStream && student.niveau.trim().isNotEmpty)
            ? student.niveau.trim()
            : '3ème';
    context.push(
      Uri(
        path: '/cours',
        queryParameters: {
          'discipline': discipline.id,
          'pole': discipline.pole,
          'niveau': targetNiveau,
        },
      ).toString(),
    );
  }

  bool _hasProgression(String id, bool isTech) {
    if (isTech) return true;
    return const {
      'philo',
      'maths',
      'pc',
      'svt',
      'francais',
      'ses',
    }.contains(id);
  }

  /// Disciplines disposant de vrais cours rédigés consultables.
  bool _hasCourse(String id) => const {
        'philo',
        'maths',
        'pc',
        'svt',
        'francais',
      }.contains(id);

  /// Disciplines ayant déjà un programme officiel chapitré (mais pas encore
  /// les leçons Markdown rédigées : chaque chapitre ouvre "En préparation").
  bool _hasProgrammeOnly(String id) => const {
        'anglais',
        'espagnol',
        'allemand',
        'chinois',
        'arabe',
        'fang',
        'punu',
        'myene',
        'histoire_geo',
        'ses',
        'eco_familiale',
      }.contains(id);

  Widget _buildTechnicalCommonCoreSection(
    BuildContext context,
    _DisciplineDefinition discipline,
    StudentState student,
  ) {
    final id = discipline.id.toLowerCase();
    final isCet = id.startsWith('cet') || id.contains('cap');
    final isStmg = id.contains('stmg') ||
        id.startsWith('g1') ||
        id.startsWith('g2') ||
        id.startsWith('g3') ||
        id.contains('transit');
    final isBioLab = id.contains('stl') || id.contains('agri') || id.contains('bio');

    final philoSerie = isStmg
        ? 'STMG'
        : (id.contains('pro') || id.contains('tga') || id.contains('tcg') || isCet)
            ? 'PRO'
            : 'SI';
    final mathsNiveau = isCet
        ? '3ème'
        : (isStmg ? 'Tle A1' : 'Tle C');
    final pcNiveau = isCet ? '3ème' : 'Tle C';
    final svtNiveau = isCet ? '3ème' : 'Tle D';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _SectionLabel('COURS GÉNÉRAUX AU PROGRAMME (CONFORMES IPN)'),
        const SizedBox(height: 10),
        if (!isCet)
          _buildSpaceTile(
            context,
            icon: Icons.auto_stories_rounded,
            title: 'Philosophie (Série $philoSerie)',
            description:
                'Programme et progression officielle IPN de Philosophie adaptés à la filière.',
            status: 'Disponible',
            onTap: () => context.push(
              Uri(
                path: '/cours',
                queryParameters: {
                  'discipline': 'philo',
                  'pole': 'philo',
                  'niveau': 'Tle',
                  'serie': philoSerie,
                },
              ).toString(),
            ),
          ),
        _buildSpaceTile(
          context,
          icon: Icons.calculate_rounded,
          title: 'Mathématiques ($mathsNiveau)',
          description:
              'Cours et séquences de Mathématiques alignés sur la progression IPN.',
          status: 'Disponible',
          onTap: () => context.push(
            Uri(
              path: '/cours',
              queryParameters: {
                'discipline': 'maths',
                'pole': 'science',
                'niveau': mathsNiveau,
              },
            ).toString(),
          ),
        ),
        if (!isStmg)
          _buildSpaceTile(
            context,
            icon: Icons.science_rounded,
            title: 'Physique-Chimie ($pcNiveau)',
            description:
                'Cours et fiches de Physique-Chimie conformes à la progression IPN.',
            status: 'Disponible',
            onTap: () => context.push(
              Uri(
                path: '/cours',
                queryParameters: {
                  'discipline': 'pc',
                  'pole': 'science',
                  'niveau': pcNiveau,
                },
              ).toString(),
            ),
          ),
        if (isBioLab || isCet)
          _buildSpaceTile(
            context,
            icon: Icons.biotech_rounded,
            title: 'S.V.T. / Biologie ($svtNiveau)',
            description:
                'Cours de Sciences de la Vie et de la Terre alignés sur la progression IPN.',
            status: 'Disponible',
            onTap: () => context.push(
              Uri(
                path: '/cours',
                queryParameters: {
                  'discipline': 'svt',
                  'pole': 'science',
                  'niveau': svtNiveau,
                },
              ).toString(),
            ),
          ),
      ],
    );
  }

  String _pretty(String value) => value
      .replaceAll('_', ' ')
      .split(' ')
      .map((word) => word.isEmpty ? word : '${word[0].toUpperCase()}${word.substring(1)}')
      .join(' ');
}

const _techFiliereIds = <String>{
  'f1',
  'f2',
  'f3',
  'f4',
  'g1',
  'g2',
  'g3',
  'si',
  'bac_si',
  'sti',
  'sti_f1',
  'sti_f1c',
  'sti_f1d',
  'sti_f2',
  'sti_f3',
  'sti_f4',
  'sti_aec',
  'sti_ere',
  'sti_mi',
  'stt',
  'stt_aca',
  'stt_cg',
  'stt_acc',
  'stmg',
  'stmg_merca',
  'stmg_rhc',
  'stmg_gsi',
  'stmg_cfe',
  'stl',
  'stl_biotech',
  'stl_spcl',
  'stl_bgb',
  'stl_clpi',
  'ti',
  'tga',
  'tcg',
  'mva',
  'mvi',
  'isec',
  'meh',
  'mei',
  'cqa',
  'c-bat',
  'p-bat',
  'pl-bat',
  'mis',
  'ct-btp',
  'cb-tp',
  'sb',
  'mt',
  'malu',
  'croc',
  'maec',
  'mef',
  'pv',
  'pa',
  'biomedical',
  'info_indus',
  'bois',
  'maintenance',
  'transit',
  'bt',
  'bt_fc',
  'bt_mmd',
  'bpb',
  'bpb_banque',
  'denc',
  'denc_cab_cgi',
  'bep',
  'bep_industriel',
  'bep_tertiaire',
  'cap',
  'cap_industriel',
  'cap_tertiaire',
  'cet',
  'technique',
};

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
          color: AppColors.textMuted,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.8,
        ),
      );
}

class _DisciplineDefinition {
  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final String pole;
  final List<String> children;

  const _DisciplineDefinition({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.pole,
    this.children = const [],
  });
}

const _catalog = <String, _DisciplineDefinition>{
  'science': _DisciplineDefinition(
    id: 'science',
    title: 'Pôle Sciences',
    icon: Icons.science_rounded,
    color: AppColors.poleSciences,
    pole: 'science',
    children: ['maths', 'pc', 'svt'],
  ),
  'litterature': _DisciplineDefinition(
    id: 'litterature',
    title: 'Pôle Littérature et Langues',
    icon: Icons.menu_book_rounded,
    color: AppColors.poleLitterature,
    pole: 'litterature',
    children: ['francais', 'anglais', 'espagnol', 'allemand', 'chinois', 'arabe', 'fang', 'punu', 'myene'],
  ),
  'economie': _DisciplineDefinition(
    id: 'economie',
    title: 'Pôle Économique',
    icon: Icons.trending_up_rounded,
    color: AppColors.poleEconomie,
    pole: 'economie',
    children: ['histoire_geo', 'ses', 'eco_familiale'],
  ),
  'arts_sport': _DisciplineDefinition(
    id: 'arts_sport',
    title: 'Pôle Arts, Culture et EPS',
    icon: Icons.palette_rounded,
    color: AppColors.poleArtsSport,
    pole: 'arts_sport',
    children: ['eps', 'arts_plastiques', 'musique', 'theatre'],
  ),
  'philo': _DisciplineDefinition(
    id: 'philo',
    title: 'Philosophie',
    icon: Icons.psychology_rounded,
    color: AppColors.flagshipMid,
    pole: 'philo',
  ),
  'maths': _DisciplineDefinition(id: 'maths', title: 'Mathématiques', icon: Icons.calculate_rounded, color: AppColors.poleSciences, pole: 'science'),
  'pc': _DisciplineDefinition(id: 'pc', title: 'Physique-Chimie', icon: Icons.bolt_rounded, color: AppColors.poleSciences, pole: 'science'),
  'svt': _DisciplineDefinition(id: 'svt', title: 'SVT', icon: Icons.biotech_rounded, color: AppColors.poleSciences, pole: 'science'),
  'francais': _DisciplineDefinition(id: 'francais', title: 'Français', icon: Icons.translate_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'anglais': _DisciplineDefinition(id: 'anglais', title: 'Anglais', icon: Icons.language_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'espagnol': _DisciplineDefinition(id: 'espagnol', title: 'Espagnol', icon: Icons.language_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'allemand': _DisciplineDefinition(id: 'allemand', title: 'Allemand', icon: Icons.language_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'chinois': _DisciplineDefinition(id: 'chinois', title: 'Chinois', icon: Icons.language_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'arabe': _DisciplineDefinition(id: 'arabe', title: 'Arabe', icon: Icons.language_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'fang': _DisciplineDefinition(id: 'fang', title: 'Fang', icon: Icons.record_voice_over_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'punu': _DisciplineDefinition(id: 'punu', title: 'Punu', icon: Icons.record_voice_over_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'myene': _DisciplineDefinition(id: 'myene', title: 'Myènè', icon: Icons.record_voice_over_rounded, color: AppColors.poleLitterature, pole: 'litterature'),
  'histoire_geo': _DisciplineDefinition(id: 'histoire_geo', title: 'Histoire-Géographie', icon: Icons.public_rounded, color: AppColors.poleEconomie, pole: 'economie'),
  'ses': _DisciplineDefinition(id: 'ses', title: 'Économie / SES', icon: Icons.insights_rounded, color: AppColors.poleEconomie, pole: 'economie'),
  'eco_familiale': _DisciplineDefinition(id: 'eco_familiale', title: 'Économie familiale', icon: Icons.home_rounded, color: AppColors.poleEconomie, pole: 'economie'),
  'eps': _DisciplineDefinition(id: 'eps', title: 'EPS', icon: Icons.directions_run_rounded, color: AppColors.poleArtsSport, pole: 'arts_sport'),
  'arts_plastiques': _DisciplineDefinition(id: 'arts_plastiques', title: 'Arts plastiques', icon: Icons.brush_rounded, color: AppColors.poleArtsSport, pole: 'arts_sport'),
  'musique': _DisciplineDefinition(id: 'musique', title: 'Musique', icon: Icons.music_note_rounded, color: AppColors.poleArtsSport, pole: 'arts_sport'),
  'theatre': _DisciplineDefinition(id: 'theatre', title: 'Théâtre', icon: Icons.theater_comedy_rounded, color: AppColors.poleArtsSport, pole: 'arts_sport'),
};
