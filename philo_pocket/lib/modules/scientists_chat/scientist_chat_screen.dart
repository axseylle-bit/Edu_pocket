import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/ai_service.dart';
import '../../core/services/student_activity_trace_service.dart';
import '../../core/services/myth_narrator_service.dart';
import '../../core/utils/math_text_formatter.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../scientific_stories/scientific_stories_service.dart';
import '../scientific_stories/scientific_story_model.dart';
import '../scientific_stories/widgets/scientific_story_3d_scene.dart';
import 'scientist_persona.dart';
import 'scientist_progression_service.dart';
import 'scientists_catalog.dart';

/// Écran de dialogue interactif avec un scientifique ou historien.
///
/// - Parle à la première personne avec un ton bienveillant, APC et rigoureux.
/// - Cloisonnement disciplinaire strict (ne répond jamais hors de sa discipline).
/// - 4 boutons d'actions rapides :
///   1) Le contexte de ta découverte
///   2) À quoi ça sert en vrai ? (APC)
///   3) Mes échecs & comment j’ai tenu bon
///   4) Histoire & controverses
/// - Respecte les quotas quotidiens de l'offre (Gratuit 5/j, Platon 40/j, Aristote 150/j).
/// - Intègre la scène 3D des anciennes fiches « Origines des grandes inventions »
///   dans la fiche de repères pour éviter tout doublon.
class ScientistChatScreen extends ConsumerStatefulWidget {
  final String scientistId;
  final String? initialLegacySlug;
  final MythNarratorService? narratorService;
  final Future<String> Function(String)? onSendMessageOverride;

  const ScientistChatScreen({
    super.key,
    required this.scientistId,
    this.initialLegacySlug,
    this.narratorService,
    this.onSendMessageOverride,
  });

  @override
  ConsumerState<ScientistChatScreen> createState() =>
      _ScientistChatScreenState();
}

