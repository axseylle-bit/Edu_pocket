import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../../core/constants/app_colors.dart';
import '../course_supervision_models.dart';
import '../course_supervision_service.dart';
import 'course_supervision_diff_card.dart';

class _SupervisionChatTurn {
  final bool isUser;
  final String text;
  final CourseEditProposal? proposal;
  bool resolved = false;

  _SupervisionChatTurn({
    required this.isUser,
    required this.text,
    this.proposal,
  });
}

/// Panneau collaboratif **« Mode Supervision Aleckse »** ouvert depuis une page
/// de cours, leçon ou exercice pour les rôles `IP`, `DPF_PRINCIPAL`, `DPFA` et `ADMIN`.
class CourseSupervisionPanel extends StatefulWidget {
  final SupervisionRole role;
  final String userName;
  final String courseKey;
  final String notionTitle;
  final String discipline;
  final String niveau;
  final String assetPath;
  final String initialContent;
  final VoidCallback onCourseUpdated;

  const CourseSupervisionPanel({
    super.key,
    required this.role,
    required this.userName,
    required this.courseKey,
    required this.notionTitle,
    required this.discipline,
    required this.niveau,
    required this.assetPath,
    required this.initialContent,
    required this.onCourseUpdated,
  });

  static Future<void> open(
    BuildContext context, {
    required SupervisionRole role,
    required String userName,
    required String courseKey,
    required String notionTitle,
    required String discipline,
    required String niveau,
    required String assetPath,
    required String initialContent,
    required VoidCallback onCourseUpdated,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.92,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: CourseSupervisionPanel(
              role: role,
              userName: userName,
              courseKey: courseKey,
              notionTitle: notionTitle,
              discipline: discipline,
              niveau: niveau,
              assetPath: assetPath,
              initialContent: initialContent,
              onCourseUpdated: onCourseUpdated,
            ),
          ),
        ),
      ),
    );
  }

  @override
  State<CourseSupervisionPanel> createState() => _CourseSupervisionPanelState();
}

