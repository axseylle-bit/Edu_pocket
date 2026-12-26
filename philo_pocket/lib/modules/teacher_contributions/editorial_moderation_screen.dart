import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/student_provider.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../teacher_onboarding/teacher_partner_models.dart';
import '../teacher_onboarding/teacher_validation_admin_screen.dart';
import 'discipline_contribution_guide.dart';
import 'teacher_contribution_model.dart';
import 'teacher_contribution_service.dart';

/// Écran Super Admin unifié :
/// - Onglet 1 : Validation des dossiers Enseignants Contributeurs (Flux A / Flux B)
/// - Onglet 2 : Relecture et publication en un clic des modules de cours soumis
class EditorialModerationScreen extends ConsumerStatefulWidget {
  final TeacherContributionService? contributionService;
  final List<TeacherContribution>? initialContributions;
  final List<TeacherPartnerApplication>? initialApplications;

  const EditorialModerationScreen({
    super.key,
    this.contributionService,
    this.initialContributions,
    this.initialApplications,
  });

  @override
  ConsumerState<EditorialModerationScreen> createState() =>
      _EditorialModerationScreenState();
}

class _EditorialModerationScreenState
    extends ConsumerState<EditorialModerationScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final TeacherContributionService _contributionService;

  bool _isLoadingContributions = true;
  bool _isBusy = false;
  String? _error;
  List<TeacherContribution> _contributions = [];
  ContributionEditorialStatus? _statusFilter;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _contributionService =
        widget.contributionService ?? TeacherContributionService();
    _loadContributions();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadContributions() async {
    if (widget.initialContributions != null) {
      setState(() {
        _contributions = widget.initialContributions!;
        _isLoadingContributions = false;
      });
      return;
    }

    setState(() {
      _isLoadingContributions = true;
      _error = null;
    });
    try {
      final list = await _contributionService.fetchAllForModeration();
      if (!mounted) return;
      setState(() {
        _contributions = list;
        _isLoadingContributions = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger les modules soumis : $e';
        _isLoadingContributions = false;
      });
    }
  }

  Future<void> _moderate(TeacherContribution item, {required bool approve}) async {
    String? feedback;
    if (!approve) {
      final controller = TextEditingController();
      feedback = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Renvoyer avec remarque'),
          content: TextField(
            controller: controller,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Précisez la correction pédagogique attendue...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, controller.text.trim()),
              child: const Text('Renvoyer'),
            ),
          ],
        ),
      );
      controller.dispose();
      if (feedback == null) return;
    }

    setState(() => _isBusy = true);
    try {
      await _contributionService.moderateContribution(
        contributionId: item.id,
        approve: approve,
        reviewerComment: feedback,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            approve
                ? 'Module publié dans « Éclairages des enseignants » !'
                : 'Module renvoyé à l\'enseignant avec votre remarque.',
          ),
          backgroundColor: TeacherOnboardingPalette.midnightBlue,
        ),
      );
      await _loadContributions();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de la modération : $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);
    final canModerate = student.isAdmin || student.isDpfDirector;
    final bypassForTest =
        widget.initialContributions != null || widget.initialApplications != null;
    final showLegacyApplicationsTab = widget.initialApplications != null;

    return Scaffold(
      backgroundColor: TeacherOnboardingPalette.background,
      appBar: EduAppBar(
        backgroundColor: TeacherOnboardingPalette.midnightBlue,
        foregroundColor: Colors.white,
        fallbackRoute: '/contributeurs',
        title: Text(
          showLegacyApplicationsTab
              ? 'File éditoriale & Enseignants'
              : 'File de relecture éditoriale',
          style: TeacherOnboardingPalette.titleStyle(
            size: 16,
            color: Colors.white,
          ),
        ),
        bottom: showLegacyApplicationsTab
            ? TabBar(
                controller: _tabController,
                indicatorColor: TeacherOnboardingPalette.gold,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: const [
                  Tab(
                      icon: Icon(Icons.badge_outlined),
                      text: 'Dossiers Enseignants'),
                  Tab(
                      icon: Icon(Icons.auto_stories_outlined),
                      text: 'Modules à relire'),
                ],
              )
            : null,
      ),
      body: !canModerate && !bypassForTest
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Accès réservé aux DPF, DPF Adjoints et Super Admins.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : (showLegacyApplicationsTab
              ? TabBarView(
                  controller: _tabController,
                  children: [
                    TeacherValidationAdminScreen(
                      embedded: true,
                      initialApplications: widget.initialApplications,
                    ),
                    _buildContributionsQueueTab(),
                  ],
                )
              : _buildContributionsQueueTab()),
    );
  }

  Widget _buildContributionsQueueTab() {
    final filtered = _statusFilter == null
        ? _contributions
        : _contributions
            .where((c) => c.statutEditorial == _statusFilter)
            .toList();

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 920),
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text('Tous (${_contributions.length})'),
                      selected: _statusFilter == null,
                      selectedColor: TeacherOnboardingPalette.powderPink,
                      onSelected: (_) => setState(() => _statusFilter = null),
                    ),
                    const SizedBox(width: 8),
                    ...[
                      ContributionEditorialStatus.enRelectureIpn,
                      ContributionEditorialStatus.publie,
                      ContributionEditorialStatus.rejeteAvecCommentaires,
                    ].map((s) {
                      final count = _contributions
                          .where((c) => c.statutEditorial == s)
                          .length;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text('${s.label} ($count)'),
                          selected: _statusFilter == s,
                          selectedColor: TeacherOnboardingPalette.powderPink,
                          onSelected: (_) => setState(() => _statusFilter = s),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              Expanded(
                child: _isLoadingContributions
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: TeacherOnboardingPalette.midnightBlue,
                        ),
                      )
                    : _error != null
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Text(_error!, textAlign: TextAlign.center),
                            ),
                          )
                        : filtered.isEmpty
                            ? Center(
                                child: Text(
                                  'Aucun module soumis dans cette catégorie.',
                                  style: TeacherOnboardingPalette.bodyStyle(
                                    color: TeacherOnboardingPalette.mutedText,
                                  ),
                                ),
                              )
                            : ListView.separated(
                                padding: const EdgeInsets.all(16),
                                itemCount: filtered.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 12),
                                itemBuilder: (_, i) =>
                                    _buildModerationCard(filtered[i]),
                              ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModerationCard(TeacherContribution item) {
    final guide = DisciplineContributionGuide.forDiscipline(item.disciplineCode);
    final hasExpress =
        DisciplineContributionGuide.hasExpressProposal(item.contenuMarkdown);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: TeacherOnboardingPalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.titreCours,
                  style: TeacherOnboardingPalette.titleStyle(size: 15),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: item.statutEditorial.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item.statutEditorial.label,
                  style: TeacherOnboardingPalette.bodyStyle(
                    size: 11.5,
                    weight: FontWeight.w700,
                    color: item.statutEditorial.color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${guide.labelFor(item.moduleType)} • Cours : ${item.notionKey} (${item.classeNiveau}) • Palier : ${item.tierDisplayLabel}',
            style: TeacherOnboardingPalette.bodyStyle(
              size: 12,
              color: TeacherOnboardingPalette.mutedText,
            ),
          ),
          if (item.statutEditorial.isPublished || hasExpress) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                if (item.statutEditorial.isPublished)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F3D2E).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_awesome_rounded,
                            size: 14, color: Color(0xFF0F3D2E)),
                        SizedBox(width: 5),
                        Text(
                          'Prêt pour régénération IA des Quiz / TD',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F3D2E),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (hasExpress)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD97706).withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.assignment_turned_in_rounded,
                            size: 14, color: Color(0xFFB45309)),
                        SizedBox(width: 5),
                        Text(
                          'Proposition expresse (exercice / texte) incluse',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFB45309),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
          if (item.authorName.isNotEmpty)
            Text(
              'Auteur : ${item.authorName}${item.authorSchool.isNotEmpty ? ' — ${item.authorSchool}' : ''} • Votes Utile : ${item.helpfulVotesCount}',
              style: TeacherOnboardingPalette.bodyStyle(size: 12),
            ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: TeacherOnboardingPalette.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: TeacherOnboardingPalette.border),
            ),
            child: MarkdownBody(data: item.contenuMarkdown),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                onPressed: _isBusy || item.statutEditorial.isPublished
                    ? null
                    : () => _moderate(item, approve: true),
                icon: const Icon(Icons.publish_rounded, size: 16),
                label: const Text('Publier en un clic'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF15803D),
                  foregroundColor: Colors.white,
                ),
              ),
              OutlinedButton.icon(
                onPressed: _isBusy
                    ? null
                    : () => _moderate(item, approve: false),
                icon: const Icon(Icons.reply_rounded, size: 16),
                label: const Text('Renvoyer avec remarque'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red.shade700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
