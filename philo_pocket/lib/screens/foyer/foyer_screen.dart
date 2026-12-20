import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/foyer_models.dart';
import '../../core/models/programmes_officiels.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/foyer_moderation.dart';
import '../../core/services/foyer_service.dart';
import '../../core/services/supabase_service.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';

/// Module léger « Foyer d'entraide et de pause » (Collège 18h30–19h00, Lycée 19h00–19h30 WAT).
/// Hors créneau : compte à rebours purement local sans aucune requête réseau.
class FoyerScreen extends ConsumerStatefulWidget {
  final DateTime? debugNow;
  final bool initialPreviewMode;

  const FoyerScreen({
    super.key,
    this.debugNow,
    this.initialPreviewMode = false,
  });

  @override
  ConsumerState<FoyerScreen> createState() => _FoyerScreenState();
}

class _FoyerScreenState extends ConsumerState<FoyerScreen> {
  final FoyerService _foyerService = FoyerService();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _messagesScrollController = ScrollController();
  Timer? _clockTimer;
  late bool _previewMode;
  late DateTime _now;

  FoyerTableInfo? _tableInfo;
  StreamSubscription<List<FoyerMessage>>? _messagesSub;
  List<FoyerMessage> _messages = [];
  FoyerLeaderboardSnapshot? _leaderboard;
  bool _isJoining = false;
  String? _joinedKey;

  FoyerMessageCategory _selectedCategory = FoyerMessageCategory.greeting;
  String? _selectedNotion;
  int _cooldownSecondsLeft = 0;
  bool _showQuickTemplates = false;
  String? _inlineModerationError;