class _ScientistChatScreenState extends ConsumerState<ScientistChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final AiService _aiService = AiService();
  final List<Map<String, dynamic>> _messages = [];

  ScientistPersona? _scientist;
  ScientistProgressionMatch? _progressionMatch;
  late final MythNarratorService _voice;
  late final bool _ownsVoice;

  bool _isLoading = false;
  bool _autoSpeakReplies = false;
  bool _evaAwardedThisSession = false;
  bool _quotaReached = false;
  int? _speakingMessageIndex;

  ({int remaining, int limit, bool isUnlimited, SubscriptionTier tier})?
      _quotaSnapshot;

  @override
  void initState() {
    super.initState();
    _scientist = ScientistsCatalog.getById(widget.scientistId) ??
        (widget.initialLegacySlug != null
            ? ScientistsCatalog.getByLegacySlug(widget.initialLegacySlug!)
            : null);
    _ownsVoice = widget.narratorService == null;
    _voice = widget.narratorService ?? MythNarratorService();
    _voice.isSpeaking.addListener(_onVoiceStateChanged);
    _initSession();
    _refreshQuota();
  }

  @override
  void didUpdateWidget(covariant ScientistChatScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scientistId != widget.scientistId ||
        oldWidget.initialLegacySlug != widget.initialLegacySlug) {
      _scientist = ScientistsCatalog.getById(widget.scientistId) ??
          (widget.initialLegacySlug != null
              ? ScientistsCatalog.getByLegacySlug(widget.initialLegacySlug!)
              : null);
      _evaAwardedThisSession = false;
      _quotaReached = false;
      _initSession();
      _refreshQuota();
    }
  }

  void _initSession() {
    final s = _scientist;
    if (s == null) return;

    String niveau = '';
    String serie = '';
    try {
      final student = ref.read(studentProvider);
      niveau = student.niveau;
      serie = student.serie;
    } catch (_) {}

    final ranked = ScientistProgressionService.rankForStudent(
      discipline: s.discipline,
      niveau: niveau,
      serie: serie,
    );
    _progressionMatch = ranked.firstWhere(
      (m) => m.scientist.id == s.id,
      orElse: () => ScientistProgressionMatch(
        scientist: s,
        matchesLevel: true,
        matchedNotions: const [],
        priorityScore: 0,
      ),
    );

    final matchedNotions = _progressionMatch?.matchedNotions ?? const <String>[];
    final legacyStory = widget.initialLegacySlug != null
        ? const ScientificStoriesService()
            .getBySlugSync(widget.initialLegacySlug!)
        : null;

    final greetingBuffer = StringBuffer(s.welcomeGreeting);
    if (legacyStory != null) {
      greetingBuffer
        ..writeln()
        ..writeln()
        ..write(
            'Tu arrives depuis « ${legacyStory.title} ». Utilise les 4 boutons ci-dessous ou pose-moi directement ta question !');
    } else if (matchedNotions.isNotEmpty) {
      greetingBuffer
        ..writeln()
        ..writeln()
        ..write(
            'Dans ta progression IPN, mes travaux rejoignent notamment : ${matchedNotions.first}.');
    }

    final initialGreeting = greetingBuffer.toString();

    _messages
      ..clear()
      ..add({'isMe': false, 'text': initialGreeting});

    _aiService.initScientist(
      s,
      studentNiveau: niveau,
      studentSerie: serie,
      matchedNotions: matchedNotions,
      initialModelMessage: initialGreeting,
    );
  }

  Future<void> _refreshQuota() async {
    try {
      final snap = await AiService.getDailyQuotaSnapshot();
      if (mounted) {
        setState(() {
          _quotaSnapshot = snap;
          _quotaReached = !snap.isUnlimited && snap.remaining <= 0;
        });
      }
    } catch (_) {}
  }

  void _onVoiceStateChanged() {
    if (!mounted) return;
    if (!_voice.isSpeaking.value && _speakingMessageIndex != null) {
      setState(() => _speakingMessageIndex = null);
    } else {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _voice.isSpeaking.removeListener(_onVoiceStateChanged);
    if (_ownsVoice) {
      _voice.dispose();
    } else {
      _voice.stop();
    }
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _speakMessageAt(int index) async {
    if (index < 0 || index >= _messages.length) return;
    if (_voice.isSpeaking.value && _speakingMessageIndex == index) {
      await _voice.stop();
      return;
    }
    final text =
        MathTextFormatter.toSpeechText(_messages[index]['text'] as String);
    setState(() => _speakingMessageIndex = index);
    await _voice.speakText(text, onCompleted: () {
      if (mounted) {
        setState(() => _speakingMessageIndex = null);
      }
    });
  }

  Future<void> _triggerQuickAction(ScientistQuickAction action) async {
    final s = _scientist;
    if (s == null || _isLoading) return;
    await _sendMessage(
      presetText: s.promptForAction(action),
      displayLabel: action.label,
    );
  }

  Future<void> _sendMessage({String? presetText, String? displayLabel}) async {
    final question = (presetText ?? _messageController.text).trim();
    if (_isLoading || question.isEmpty) return;

    setState(() {
      _messages.add({
        'isMe': true,
        'text': displayLabel ?? question,
      });
      _isLoading = true;
    });
    if (presetText == null) {
      _messageController.clear();
    }
    _scrollToBottom();

    String reply;
    bool hitQuota = false;
    try {
      if (widget.onSendMessageOverride != null) {
        reply = await widget.onSendMessageOverride!(question);
      } else {
        reply = await _aiService.sendMessage(question);
      }
    } on AleckseException catch (e) {
      reply = e.userMessage;
      hitQuota = e.isQuotaExceeded || e.reason == 'daily_quota';
    } catch (_) {
      reply =
          'Le dialogue scientifique est momentanément interrompu. Réessaie dans un instant.';
    }

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      if (hitQuota) _quotaReached = true;
      _messages.add({'isMe': false, 'text': reply});
    });
    _scrollToBottom();
    _refreshQuota();

    if (!_evaAwardedThisSession && !hitQuota) {
      _evaAwardedThisSession = true;
      try {
        ref.read(studentProvider.notifier).addCreditsEva(15);
      } catch (_) {}
      StudentActivityTraceService.record(
        eventType: 'scientifique_chat',
        discipline: _scientist?.discipline.name ?? 'science',
        interlocutorName: _scientist?.name,
      );
    }

    if (_autoSpeakReplies) {
      await _speakMessageAt(_messages.length - 1);
    }
  }

  void _showScientistInfoSheet(ScientistPersona s) {
    final student = ref.read(studentProvider);
    final visualTheme = PavilionVisualTheme.fromPavilion(student.pavilion);
    final legacyStory = s.legacyStorySlugs.isNotEmpty
        ? const ScientificStoriesService().getBySlugSync(s.legacyStorySlugs.first)
        : null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetCtx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.72,
        maxChildSize: 0.92,
        minChildSize: 0.45,
        builder: (ctx, scrollCtrl) => ListView(
          controller: scrollCtrl,
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: s.discipline.softBg,
                  child: Text(
                    s.initials,
                    style: TextStyle(
                      color: s.discipline.color,
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.name,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${s.dates} · ${s.era.label}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: s.era.color,
                        ),
                      ),
                      Text(
                        'Discipline exclusive : ${s.discipline.label}',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: s.discipline.color,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              s.bio,
              style: const TextStyle(fontSize: 13.5, height: 1.45),
            ),
            const SizedBox(height: 12),
            _InfoBox(
              title: 'Lien programme IPN (${s.levelsSummary})',
              body: s.curriculumLink,
              color: s.discipline.color,
              bg: s.discipline.softBg,
            ),
            if (legacyStory != null) ...[
              const SizedBox(height: 14),
              Text(
                'Scène 3D interactive · ${legacyStory.title}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 220,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: ScientificStory3DScene(
                    story: legacyStory,
                    theme: visualTheme,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = _scientist;
    if (s == null) {
      return Scaffold(
        appBar: const EduAppBar(
          title: Text('Chat des Scientifiques'),
          fallbackRoute: '/chat-scientifiques',
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Scientifique introuvable.',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.go('/chat-scientifiques'),
                child: const Text('Retour au catalogue'),
              ),
            ],
          ),
        ),
      );
    }

    final accent = s.discipline.color;
    final quota = _quotaSnapshot;
    final quotaShort = quota == null
        ? null
        : quota.isUnlimited
            ? '∞'
            : '${quota.remaining}/${quota.limit}';

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: EduAppBar(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        elevation: 0,
        breadcrumbDark: true,
        fallbackRoute: s.discipline == ScientistDiscipline.histoire
            ? '/chat-scientifiques?discipline=histoire&lock=1'
            : '/chat-scientifiques?discipline=${s.discipline.dbKey}',
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.name,
              style: GoogleFonts.playfairDisplay(
                fontSize: 16.5,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              '${s.discipline.label} · ${s.era.label}',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem(
            s.discipline.shortLabel,
            route: s.discipline == ScientistDiscipline.histoire
                ? '/chat-scientifiques?discipline=histoire&lock=1'
                : '/chat-scientifiques?discipline=${s.discipline.dbKey}',
          ),
          EduBreadcrumbItem(s.name),
        ],
        actions: [
          if (quotaShort != null)
            Center(
              child: Container(
                margin: const EdgeInsets.only(right: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  quotaShort,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          IconButton(
            tooltip: _autoSpeakReplies
                ? 'Désactiver lecture vocale auto'
                : 'Activer lecture vocale auto',
            icon: Icon(
              _autoSpeakReplies
                  ? Icons.volume_up_rounded
                  : Icons.volume_off_rounded,
            ),
            onPressed: () {
              setState(() => _autoSpeakReplies = !_autoSpeakReplies);
              if (!_autoSpeakReplies) _voice.stop();
            },
          ),
          IconButton(
            tooltip: 'Fiche & repères IPN',
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () => _showScientistInfoSheet(s),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildDisciplineCloisonBanner(s),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 16),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isLoading && index == _messages.length) {
                  return _buildTypingBubble(s);
                }
                final msg = _messages[index];
                final isMe = msg['isMe'] == true;
                final text = (msg['text'] ?? '').toString();
                return _buildMessageBubble(
                  scientist: s,
                  index: index,
                  isMe: isMe,
                  text: text,
                );
              },
            ),
          ),
          if (_quotaReached) _buildQuotaBanner(s),
          _buildQuickActionsStrip(s),
          _buildInputBar(s),
        ],
      ),
    );
  }

  Widget _buildDisciplineCloisonBanner(ScientistPersona s) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      color: s.discipline.softBg,
      child: Row(
        children: [
          Icon(s.discipline.icon, size: 15, color: s.discipline.color),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              'Pôle ${s.discipline.label} · ${s.keyDiscovery}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: s.discipline.color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble({
    required ScientistPersona scientist,
    required int index,
    required bool isMe,
    required String text,
  }) {
    final accent = scientist.discipline.color;
    final formatted = MathTextFormatter.format(text);
    final isSpeakingThis =
        _voice.isSpeaking.value && _speakingMessageIndex == index;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.82,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: isMe ? accent : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 16),
          ),
          border: isMe
              ? null
              : Border.all(color: accent.withValues(alpha: 0.18)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectableText(
              formatted,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.45,
                color: isMe ? Colors.white : AppColors.textDark,
              ),
            ),
            if (!isMe) ...[
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () => _speakMessageAt(index),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isSpeakingThis
                              ? Icons.stop_circle_outlined
                              : Icons.volume_up_outlined,
                          size: 15,
                          color: accent,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isSpeakingThis ? 'Stop' : 'Écouter',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTypingBubble(ScientistPersona s) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: s.discipline.color.withValues(alpha: 0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: s.discipline.color,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '${s.name} prépare sa réponse…',
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuotaBanner(ScientistPersona s) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      color: const Color(0xFFFFF7ED),
      child: Row(
        children: [
          const Icon(Icons.hourglass_bottom_rounded,
              size: 18, color: Color(0xFFB45309)),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Quota quotidien atteint pour ton offre actuelle.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF92400E),
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              final disc = s.discipline == ScientistDiscipline.histoire
                  ? 'economie'
                  : 'science';
              context.push('/subscription?discipline=$disc');
            },
            child: const Text('Voir offres'),
          ),
        ],
      ),
    );
  }

  /// Les 4 boutons d'actions rapides pédagogiques (APC, contexte, persévérance, controverses).
  Widget _buildQuickActionsStrip(ScientistPersona s) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.withValues(alpha: 0.18)),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: ScientistQuickAction.values.map((action) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ActionChip(
                key: Key('scientist_quick_action_${action.id}'),
                avatar: Icon(action.icon, size: 15, color: action.color),
                label: Text(
                  action.label,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: action.color,
                  ),
                ),
                backgroundColor: action.color.withValues(alpha: 0.08),
                side: BorderSide(color: action.color.withValues(alpha: 0.28)),
                onPressed: _isLoading ? null : () => _triggerQuickAction(action),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildInputBar(ScientistPersona s) {
    final accent = s.discipline.color;
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                minLines: 1,
                maxLines: 3,
                style: const TextStyle(color: AppColors.textDark, fontSize: 14),
                cursorColor: accent,
                decoration: InputDecoration(
                  hintText: 'Pose ta question à ${s.name}…',
                  hintStyle: const TextStyle(
                    fontSize: 13,
                    color: Colors.black45,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF4F6FA),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(22),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor: accent,
              child: IconButton(
                key: const Key('scientist_chat_send_btn'),
                icon: const Icon(Icons.send_rounded,
                    color: Colors.white, size: 19),
                onPressed: _isLoading ? null : () => _sendMessage(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final String title;
  final String body;
  final Color color;
  final Color bg;

  const _InfoBox({
    required this.title,
    required this.body,
    required this.color,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            body,
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