class _CourseSupervisionPanelState extends State<CourseSupervisionPanel>
    with SingleTickerProviderStateMixin {
  static const Color _navy = Color(0xFF001B2A);
  static const Color _emerald = Color(0xFF0F3D2E);
  static const Color _gold = Color(0xFFD4AF37);

  final CourseSupervisionService _service = CourseSupervisionService();
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _chatScrollController = ScrollController();
  late final TabController _tabController;

  final List<_SupervisionChatTurn> _turns = [];
  late String _workingContent;
  String? _bundledBaseContent;

  int? _currentVersion;
  CourseSupervisionStatus _currentStatus = CourseSupervisionStatus.valide;
  List<CourseVersionRecord> _versions = const [];
  List<CourseSupervisionReport> _reports = const [];

  bool _loadingMeta = true;
  bool _sendingPrompt = false;
  bool _applyingEdit = false;
  String? _errorBanner;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _workingContent = widget.initialContent;
    _turns.add(
      _SupervisionChatTurn(
        isUser: false,
        text:
            'Bonjour ${widget.userName} (${widget.role.shortLabel}). Le cours « ${widget.notionTitle} » est chargé intégralement.\n\nIndiquez-moi la correction souhaitée (notations mathématiques, propriété, formulation ou consigne d\'exercice) : je vous présenterai un aperçu Avant / Après avant toute mise à jour en base.',
      ),
    );
    _loadMetadataAndVersions();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _inputController.dispose();
    _chatScrollController.dispose();
    super.dispose();
  }

  Future<void> _loadMetadataAndVersions() async {
    setState(() {
      _loadingMeta = true;
      _errorBanner = null;
    });
    try {
      if (widget.assetPath.startsWith('assets/')) {
        try {
          _bundledBaseContent = await rootBundle.loadString(widget.assetPath);
        } catch (_) {
          _bundledBaseContent = widget.initialContent;
        }
      } else {
        _bundledBaseContent = widget.initialContent;
      }

      final record = await _service.fetchCourseRecord(widget.courseKey);
      List<CourseVersionRecord> versions = const [];
      if (record != null) {
        versions = await _service.fetchCourseVersions(widget.courseKey);
      }
      List<CourseSupervisionReport> reports = const [];
      try {
        reports = await _service.fetchCourseReports(widget.courseKey);
      } catch (_) {
        reports = const [];
      }
      if (!mounted) return;
      setState(() {
        if (record != null) {
          _workingContent = record.content;
          _currentVersion = record.version;
          _currentStatus = record.status;
        } else {
          _currentVersion = null;
          _currentStatus = CourseSupervisionStatus.valide;
        }
        _versions = versions;
        _reports = reports;
        _loadingMeta = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadingMeta = false;
        _errorBanner = 'Impossible de charger l\'historique des versions : $e';
      });
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_chatScrollController.hasClients) return;
      _chatScrollController.animateTo(
        _chatScrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _sendInstruction([String? preset]) async {
    final instruction = (preset ?? _inputController.text).trim();
    if (instruction.isEmpty || _sendingPrompt || _applyingEdit) return;

    if (preset == null) {
      _inputController.clear();
    }

    // Construire l'historique conversationnel léger (hors blocs bruts)
    final history = _turns
        .skip(1)
        .map((t) => {
              'role': t.isUser ? 'user' : 'model',
              'text': t.text,
            })
        .toList();

    setState(() {
      _errorBanner = null;
      _turns.add(_SupervisionChatTurn(isUser: true, text: instruction));
      _sendingPrompt = true;
    });
    _scrollToBottom();

    try {
      if (CourseSupervisionReport.isDirectReportRequest(instruction)) {
        final report = await _service.generateAndSaveDiagnosticReport(
          requestText: instruction,
          userName: widget.userName,
          userRole: widget.role,
          courseKey: widget.courseKey,
          courseTitle: widget.notionTitle,
          discipline: widget.discipline,
          niveau: widget.niveau,
          currentCourseContent: _workingContent,
          currentStatus: _currentStatus,
          currentVersion: _currentVersion,
        );
        final updatedReports =
            await _service.fetchCourseReports(widget.courseKey);
        if (!mounted) return;
        setState(() {
          _sendingPrompt = false;
          _reports = updatedReports.isNotEmpty
              ? updatedReports
              : [report, ..._reports];
          _turns.add(
            _SupervisionChatTurn(
              isUser: false,
              text: report.formatCompactSummary(),
            ),
          );
        });
        _scrollToBottom();
        return;
      }

      final proposal = await _service.sendSupervisionInstruction(
        instruction: instruction,
        history: history,
        userName: widget.userName,
        userRole: widget.role,
        courseKey: widget.courseKey,
        courseTitle: widget.notionTitle,
        discipline: widget.discipline,
        niveau: widget.niveau,
        currentCourseContent: _workingContent,
      );

      if (!mounted) return;
      setState(() {
        _sendingPrompt = false;
        _turns.add(
          _SupervisionChatTurn(
            isUser: false,
            text: proposal.assistantMessage,
            proposal: proposal.hasEditBlocks ? proposal : null,
          ),
        );
      });
      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sendingPrompt = false;
        _errorBanner = '$e';
      });
    }
  }

  Future<void> _applyProposal(
    _SupervisionChatTurn turn,
    bool publishDirectly,
  ) async {
    final proposal = turn.proposal;
    if (proposal == null || !proposal.canApply || _applyingEdit) return;

    setState(() {
      _applyingEdit = true;
      _errorBanner = null;
    });

    try {
      final result = await _service.applyValidatedEdit(
        courseKey: widget.courseKey,
        notion: widget.notionTitle,
        newContent: proposal.proposedContent,
        baseContent: _bundledBaseContent ?? _workingContent,
        changeSummary: proposal.changeSummary,
        title: widget.notionTitle,
        discipline: widget.discipline,
        niveau: widget.niveau,
        expectedVersion: _currentVersion,
        publish: publishDirectly,
      );

      final updatedVersions =
          await _service.fetchCourseVersions(widget.courseKey);

      CourseSupervisionReport? savedReport;
      try {
        savedReport = await _service.saveCourseReport(
          courseKey: widget.courseKey,
          discipline: widget.discipline,
          niveau: widget.niveau,
          chapitre: widget.notionTitle,
          authorName: widget.userName,
          authorRole: widget.role,
          courseState: proposal.courseStateSummary,
          modifications: proposal.modificationBullets,
          courseStatus: result.status,
          version: result.version,
        );
      } catch (reportErr) {
        debugPrint('saveCourseReport warning: $reportErr');
      }
      List<CourseSupervisionReport> updatedReports = _reports;
      try {
        updatedReports = await _service.fetchCourseReports(widget.courseKey);
      } catch (_) {
        if (savedReport != null) {
          updatedReports = [savedReport, ..._reports];
        }
      }

      if (!mounted) return;
      setState(() {
        _applyingEdit = false;
        turn.resolved = true;
        _workingContent = proposal.proposedContent;
        _currentVersion = result.version;
        _currentStatus = result.status;
        _versions = updatedVersions;
        _reports = updatedReports;
        _turns.add(
          _SupervisionChatTurn(
            isUser: false,
            text: savedReport != null
                ? savedReport.formatCompactSummary()
                : 'Modification enregistrée en base (version v${result.version} · statut : ${result.status.label}). L\'affichage du cours a été mis à jour.',
          ),
        );
      });
      widget.onCourseUpdated();
      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _applyingEdit = false;
        _errorBanner = 'Échec de l\'enregistrement : $e';
      });
    }
  }

  void _cancelProposal(_SupervisionChatTurn turn) {
    setState(() {
      turn.resolved = true;
      _turns.add(
        _SupervisionChatTurn(
          isUser: false,
          text:
              'Proposition annulée : aucune modification n\'a été appliquée au cours.',
        ),
      );
    });
    _scrollToBottom();
  }

  Future<void> _validateCurrentPendingVersion() async {
    if (!widget.role.canValidateAndPublish || _applyingEdit) return;
    setState(() {
      _applyingEdit = true;
      _errorBanner = null;
    });
    try {
      final res = await _service.validateAndPublishCourse(
        courseKey: widget.courseKey,
        notion: widget.notionTitle,
      );
      final updatedVersions =
          await _service.fetchCourseVersions(widget.courseKey);
      if (!mounted) return;
      setState(() {
        _applyingEdit = false;
        _currentVersion = res.version;
        _currentStatus = res.status;
        _versions = updatedVersions;
      });
      widget.onCourseUpdated();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Cours validé et publié (v${res.version} · ${res.status.label}).',
          ),
          backgroundColor: _emerald,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _applyingEdit = false;
        _errorBanner = 'Validation impossible : $e';
      });
    }
  }

  Future<void> _confirmAndRestore(CourseVersionRecord target) async {
    if (!widget.role.canRestoreVersion || _applyingEdit) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Restaurer la version v${target.version} ?'),
        content: Text(
          'Le contenu de la version v${target.version} (${target.changeSummary.isNotEmpty ? target.changeSummary : target.status.label}) redeviendra la version active du cours, tout en conservant l\'historique complet.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: _navy),
            child: const Text('Restaurer'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      _applyingEdit = true;
      _errorBanner = null;
    });

    try {
      final res = await _service.restoreVersion(
        courseKey: widget.courseKey,
        notion: widget.notionTitle,
        targetVersion: target.version,
        restoredContentForCache: target.content,
      );
      final updatedVersions =
          await _service.fetchCourseVersions(widget.courseKey);
      if (!mounted) return;
      setState(() {
        _applyingEdit = false;
        _workingContent = target.content;
        _currentVersion = res.version;
        _currentStatus = res.status;
        _versions = updatedVersions;
      });
      widget.onCourseUpdated();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Version v${target.version} restaurée avec succès (nouvelle version active : v${res.version}).',
          ),
          backgroundColor: _emerald,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _applyingEdit = false;
        _errorBanner = 'Restauration impossible : $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final canDirectValidate = widget.role.canValidateAndPublish &&
        _currentVersion != null &&
        (_currentStatus == CourseSupervisionStatus.enAttenteValidation ||
            _currentStatus == CourseSupervisionStatus.corrige);

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: Material(
        color: AppColors.backgroundLight,
        child: Column(
          children: [
            _buildHeader(canDirectValidate),
            if (_errorBanner != null)
              Container(
                width: double.infinity,
                color: const Color(0xFFFFF1F2),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    const Icon(
                      Icons.error_outline_rounded,
                      color: Color(0xFFBE123C),
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorBanner!,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF9F1239),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      onPressed: () => setState(() => _errorBanner = null),
                    ),
                  ],
                ),
              ),
            Material(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                labelColor: _navy,
                indicatorColor: _gold,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
                tabs: [
                  const Tab(
                    icon: Icon(Icons.auto_fix_high_rounded, size: 18),
                    text: 'Édition',
                  ),
                  Tab(
                    icon: const Icon(Icons.history_rounded, size: 18),
                    text: _versions.isEmpty
                        ? 'Historique'
                        : 'Historique (${_versions.length})',
                  ),
                  Tab(
                    icon: const Icon(Icons.fact_check_rounded, size: 18),
                    text: _reports.isEmpty
                        ? 'Rapports'
                        : 'Rapports (${_reports.length})',
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildChatTab(),
                  _buildHistoryTab(),
                  _buildReportsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool canDirectValidate) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_navy, _emerald],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.verified_user_rounded, color: _gold, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Mode Supervision Aleckse · ${widget.role.shortLabel}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Fermer',
                icon: const Icon(Icons.close_rounded, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          Text(
            '${widget.notionTitle} · Intervenant : ${widget.userName}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12.5,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _statusPill(),
              if (_currentVersion != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Version active : v$_currentVersion',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Source initiale (fichier officiel)',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              if (canDirectValidate)
                FilledButton.icon(
                  key: const Key('supervision_direct_validate_btn'),
                  onPressed: _applyingEdit ? null : _validateCurrentPendingVersion,
                  style: FilledButton.styleFrom(
                    backgroundColor: _gold,
                    foregroundColor: _navy,
                    visualDensity: VisualDensity.compact,
                  ),
                  icon: const Icon(Icons.publish_rounded, size: 16),
                  label: const Text(
                    'Valider et publier',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusPill() {
    Color bg;
    switch (_currentStatus) {
      case CourseSupervisionStatus.valide:
        bg = const Color(0xFF059669);
        break;
      case CourseSupervisionStatus.corrige:
        bg = const Color(0xFF2563EB);
        break;
      case CourseSupervisionStatus.enAttenteValidation:
        bg = const Color(0xFFD97706);
        break;
      case CourseSupervisionStatus.enRevision:
        bg = const Color(0xFF7C3AED);
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        'Statut : ${_currentStatus.label}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _buildChatTab() {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
          child: Row(
            children: [
              _quickChip('Fais-moi un rapport sur ce cours'),
              const SizedBox(width: 8),
              _quickChip(
                'Harmoniser les notations de vecteurs / formules LaTeX dans toute la leçon',
              ),
              const SizedBox(width: 8),
              _quickChip(
                'Vérifier la rigueur des propriétés et définitions selon le programme IPN',
              ),
              const SizedBox(width: 8),
              _quickChip(
                'Clarifier la formulation des consignes d\'exercices sans changer le barème',
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            controller: _chatScrollController,
            padding: const EdgeInsets.all(14),
            itemCount: _turns.length + (_sendingPrompt ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= _turns.length) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Aleckse analyse le cours et prépare l\'aperçu Avant / Après...',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                );
              }

              final turn = _turns[index];
              return Column(
                crossAxisAlignment: turn.isUser
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  Container(
                    constraints: const BoxConstraints(maxWidth: 640),
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: turn.isUser ? _navy : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: turn.isUser
                          ? null
                          : Border.all(color: AppColors.border),
                    ),
                    child: SelectableText(
                      turn.text,
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.45,
                        color: turn.isUser ? Colors.white : AppColors.textDark,
                      ),
                    ),
                  ),
                  if (turn.proposal != null && !turn.resolved)
                    CourseSupervisionDiffCard(
                      proposal: turn.proposal!,
                      role: widget.role,
                      isApplying: _applyingEdit,
                      onApply: (publish) => _applyProposal(turn, publish),
                      onCancel: () => _cancelProposal(turn),
                    ),
                ],
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  key: const Key('supervision_instruction_input'),
                  controller: _inputController,
                  minLines: 1,
                  maxLines: 4,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _sendInstruction(),
                  decoration: InputDecoration(
                    hintText:
                        'Ex. : Remplace la notation de vecteur mal affichée par la notation conforme...',
                    hintStyle: const TextStyle(fontSize: 13),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                key: const Key('supervision_send_btn'),
                onPressed:
                    (_sendingPrompt || _applyingEdit) ? null : _sendInstruction,
                style: FilledButton.styleFrom(
                  backgroundColor: _navy,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.send_rounded, size: 18),
                label: const Text('Envoyer'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _quickChip(String prompt) {
    return ActionChip(
      label: Text(
        prompt,
        style: const TextStyle(fontSize: 11.5),
      ),
      avatar: const Icon(Icons.bolt_rounded, size: 15, color: _navy),
      onPressed: (_sendingPrompt || _applyingEdit)
          ? null
          : () => _sendInstruction(prompt),
    );
  }

  Widget _buildHistoryTab() {
    if (_loadingMeta) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_versions.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Aucune version modifiée en base pour ce cours : il utilise actuellement sa version initiale de référence.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.5, height: 1.45),
          ),
        ),
      );
    }

    final CourseVersionRecord? previousVersion =
        _versions.length >= 2 ? _versions[1] : null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (previousVersion != null && widget.role.canRestoreVersion) ...[
          FilledButton.icon(
            key: const Key('supervision_restore_previous_btn'),
            onPressed:
                _applyingEdit ? null : () => _confirmAndRestore(previousVersion),
            style: FilledButton.styleFrom(
              backgroundColor: _navy,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 13),
            ),
            icon: const Icon(Icons.restore_rounded),
            label: Text(
              'Restaurer la version précédente (v${previousVersion.version})',
            ),
          ),
          const SizedBox(height: 14),
        ],
        for (final v in _versions)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: v.version == _currentVersion ? _gold : AppColors.border,
                width: v.version == _currentVersion ? 1.5 : 1,
              ),
            ),
            child: ListTile(
              title: Text(
                'Version v${v.version} · ${v.status.label}${v.version == _currentVersion ? ' (active)' : ''}',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${v.changeSummary.isNotEmpty ? '${v.changeSummary}\n' : ''}Par ${v.changedByName.isNotEmpty ? v.changedByName : 'Superviseur'} (${v.roleDisplayLabel})${v.createdAt != null ? ' · ${_formatDate(v.createdAt!)}' : ''}',
                  style: const TextStyle(fontSize: 12, height: 1.4),
                ),
              ),
              trailing: (widget.role.canRestoreVersion &&
                      v.version != _currentVersion)
                  ? OutlinedButton(
                      onPressed:
                          _applyingEdit ? null : () => _confirmAndRestore(v),
                      child: const Text('Restaurer'),
                    )
                  : null,
            ),
          ),
      ],
    );
  }

  String _formatDate(DateTime dt) {
    final local = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.day)}/${two(local.month)}/${local.year} à ${two(local.hour)}:${two(local.minute)}';
  }

  Widget _buildReportsTab() {
    if (_loadingMeta) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_reports.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Aucun rapport enregistré sur ce cours pour le moment.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.5, height: 1.45),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: (_sendingPrompt || _applyingEdit)
                    ? null
                    : () {
                        _tabController.animateTo(0);
                        _sendInstruction('Fais-moi un rapport sur ce cours');
                      },
                icon: const Icon(Icons.fact_check_rounded, size: 18),
                label: const Text('Générer un rapport sur ce cours'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _reports.length,
      itemBuilder: (context, index) {
        final r = _reports[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppColors.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${r.authorName.isNotEmpty ? r.authorName : 'Superviseur'} (${r.roleDisplayLabel})${r.version != null ? ' · v${r.version}' : ''}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                    Text(
                      r.courseStatus.label,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                        color: _emerald,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  _formatDate(r.createdAt),
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textDark.withValues(alpha: 0.65),
                  ),
                ),
                if (r.courseState.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    r.courseState,
                    style: const TextStyle(fontSize: 12.5, height: 1.4),
                  ),
                ],
                if (r.modifications.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  for (final m in r.modifications)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        '• $m',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
