import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/philosopher_persona.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/ai_service.dart';
import '../../core/services/myth_narrator_service.dart';
import '../../core/services/philosopher_catalog_service.dart';
import '../../core/services/supabase_service.dart';
import '../../core/services/student_activity_trace_service.dart';
import '../../core/utils/math_text_formatter.dart';
import '../../modules/payments/payment_settings_service.dart';
import 'widgets/philosopher_avatar.dart';

class PhilosopherChatScreen extends ConsumerStatefulWidget {
  final String philosopherId;
  final String? notion;
  final SubscriptionTier? overrideTier;
  final MythNarratorService? narratorService;
  final Future<String> Function(String)? onSendMessageOverride;

  const PhilosopherChatScreen({
    super.key,
    required this.philosopherId,
    this.notion,
    this.overrideTier,
    this.narratorService,
    this.onSendMessageOverride,
  });

  @override
  ConsumerState<PhilosopherChatScreen> createState() =>
      _PhilosopherChatScreenState();
}

class _PhilosopherChatScreenState extends ConsumerState<PhilosopherChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final AiService _aiService = AiService();
  final List<Map<String, dynamic>> _messages = [];

  PhilosopherPersona? _philosopher;
  late final MythNarratorService _voice;
  late final bool _ownsVoice;

  bool _isLoading = false;
  bool _autoSpeakReplies = false;
  bool _evaAwardedThisSession = false;
  bool _isCheckingTier = false;
  SubscriptionTier? _fetchedTier;
  int? _speakingMessageIndex;
  MobileMoneyPaymentConfig _paymentConfig =
      PaymentSettingsService().currentConfig;

  @override
  void initState() {
    super.initState();
    _philosopher = PhilosopherCatalogService.getById(widget.philosopherId);
    _ownsVoice = widget.narratorService == null;
    _voice = widget.narratorService ?? MythNarratorService();
    _voice.isSpeaking.addListener(_onVoiceStateChanged);

    if (widget.overrideTier == null) {
      _refreshTier();
      _loadPaymentConfig();
    }
    _initSession();
  }

  Future<void> _loadPaymentConfig() async {
    final cfg = await PaymentSettingsService().fetchConfig();
    if (mounted) {
      setState(() => _paymentConfig = cfg);
    }
  }

  @override
  void didUpdateWidget(covariant PhilosopherChatScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.philosopherId != widget.philosopherId ||
        oldWidget.notion != widget.notion) {
      _philosopher = PhilosopherCatalogService.getById(widget.philosopherId);
      _evaAwardedThisSession = false;
      _initSession();
    }
  }

  Future<void> _refreshTier() async {
    setState(() => _isCheckingTier = true);
    try {
      final rawTier = await SupabaseService().getStudentSubscription();
      if (mounted) {
        setState(() {
          _fetchedTier = SubscriptionTier.fromDbValue(rawTier);
          _isCheckingTier = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isCheckingTier = false);
      }
    }
  }

  void _initSession() {
    final p = _philosopher;
    if (p == null) return;

    final notion = widget.notion?.trim();
    final initialGreeting = (notion != null && notion.isNotEmpty)
        ? '${p.welcomeGreeting}\n\nNous abordons ensemble la notion « $notion ».'
        : p.welcomeGreeting;

    _messages
      ..clear()
      ..add({
        'isMe': false,
        'text': initialGreeting,
      });

    _aiService.initPhilosopher(
      p,
      notionContext: notion,
      initialModelMessage: initialGreeting,
    );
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

  SubscriptionTier get _effectiveTier {
    if (widget.overrideTier != null) return widget.overrideTier!;
    final studentState = ref.watch(studentProvider);
    if (studentState.isAdmin) return studentState.effectiveTier;
    if (_fetchedTier != null) return _fetchedTier!;
    return studentState.tier;
  }

  void _navigateTo(String location) {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.push(location);
    }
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
    final text = MathTextFormatter.toSpeechText(_messages[index]['text'] as String);
    setState(() => _speakingMessageIndex = index);
    await _voice.speakText(text, onCompleted: () {
      if (mounted) {
        setState(() => _speakingMessageIndex = null);
      }
    });
  }

  Future<void> _sendMessage([String? presetText]) async {
    final question = (presetText ?? _messageController.text).trim();
    if (_isLoading || question.isEmpty) return;

    if (!_effectiveTier.canAccessPhilosopherChat) return;

    setState(() {
      _messages.add({'isMe': true, 'text': question});
      _isLoading = true;
    });
    if (presetText == null) {
      _messageController.clear();
    }
    _scrollToBottom();

    String reply;
    try {
      if (widget.onSendMessageOverride != null) {
        reply = await widget.onSendMessageOverride!(question);
      } else {
        reply = await _aiService.sendMessage(question);
      }
    } on AleckseException catch (e) {
      reply = e.userMessage;
    } catch (_) {
      reply =
          'Le dialogue philosophique est momentanément interrompu. Réessaie dans un instant.';
    }

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      _messages.add({'isMe': false, 'text': reply});
    });
    _scrollToBottom();

    if (!_evaAwardedThisSession) {
      _evaAwardedThisSession = true;
      try {
        ref.read(studentProvider.notifier).addCreditsEva(15);
      } catch (_) {
        // Hors ProviderScope ou test isolé
      }
      StudentActivityTraceService.record(
        eventType: 'philosophe_chat',
        discipline: 'philo',
        notionTitle: widget.notion,
        interlocutorName: _philosopher?.name,
      );
    }

    if (_autoSpeakReplies) {
      await _speakMessageAt(_messages.length - 1);
    }
  }

  void _showAuthorReferenceSheet(PhilosopherPersona p) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetCtx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  PhilosopherAvatar(philosopher: p, size: 54),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.name,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${p.dates} · ${p.era.label} · ${p.levelsBadge}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                        Text(
                          p.current.label,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: p.current.color,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                p.bio,
                style: const TextStyle(fontSize: 13.5, height: 1.45),
              ),
              const SizedBox(height: 14),
              const Text(
                'Idée maîtresse',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              const SizedBox(height: 4),
              Text(p.keyIdea, style: const TextStyle(fontSize: 13)),
              const SizedBox(height: 14),
              const Text(
                'Œuvres de référence',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              const SizedBox(height: 6),
              for (final w in p.keyWorks)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text('• $w', style: const TextStyle(fontSize: 12.5)),
                ),
              const SizedBox(height: 12),
              const Text(
                'Notions IPN associées',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final n in p.notions)
                    Chip(
                      label: Text(n, style: const TextStyle(fontSize: 11.5)),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(sheetCtx);
                    _navigateTo('/philosophes');
                  },
                  icon: const Icon(Icons.swap_horiz_rounded),
                  label: const Text('Changer de philosophe'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = _philosopher;
    final tier = _effectiveTier;
    final isUnlocked = tier.canAccessPhilosopherChat;
    final isSpeaking = _voice.isSpeaking.value;

    if (p == null) {
      return Scaffold(
        appBar: const EduAppBar(
          title: Text('Philosophe introuvable'),
          backgroundColor: AppColors.aristoteViolet,
          foregroundColor: Colors.white,
          fallbackRoute: '/philosophes',
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Ce philosophe n’est pas disponible dans le catalogue.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => _navigateTo('/philosophes'),
                  child: const Text('Retour au catalogue'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (_isCheckingTier && widget.overrideTier == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!isUnlocked) {
      return Scaffold(
        backgroundColor: AppColors.backgroundLight,
        appBar: EduAppBar(
          title: Text(p.name),
          backgroundColor: AppColors.aristoteViolet,
          foregroundColor: Colors.white,
          fallbackRoute: '/philosophes',
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PhilosopherAvatar(philosopher: p, size: 78),
                const SizedBox(height: 16),
                const Icon(Icons.lock_rounded,
                    size: 36, color: AppColors.aristoteViolet),
                const SizedBox(height: 12),
                Text(
                  'Dialogue réservé au Palier Aristote',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Passe au Palier Aristote (${MobileMoneyPaymentConfig.formatFcfa(_paymentConfig.aristotePriceFcfa)} / mois) pour dialoguer directement avec ${p.name} et les ${PhilosopherCatalogService.catalog.length - 1} autres grands auteurs du programme.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textMuted,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 22),
                ElevatedButton.icon(
                  onPressed: () =>
                      _navigateTo('/subscription?discipline=philo'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.aristoteViolet,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 14),
                  ),
                  icon: const Icon(Icons.workspace_premium_rounded),
                  label: const Text('Découvrir le Palier Aristote'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final hasUserSpoken = _messages.any((m) => m['isMe'] == true);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        backgroundColor: AppColors.aristoteViolet,
        foregroundColor: Colors.white,
        fallbackRoute: '/philosophes',
        centerTitle: false,
        title: Row(
          children: [
            PhilosopherAvatar(
              philosopher: p,
              size: 38,
              borderWidth: 1.8,
              borderColor: AppColors.secondary,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    p.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    isSpeaking
                        ? 'Parle à voix haute…'
                        : (_isLoading
                            ? 'Médite sa réponse…'
                            : '${p.dates} · ${p.current.label}'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.normal,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _autoSpeakReplies
                  ? Icons.record_voice_over_rounded
                  : Icons.voice_over_off_rounded,
            ),
            tooltip: _autoSpeakReplies
                ? 'Voix automatique activée'
                : 'Activer la voix automatique',
            onPressed: () {
              setState(() => _autoSpeakReplies = !_autoSpeakReplies);
              if (!_autoSpeakReplies && isSpeaking) {
                _voice.stop();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.menu_book_rounded),
            tooltip: 'Fiche repère de l’auteur',
            onPressed: () => _showAuthorReferenceSheet(p),
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Réinitialiser la discussion',
            onPressed: _isLoading
                ? null
                : () {
                    setState(() {
                      _initSession();
                    });
                  },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            color: p.current.color.withValues(alpha: 0.1),
            child: Row(
              children: [
                Icon(Icons.auto_awesome_rounded,
                    size: 15, color: p.current.color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Simulation IA fidèle à l’œuvre de ${p.name} · Appui méthodologique IPN',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: p.current.color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isLoading) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        PhilosopherAvatar(philosopher: p, size: 32),
                        const SizedBox(width: 10),
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${p.name} médite sa réponse…',
                            style: const TextStyle(
                              fontStyle: FontStyle.italic,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final message = _messages[index];
                final isMe = message['isMe'] as bool;
                final isThisSpeaking =
                    isSpeaking && _speakingMessageIndex == index;

                return Row(
                  mainAxisAlignment:
                      isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isMe) ...[
                      PhilosopherAvatar(
                        philosopher: p,
                        size: 34,
                        borderWidth: 1.5,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: isMe ? AppColors.aristoteViolet : Colors.white,
                          borderRadius: BorderRadius.circular(16).copyWith(
                            bottomRight:
                                isMe ? const Radius.circular(2) : null,
                            bottomLeft:
                                !isMe ? const Radius.circular(2) : null,
                          ),
                          border: isMe
                              ? null
                              : Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isMe
                                  ? (message['text'] as String)
                                  : MathTextFormatter.format(
                                      message['text'] as String,
                                    ),
                              style: TextStyle(
                                color: isMe ? Colors.white : AppColors.textDark,
                                fontSize: 14,
                                height: 1.4,
                              ),
                            ),
                            if (!isMe) ...[
                              const SizedBox(height: 6),
                              Align(
                                alignment: Alignment.centerRight,
                                child: InkWell(
                                  onTap: () => _speakMessageAt(index),
                                  borderRadius: BorderRadius.circular(10),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          isThisSpeaking
                                              ? Icons.stop_circle_rounded
                                              : Icons.volume_up_rounded,
                                          size: 15,
                                          color: isThisSpeaking
                                              ? Colors.redAccent
                                              : AppColors.aristoteViolet,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          isThisSpeaking
                                              ? 'Arrêter'
                                              : 'Écouter',
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w600,
                                            color: isThisSpeaking
                                                ? Colors.redAccent
                                                : AppColors.aristoteViolet,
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
                    ),
                  ],
                );
              },
            ),
          ),
          if (!hasUserSpoken && p.suggestedQuestions.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final suggestion in p.suggestedQuestions)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ActionChip(
                          label: Text(
                            suggestion,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textDark,
                            ),
                          ),
                          backgroundColor: Colors.white,
                          side: BorderSide(
                              color: p.current.color.withValues(alpha: 0.4)),
                          onPressed:
                              _isLoading ? null : () => _sendMessage(suggestion),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    textInputAction: TextInputAction.send,
                    style: const TextStyle(color: AppColors.textDark),
                    cursorColor: AppColors.aristoteViolet,
                    decoration: InputDecoration(
                      hintText: 'Pose ta question à ${p.name}…',
                      hintStyle: const TextStyle(color: Colors.black45),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 12),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    color: _isLoading
                        ? AppColors.aristoteViolet.withValues(alpha: 0.5)
                        : AppColors.aristoteViolet,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white),
                    onPressed: _isLoading ? null : () => _sendMessage(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