  @override
  void initState() {
    super.initState();
    _previewMode = widget.initialPreviewMode;
    _now = widget.debugNow ?? DateTime.now();

    if (widget.debugNow == null) {
      _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        final current = DateTime.now();
        final cooldown = _foyerService.cooldownRemaining(now: current);
        setState(() {
          _now = current;
          _cooldownSecondsLeft = cooldown.inSeconds;
        });

        final student = ref.read(studentProvider);
        final stillOpen =
            FoyerSchedule.isOpenForRank(student.academicRank, now: current) ||
                _previewMode;
        if (!stillOpen && _tableInfo != null) {
          _leaveSession();
        }
      });
    }
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _messagesSub?.cancel();
    _messageController.dispose();
    _messagesScrollController.dispose();
    super.dispose();
  }

  void _scrollMessagesToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_messagesScrollController.hasClients) return;
      _messagesScrollController.animateTo(
        _messagesScrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  void _leaveSession() {
    _messagesSub?.cancel();
    _messagesSub = null;
    if (mounted) {
      setState(() {
        _tableInfo = null;
        _messages = [];
        _joinedKey = null;
      });
    }
  }

  bool get _canUsePreview {
    if (kDebugMode) return true;
    try {
      return SupabaseService().isCreatorOrAdmin;
    } catch (_) {
      return false;
    }
  }

  List<String> _notionsForStudent(StudentState student) {
    final trimester = CampusProgressionState.trimesterForDate(_now);
    final map = ProgrammeOfficiel.getNotions(
      student.niveau.isEmpty ? 'Tle' : student.niveau,
      student.serie.isEmpty ? 'A1' : student.serie,
      trimester,
    );
    final items = <String>[];
    for (final list in map.values) {
      items.addAll(list);
    }
    if (items.isEmpty) {
      return const [
        'La conscience et l\'inconscient',
        'Méthodologie et argumentation',
        'Raison et expérience',
      ];
    }
    return items.take(8).toList();
  }

  Future<void> _ensureJoined(StudentState student) async {
    final rank = student.academicRank;
    final openNow = FoyerSchedule.isOpenForRank(rank, now: _now);
    if ((!openNow && !_previewMode) || student.province.isEmpty) {
      return;
    }

    final targetKey = '${rank.name}_${student.province}_$_previewMode';
    if (_isJoining || _joinedKey == targetKey) return;
    _joinedKey = targetKey;
    _isJoining = true;

    final table = await _foyerService.joinTable(
      rank: rank,
      province: student.province,
      firstName: student.publicFirstName,
      pavilion: student.pavilion,
      previewMode: _previewMode,
      now: _now,
    );

    if (!mounted) return;
    if (table == null) {
      _isJoining = false;
      return;
    }

    final leaderboard = await _foyerService.loadCachedLeaderboard(
      rank,
      studentFirstName: student.publicFirstName,
      studentProvince: student.province,
      studentPavilion: student.pavilion,
      studentTotalActions: student.campus.totalCompletedActions,
      previewMode: _previewMode,
      now: _now,
    );

    await _messagesSub?.cancel();
    _messagesSub = _foyerService
        .watchTableMessages(table, previewMode: _previewMode, now: _now)
        .listen((msgs) {
      if (mounted) {
        setState(() => _messages = msgs);
      }
    });

    if (mounted) {
      setState(() {
        _tableInfo = table;
        _leaderboard = leaderboard;
        _isJoining = false;
      });
    }
  }

  Future<void> _sendTemplate(
    StudentState student,
    FoyerMessageTemplate template, {
    String? overrideProgressTag,
  }) async {
    final table = _tableInfo;
    if (table == null) return;

    final current = widget.debugNow ?? DateTime.now();
    final rem = _foyerService.cooldownRemaining(now: current);
    if (rem > Duration.zero) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Patientez encore ${rem.inSeconds + 1}s entre deux messages.',
          ),
        ),
      );
      return;
    }

    final notions = _notionsForStudent(student);
    final String? notion = template.supportsNotion
        ? (_selectedNotion ?? notions.first)
        : null;

    final bool dayOk = student.campus.isDayValidated(current);
    final bool hasSynth = student.campus.hasDailySynthesis(current);
    final int qCount = student.campus.quizCountForDay(current);
    final String? progressTag = template.supportsProgress
        ? (overrideProgressTag ??
            (dayOk
                ? 'Journée validée ✓ (${hasSynth ? "Synthèse Aleckse" : "$qCount/2 Quiz"})'
                : 'Synthèse (7 min) à faire · $qCount/2 Quiz'))
        : null;

    final sent = await _foyerService.sendGuidedMessage(
      table: table,
      firstName: student.publicFirstName,
      province: student.province,
      template: template,
      notionLabel: notion,
      dailyProgressTag: progressTag,
      previewMode: _previewMode,
      now: current,
    );

    if (sent != null && mounted) {
      setState(() {
        if (!_messages.any((m) => m.id == sent.id)) {
          _messages = [..._messages, sent];
        }
        _cooldownSecondsLeft = FoyerService.antiSpamCooldown.inSeconds;
        _inlineModerationError = null;
      });
      _scrollMessagesToBottom();
    }
  }

  Future<void> _sendCustomText(StudentState student) async {
    final table = _tableInfo;
    if (table == null) return;

    final rawText = _messageController.text;
    final current = widget.debugNow ?? DateTime.now();

    final result = await _foyerService.sendCustomMessage(
      table: table,
      firstName: student.publicFirstName,
      province: student.province,
      rawText: rawText,
      previewMode: _previewMode,
      now: current,
    );

    if (!mounted) return;
    if (!result.isSuccess) {
      setState(() {
        _inlineModerationError =
            result.errorMessage ?? 'Message non autorisé au Foyer.';
      });
      return;
    }

    final sent = result.message!;
    _messageController.clear();
    setState(() {
      if (!_messages.any((m) => m.id == sent.id)) {
        _messages = [..._messages, sent];
      }
      _cooldownSecondsLeft = FoyerService.antiSpamCooldown.inSeconds;
      _inlineModerationError = null;
    });
    _scrollMessagesToBottom();
  }

  Future<void> _react(FoyerMessage message, FoyerReaction reaction) async {
    setState(() {
      _messages = _messages
          .map((m) => m.id == message.id ? m.incrementReaction(reaction) : m)
          .toList();
    });
    await _foyerService.reactToMessage(message, reaction);
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);
    final rank = student.academicRank;
    final cycle = FoyerCycle.fromRank(rank);
    final openNow = FoyerSchedule.isOpenForRank(rank, now: _now);
    final isAccessible = openNow || _previewMode;

    if (isAccessible && student.province.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _ensureJoined(student);
      });
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text('${cycle.label} · ${rank.label}'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        fallbackRoute: '/hub?view=disciplines',
        actions: [
          if (_previewMode && !openNow)
            TextButton.icon(
              onPressed: () {
                setState(() => _previewMode = false);
                _leaveSession();
              },
              icon: const Icon(Icons.visibility_off_rounded,
                  color: Colors.amber, size: 18),
              label: const Text(
                'Quitter aperçu',
                style: TextStyle(color: Colors.amber, fontSize: 12),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: !isAccessible
            ? _buildClosedView(rank, cycle)
            : (student.province.isEmpty
                ? _buildProvinceQuickSelect(rank, cycle)
                : _buildOpenFoyerView(student, rank, cycle, openNow)),
      ),
    );
  }

  Widget _buildClosedView(AcademicRank rank, FoyerCycle cycle) {
    final untilOpen = FoyerSchedule.timeUntilNextOpening(rank, now: _now);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AleckseMiniAvatar(
              size: 76,
              borderWidth: 2.5,
              borderColor: AppColors.secondary,
              showShadow: true,
            ),
            const SizedBox(height: 18),
            Text(
              'Le ${cycle.label} est fermé',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Prochaine pause : ${cycle.slotLabel} (heure du Gabon)',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.22),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'OUVERTURE DANS',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    FoyerSchedule.formatCountdown(untilOpen),
                    style: const TextStyle(
                      color: AppColors.secondary,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Salon ${rank.label} (${rank.niveauLabel}) · 0 donnée consommée hors créneau',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pourquoi ce créneau unique ?',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Collège (18h30–19h00) et Lycée (19h00–19h30) séparés pour rester fluide.\n'
                    '• Tables de 30 à 45 élèves du même rang, toutes provinces du Gabon réunies.\n'
                    '• Messages courts modérés (140 car. max) sur les cours et progrès · Zéro injure, zéro donnée personnelle.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textDark.withValues(alpha: 0.8),
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            if (_canUsePreview) ...[
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: () {
                  setState(() => _previewMode = true);
                },
                icon: const Icon(Icons.visibility_rounded),
                label: const Text('Aperçu Testeur (ouvrir le salon)'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProvinceQuickSelect(AcademicRank rank, FoyerCycle cycle) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AleckseMiniAvatar(size: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Choisis ta province en 1 clic pour entrer au ${cycle.label} (${rank.label})',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Seuls ton prénom et ta province apparaîtront sur ta table. Ton établissement et ta ville restent strictement privés.',
            style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: gabonProvinces.map((province) {
              return ActionChip(
                avatar: const Icon(Icons.location_on_outlined,
                    size: 16, color: AppColors.primary),
                label: Text(
                  province,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                backgroundColor: Colors.white,
                side: const BorderSide(color: AppColors.primary),
                onPressed: () async {
                  await ref
                      .read(studentProvider.notifier)
                      .updateLocation(province: province);
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildOpenFoyerView(
    StudentState student,
    AcademicRank rank,
    FoyerCycle cycle,
    bool openNow,
  ) {
    final table = _tableInfo;
    final remaining = FoyerSchedule.timeUntilClosing(rank, now: _now);
    final aleckseLine = FoyerSchedule.alecksePromptForMinute(
      rank,
      now: _now,
      previewMode: _previewMode,
    );

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: AppColors.primary,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        table == null
                            ? 'Connexion à ta table ${rank.label}...'
                            : 'Table #${table.tableNumber} · ${rank.label} · ${table.participantCount} élèves · ${table.provincesCount} provinces',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        openNow
                            ? 'Fin : ${FoyerSchedule.formatCountdown(remaining)}'
                            : 'Aperçu Testeur',
                        style: const TextStyle(
                          color: AppColors.secondary,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const AleckseMiniAvatar(size: 28, borderWidth: 1.4),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          aleckseLine,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11.5,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            child: const TabBar(
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textMuted,
              indicatorColor: AppColors.primary,
              tabs: [
                Tab(text: 'Ma Table'),
                Tab(text: 'Tableau d\'Honneur'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildTableTab(student),
                _buildLeaderboardTab(student, rank, cycle),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableTab(StudentState student) {
    final current = widget.debugNow ?? DateTime.now();
    final hasSynth = student.campus.hasDailySynthesis(current);
    final quizCount = student.campus.quizCountForDay(current);
    final dayOk = student.campus.isDayValidated(current);
    final notions = _notionsForStudent(student);
    final templates = FoyerMessageTemplate.all
        .where((t) => t.category == _selectedCategory)
        .toList();

    return Column(
      children: [
        Expanded(
          child: _messages.isEmpty
              ? const Center(
                  child: Text(
                    'Aucun message pour l\'instant. Dis bonsoir à ta table !',
                    style: TextStyle(color: AppColors.textMuted),
                  ),
                )
              : ListView.builder(
                  controller: _messagesScrollController,
                  padding: const EdgeInsets.all(14),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final msg = _messages[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                msg.firstName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.5,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 2),
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.primary.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  msg.province,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            msg.renderedBody,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textDark,
                              height: 1.35,
                            ),
                          ),
                          if (msg.notionLabel != null &&
                              msg.notionLabel!.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFDF8EC),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color:
                                      AppColors.secondary.withValues(alpha: 0.6),
                                ),
                              ),
                              child: Text(
                                'Chapitre : ${msg.notionLabel}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                          if (msg.dailyProgressTag != null &&
                              msg.dailyProgressTag!.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.success.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'Jauge du jour : ${msg.dailyProgressTag}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.socrateGreen,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: FoyerReaction.values.map((reaction) {
                              final count = msg.reactionCount(reaction);
                              return InkWell(
                                onTap: () => _react(msg, reaction),
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.backgroundLight,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(reaction.icon,
                                          size: 13, color: AppColors.primary),
                                      const SizedBox(width: 4),
                                      Text(
                                        count > 0
                                            ? '${reaction.label} ($count)'
                                            : reaction.label,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
        // Barre de message court modéré + raccourcis rapides
        Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: const Border(top: BorderSide(color: AppColors.border)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Rappel concis de la charte du Foyer
              Row(
                children: [
                  const Icon(
                    Icons.verified_user_outlined,
                    size: 13,
                    color: AppColors.socrateGreen,
                  ),
                  const SizedBox(width: 5),
                  const Expanded(
                    child: Text(
                      'Cours, progrès & anecdotes · Zéro injure, zéro numéro/donnée perso',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                  if (_cooldownSecondsLeft > 0) ...[
                    const SizedBox(width: 6),
                    Text(
                      '${_cooldownSecondsLeft}s',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent,
                      ),
                    ),
                  ],
                ],
              ),
              if (_inlineModerationError != null) ...[
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Colors.red.withValues(alpha: 0.35)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.shield_outlined,
                          size: 14, color: Colors.redAccent),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          _inlineModerationError!,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.redAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 6),
              // Champ de saisie court modéré (max 140 caractères)
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      maxLength: FoyerMessageModeration.maxLength,
                      minLines: 1,
                      maxLines: 2,
                      textInputAction: TextInputAction.send,
                      style: const TextStyle(fontSize: 13),
                      onChanged: (_) {
                        if (_inlineModerationError != null) {
                          setState(() => _inlineModerationError = null);
                        } else {
                          setState(() {});
                        }
                      },
                      onSubmitted: (_) => _sendCustomText(student),
                      decoration: InputDecoration(
                        hintText:
                            'Partage un progrès, une note ou une anecdote de cours...',
                        hintStyle: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                        isDense: true,
                        filled: true,
                        fillColor: AppColors.backgroundLight,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        counterText:
                            '${_messageController.text.length}/${FoyerMessageModeration.maxLength}',
                        counterStyle: const TextStyle(
                          fontSize: 10,
                          color: AppColors.textMuted,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 1.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: SizedBox(
                      height: 40,
                      width: 40,
                      child: IconButton.filled(
                        tooltip: 'Envoyer le message court',
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                              AppColors.primary.withValues(alpha: 0.35),
                        ),
                        onPressed: (_tableInfo == null ||
                                _messageController.text.trim().isEmpty)
                            ? null
                            : () => _sendCustomText(student),
                        icon: const Icon(Icons.send_rounded, size: 18),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              // Raccourcis rapides en 1 clic
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ActionChip(
                      avatar: const Icon(Icons.bolt_rounded,
                          size: 15, color: AppColors.socrateGreen),
                      label: Text(
                        dayOk
                            ? 'Ma jauge (Validée ✓)'
                            : 'Ma jauge (${hasSynth ? "Synthèse" : "$quizCount/2 Quiz"})',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.socrateGreen,
                        ),
                      ),
                      backgroundColor: AppColors.success.withValues(alpha: 0.12),
                      visualDensity: VisualDensity.compact,
                      onPressed: _tableInfo == null
                          ? null
                          : () => _sendTemplate(
                                student,
                                FoyerMessageTemplate.byId('progress_share'),
                              ),
                    ),
                    const SizedBox(width: 6),
                    FilterChip(
                      avatar: Icon(
                        _showQuickTemplates
                            ? Icons.expand_less_rounded
                            : Icons.auto_awesome_rounded,
                        size: 15,
                        color: _showQuickTemplates
                            ? Colors.white
                            : AppColors.primary,
                      ),
                      label: Text(
                        'Phrases rapides',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _showQuickTemplates
                              ? Colors.white
                              : AppColors.primary,
                        ),
                      ),
                      selected: _showQuickTemplates,
                      selectedColor: AppColors.primary,
                      visualDensity: VisualDensity.compact,
                      onSelected: (val) =>
                          setState(() => _showQuickTemplates = val),
                    ),
                  ],
                ),
              ),
              if (_showQuickTemplates) ...[
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: FoyerMessageCategory.values.map((cat) {
                      final selected = _selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: Text(cat.label),
                          selected: selected,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = cat),
                          selectedColor: AppColors.primary,
                          visualDensity: VisualDensity.compact,
                          labelStyle: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: selected ? Colors.white : AppColors.textDark,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                if (_selectedCategory == FoyerMessageCategory.chapter) ...[
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: notions.contains(_selectedNotion)
                        ? _selectedNotion
                        : notions.first,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Chapitre travaillé',
                      border: OutlineInputBorder(),
                      isDense: true,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    ),
                    items: notions
                        .map(
                          (n) => DropdownMenuItem(
                            value: n,
                            child: Text(n, overflow: TextOverflow.ellipsis),
                          ),
                        )
                        .toList(),
                    onChanged: (val) => setState(() => _selectedNotion = val),
                  ),
                ],
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: templates.map((tpl) {
                    return ActionChip(
                      avatar: const Icon(Icons.send_rounded,
                          size: 13, color: AppColors.primary),
                      label: Text(
                        tpl.text,
                        style: const TextStyle(fontSize: 11),
                      ),
                      backgroundColor: AppColors.backgroundLight,
                      visualDensity: VisualDensity.compact,
                      onPressed: _tableInfo == null
                          ? null
                          : () => _sendTemplate(student, tpl),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardTab(
    StudentState student,
    AcademicRank rank,
    FoyerCycle cycle,
  ) {
    final snapshot = _leaderboard;
    if (snapshot == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final maxActions = snapshot.provinces.isEmpty
        ? 1
        : snapshot.provinces
            .map((p) => p.totalActions)
            .reduce((a, b) => a > b ? a : b)
            .clamp(1, 1000000);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFDF8EC),
            borderRadius: BorderRadius.circular(14),
            border:
                Border.all(color: AppColors.secondary.withValues(alpha: 0.6)),
          ),
          child: Row(
            children: [
              const Icon(Icons.cached_rounded,
                  color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Classement pré-calculé à ${cycle.cachePrecomputeLabel} (volume total d\'actions validées) pour rester fluide à l\'ouverture.',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Émulation des 9 Provinces du Gabon',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 10),
        ...List.generate(snapshot.provinces.length, (idx) {
          final item = snapshot.provinces[idx];
          final isMine = item.province == student.province;
          final ratio = (item.totalActions / maxActions).clamp(0.0, 1.0);
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isMine
                  ? AppColors.primary.withValues(alpha: 0.08)
                  : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isMine ? AppColors.primary : AppColors.border,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '#${idx + 1} ${item.province}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: isMine ? AppColors.primary : AppColors.textDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${item.totalActions} actions',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 6,
                    backgroundColor: AppColors.border,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isMine ? AppColors.primary : AppColors.secondary,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 18),
        Text(
          'Tableau d\'Honneur · Rang ${rank.label}',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 8),
        ...List.generate(snapshot.topStudentsForRank.length, (idx) {
          final st = snapshot.topStudentsForRank[idx];
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              dense: true,
              leading: CircleAvatar(
                backgroundColor: idx == 0
                    ? AppColors.secondary
                    : AppColors.primary.withValues(alpha: 0.12),
                child: Text(
                  '${idx + 1}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: idx == 0 ? Colors.black : AppColors.primary,
                  ),
                ),
              ),
              title: Text(
                '${st.firstName} · ${st.province}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(st.pavilion.label),
              trailing: Text(
                '${st.totalActions} act.',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
