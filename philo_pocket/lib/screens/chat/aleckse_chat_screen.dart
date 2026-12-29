import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/ai_service.dart';
import '../../core/services/tts_service.dart';
import '../../modules/payments/progressive_upgrade_modal.dart';
import '../../modules/course_supervision/course_supervision_models.dart';
import '../../core/services/myth_narrator_service.dart';
import '../../core/constants/notion_prompts.dart';
import '../../core/models/quiz_model.dart';
import '../../core/utils/math_text_formatter.dart';
import '../legal/legal_document_viewer_screen.dart';
import 'widgets/aleckse_avatar_widget.dart';
import 'widgets/aleckse_voice_button.dart';

class AleckseChatScreen extends StatefulWidget {
  final String? mode;
  final String? notion;
  final String? subject;
  final String? type;
  final String? methodologyId;
  final MythNarratorService? narratorService;
  final TtsService? ttsService;

  const AleckseChatScreen({
    super.key,
    this.mode,
    this.notion,
    this.subject,
    this.type,
    this.methodologyId,
    this.narratorService,
    this.ttsService,
  });

  @override
  State<AleckseChatScreen> createState() => _AleckseChatScreenState();
}

class _AleckseChatScreenState extends State<AleckseChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> _messages = [];
  final AiService _aiService = AiService();
  late final MythNarratorService _voice;
  late final bool _ownsVoice;
  late final TtsService _ttsService;
  late final bool _ownsTtsService;
  bool _isLoading = false;
  bool _autoSpeakReplies = false;
  bool _showAvatarBanner = true;
  bool _tdEvaAwardedThisSession = false;
  int? _speakingMessageIndex;
  int _remainingQuestions = AiService.dailyFreeQuota;
  int _dailyLimit = AiService.dailyFreeQuota;
  bool _isUnlimitedQuota = false;
  SubscriptionTier _currentTier = SubscriptionTier.gratuit;

  @override
  void initState() {
    super.initState();
    _ownsVoice = widget.narratorService == null;
    _voice = widget.narratorService ?? MythNarratorService();
    _voice.isSpeaking.addListener(_onVoiceStateChanged);
    _ownsTtsService = false;
    _ttsService = widget.ttsService ?? TtsService.shared;
    _ttsService.state.addListener(_onAudioStateChanged);
    final initialMsg = _initChat();
    _initAi(initialMsg);
    _refreshQuota();
  }

  Future<void> _refreshQuota() async {
    try {
      final snap = await AiService.getDailyQuotaSnapshot();
      if (!mounted) return;
      setState(() {
        _remainingQuestions = snap.remaining;
        _dailyLimit = snap.limit;
        _isUnlimitedQuota = snap.isUnlimited;
        _currentTier = snap.tier;
      });
    } catch (_) {}
  }

  void _onVoiceStateChanged() {
    if (!mounted) return;
    if (!_voice.isSpeaking.value && _speakingMessageIndex != null) {
      setState(() {
        _speakingMessageIndex = null;
      });
    } else {
      setState(() {});
    }
  }

  void _onAudioStateChanged() {
    if (!mounted) return;
    setState(() {});
  }

  @override
  void dispose() {
    _voice.isSpeaking.removeListener(_onVoiceStateChanged);
    _ttsService.state.removeListener(_onAudioStateChanged);
    if (_ownsTtsService) {
      _ttsService.dispose();
    } else {
      _ttsService.stop();
    }
    if (_ownsVoice) {
      _voice.dispose();
    } else {
      _voice.stop();
    }
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _stopAllAudio() async {
    await _ttsService.stop();
    await _voice.stop();
  }

  Future<void> _speakMessageAt(int index) async {
    if (index < 0 || index >= _messages.length) return;
    final rawText = _messages[index]['text'] as String? ?? '';
    final speechText = MathTextFormatter.toSpeechText(rawText);
    if (speechText.trim().isEmpty) return;

    if (_voice.isSpeaking.value && _speakingMessageIndex == index) {
      await _voice.stop();
      return;
    }

    await _voice.stop();
    if (!mounted) return;
    setState(() {
      _speakingMessageIndex = index;
    });

    await _ttsService.toggleSpeak(
      speechText,
      onFallbackToDeviceTts: (normalizedText) async {
        if (!mounted) return;
        setState(() {
          _speakingMessageIndex = index;
        });
        await _voice.speakText(normalizedText, onCompleted: () {
          if (mounted) {
            setState(() {
              _speakingMessageIndex = null;
            });
          }
        });
      },
      onError: (msg) {
        if (!mounted) return;
        ScaffoldMessenger.maybeOf(context)
          ?..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(msg, style: const TextStyle(fontSize: 13)),
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 3),
            ),
          );
      },
    );
  }

  int? _lastAleckseMessageIndex() {
    for (int i = _messages.length - 1; i >= 0; i--) {
      if (_messages[i]['isMe'] == false) return i;
    }
    return null;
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

  Future<void> _initAi(String initialMessage) async {
    String? extraContext = widget.subject;
    
    if (widget.notion != null) {
      final notionContext = NotionPrompts.getPromptForNotion(widget.notion);
      extraContext = (extraContext == null) 
          ? "NOTION ABORDÉE : ${widget.notion}\nCONSIGNES SPÉCIFIQUES : $notionContext"
          : "$extraContext\n\nNOTION ABORDÉE : ${widget.notion}\nCONSIGNES SPÉCIFIQUES : $notionContext";
    }

    if (widget.mode == 'library') {
      extraContext =
          "RESSOURCE DOCUMENTAIRE CONSULTÉE : ${widget.notion}\nDISCIPLINE : ${widget.subject}\nRÔLE PÉDAGOGIQUE : Tu es Aleckse, la professeure virtuelle connectée à la Bibliothèque du Savoir d'EduPocket. Aide l'élève ou le collègue enseignant en t'appuyant avec exactitude sur les définitions et terminologies normalisées de ce dictionnaire/ouvrage.\n\n$extraContext";
    }

    if (widget.mode == 'td') {
      extraContext =
          "Exercice de type ${widget.type}. Le sujet est : ${widget.subject}\n\n$extraContext";
    } else if (widget.mode == 'mythe') {
      extraContext =
          "MODE MYTHE 3D IMMERSIF : L'élève explore le mythe « ${widget.subject ?? ''} » lié à la notion « ${widget.notion ?? ''} ». Aide-le à décrypter les symboles du récit et à les relier aux concepts philosophiques du Baccalauréat.\n\n${extraContext ?? ''}";
    } else if (widget.mode == 'projet') {
      extraContext =
          "MODE LABO PHILO-SCIENCES : L'élève travaille sur le projet scientifique « ${widget.subject ?? ''} » matérialisant la notion « ${widget.notion ?? ''} ». Aide-le à relier l'observation expérimentale à la problématique philosophique et aux auteurs du programme.\n\n${extraContext ?? ''}";
    } else if (widget.mode == 'bac_blanc') {
      extraContext =
          "MODE BAC BLANC CORRIGÉ (FORFAIT SÉPARÉ PASS BAC BLANC) : L'élève prépare l'épreuve de philosophie (${widget.subject ?? 'Baccalauréat gabonais'}) selon les critères officiels de l'IPN Gabon. Propose-lui un sujet type Bac conforme (dissertation ou commentaire de texte philosophique) ou corrige sa copie en évaluant problématisation, plan dialectique, mobilisation rigoureuse des auteurs, clarté de la langue, avec une note indicative sur 20 et des axes de progrès précis.\n\n${extraContext ?? ''}";
    }

    try {
      final effectiveDiscipline = (widget.mode == 'td' ||
              widget.mode == 'mythe' ||
              widget.mode == 'projet' ||
              widget.mode == 'bac_blanc')
          ? 'philo'
          : QuizModelService.inferDiscipline(
              widget.notion ?? widget.subject,
              explicitDiscipline: widget.subject,
            );
      final firstNameForAleckse = _resolveFirstNameForAleckse();
      final supervisorCtx = _resolveSupervisorContextForAleckse();
      await _aiService.init(
        widget.methodologyId,
        extraContext,
        initialModelMessage: initialMessage,
        discipline: effectiveDiscipline,
        studentFirstName: firstNameForAleckse,
        supervisorRoleLabel: supervisorCtx?.role.shortLabel,
        supervisorName: supervisorCtx?.name,
        courseId: widget.notion,
        courseTitle: widget.notion ?? widget.subject,
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _messages.add({
            'isMe': false,
            'text': "Erreur lors de l'initialisation de mon cerveau: $e",
          });
        });
      }
    }
  }

  String? _resolveFirstNameForAleckse() {
    try {
      final studentState =
          ProviderScope.containerOf(context, listen: false).read(studentProvider);
      return studentState.hasCustomFirstName
          ? studentState.publicFirstName
          : null;
    } catch (_) {
      return null;
    }
  }

  /// Retourne le rôle et le nom du superviseur lorsque l'utilisateur connecté
  /// est un `IP`, `DPF principal` ou `DPFA` (hors modes d'entraînement élève).
  ({SupervisionRole role, String name})? _resolveSupervisorContextForAleckse() {
    if (widget.mode == 'td' ||
        widget.mode == 'mythe' ||
        widget.mode == 'projet' ||
        widget.mode == 'bac_blanc') {
      return null;
    }
    try {
      final studentState =
          ProviderScope.containerOf(context, listen: false).read(studentProvider);
      final role = SupervisionRole.fromStudentState(studentState);
      if (role == SupervisionRole.ip ||
          role == SupervisionRole.dpfPrincipal ||
          role == SupervisionRole.dpfa) {
        return (
          role: role!,
          name: SupervisionRole.resolveUserName(studentState, role),
        );
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  String _initChat() {
    final supCtx = _resolveSupervisorContextForAleckse();
    if (supCtx != null) {
      final courseLabel = (widget.notion != null && widget.notion!.trim().isNotEmpty)
          ? ' sur le cours « ${widget.notion} »'
          : '';
      final supGreeting =
          'Bonjour ${supCtx.name} (${supCtx.role.shortLabel}). Je suis Aleckse, à votre disposition en Mode Supervision pédagogique$courseLabel.\n\n'
          'Partagez vos observations ou ouvrez le panneau « Mode Supervision Aleckse » directement sur la page d\'un cours pour appliquer des corrections avec aperçu Avant / Après et rapport automatique.';
      _messages.add({
        'isMe': false,
        'text': supGreeting,
      });
      return supGreeting;
    }

    final firstName = _resolveFirstNameForAleckse();
    final greetingName = firstName != null ? ' $firstName' : '';
    String firstMessage;
    if (widget.mode == 'library' && widget.notion != null) {
      firstMessage =
          "Bonjour$greetingName ! Je suis Aleckse, ta tutrice virtuelle EduPocket. Tu consultes actuellement la ressource :\n\n📚 \"${widget.notion}\" (${widget.subject ?? 'Discipline'})\n\nQuelle définition ou quel concept souhaites-tu que je t'explique ?";
    } else if (widget.mode == 'td' && widget.subject != null) {
      firstMessage =
          'Excellent choix ! Nous allons traiter ce ${widget.type ?? 'sujet'} :\n\n"${widget.subject}"\n\nJe vais t\'aider pas à pas. Pour commencer, propose-moi une idée pour aborder cet exercice.';
    } else if (widget.mode == 'mythe' && widget.subject != null) {
      firstMessage =
          'Bienvenue dans le Théâtre des Mythes 3D ! Nous explorons « ${widget.subject} »${widget.notion != null ? ' pour la notion « ${widget.notion} »' : ''}.\n\nQuel symbole ou quel acte du récit souhaites-tu approfondir ensemble ?';
    } else if (widget.mode == 'projet' && widget.subject != null) {
      firstMessage =
          'Bienvenue au Labo Philo-Sciences ! Nous travaillons sur le projet « ${widget.subject} »${widget.notion != null ? ' (notion : ${widget.notion})' : ''}.\n\nPartage-moi tes observations expérimentales ou demande-moi comment les mobiliser dans une dissertation !';
    } else if (widget.mode == 'bac_blanc') {
      firstMessage =
          'Bienvenue au Bac blanc corrigé par ALECKSE (Pass Bac Blanc séparé) !\n\nChoisis ton épreuve (${widget.subject ?? 'Philosophie'}) : veux-tu traiter une **Dissertation**, un **Commentaire de texte**, ou me coller ton devoir pour recevoir une correction détaillée notée sur 20 selon la grille IPN ?';
    } else if (widget.notion != null && widget.notion!.isNotEmpty) {
      firstMessage =
          'Bonjour$greetingName ! Je suis Aleckse, ta tutrice EduPocket. Pose-moi une question sur le chapitre "${widget.notion}" ou sur une méthode !';
    } else {
      firstMessage =
          'Bonjour$greetingName ! Je suis Aleckse, ton assistante IA pédagogique sur EduPocket Gabon. Sur quel cours, quelle notion ou quelle méthode souhaites-tu travailler aujourd\'hui ?';
    }

    _messages.add({
      'isMe': false,
      'text': firstMessage,
    });

    return firstMessage;
  }

  Future<void> _sendMessage() async {
    final question = _messageController.text.trim();
    if (_isLoading || question.isEmpty) return;

    setState(() {
      _messages.add({
        'isMe': true,
        'text': question,
      });
      _isLoading = true;
    });
    _scrollToBottom();

    _messageController.clear();

    String reply;
    bool quotaReached = false;
    try {
      reply = await _aiService.sendMessage(question);
    } on AleckseException catch (e) {
      reply = e.userMessage;
      quotaReached = e.isQuotaExceeded;
    } catch (e) {
      debugPrint('ALECKSE chat error: $e');
      reply =
          "ALECKSE est momentanément indisponible. Réessaie dans quelques instants.";
    }

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      _messages.add({
        'isMe': false,
        'text': reply,
      });
    });
    _scrollToBottom();
    await _refreshQuota();
    if (!mounted) return;

    if (quotaReached && !_isUnlimitedQuota) {
      await showProgressiveUpgradeModal(
        context,
        currentTier: _currentTier,
        hasFullAccess: _isUnlimitedQuota,
        limitReason: _currentTier == SubscriptionTier.gratuit
            ? 'Tu as utilisé tes 5 questions gratuites de compréhension aujourd\'hui.'
            : 'Tu as atteint ton quota journalier Platon pour aujourd\'hui.',
        onUpgraded: _refreshQuota,
      );
      if (!mounted) return;
    }

    if (widget.mode == 'td') {
      try {
        final notifier = ProviderScope.containerOf(context, listen: false)
            .read(studentProvider.notifier);
        notifier.recordDailyEffort(DailyEffortTask.tdPrep);
        if (!_tdEvaAwardedThisSession) {
          _tdEvaAwardedThisSession = true;
          notifier.addCreditsEva(20);
        }
      } catch (_) {
        // Hors ProviderScope dans les tests isolés
      }
    }

    if (_autoSpeakReplies) {
      await _speakMessageAt(_messages.length - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg =
        isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final appBarBg = isDark ? AppColors.surfaceDark : AppColors.backgroundLight;
    final primaryTextColor = isDark ? AppColors.textLight : AppColors.textDark;
    final mutedTextColor = isDark ? Colors.white70 : AppColors.textMuted;
    final accentTextColor = isDark ? AppColors.goldSoft : AppColors.primary;
    final assistantBubbleBg =
        isDark ? AppColors.surfaceDark : Colors.grey.shade200;
    final inputBarBg = isDark ? AppColors.surfaceDark : Colors.white;
    final inputFillColor =
        isDark ? AppColors.backgroundDark : Colors.grey.shade100;
    final codeBg = isDark ? AppColors.backgroundDark : Colors.grey.shade100;

    final ttsState = _ttsService.state.value;
    final isSpeaking = _voice.isSpeaking.value || ttsState.isPlaying;
    final isAudioLoading = ttsState.isLoading;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: EduAppBar(
        fallbackRoute: '/hub?view=disciplines',
        centerTitle: false,
        title: Row(
          children: [
            const AleckseMiniAvatar(size: 38, borderWidth: 1.8),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Aleckse',
                    style: TextStyle(fontSize: 16, color: primaryTextColor),
                  ),
                  Text(
                    isSpeaking
                        ? 'Parle à voix haute…'
                        : (_isLoading
                            ? 'Réfléchit…'
                            : (widget.mode == 'td'
                                ? 'Entraînement TD'
                                : 'Assistante IA · Professeure Virtuelle')),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.normal,
                      color: mutedTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: appBarBg,
        foregroundColor: primaryTextColor,
        breadcrumbDark: isDark,
        elevation: 1,
        actions: [
          IconButton(
            icon: Icon(
              _autoSpeakReplies
                  ? Icons.record_voice_over_rounded
                  : Icons.voice_over_off_rounded,
              color: _autoSpeakReplies ? accentTextColor : mutedTextColor,
            ),
            tooltip: _autoSpeakReplies
                ? 'Voix automatique activée'
                : 'Activer la voix automatique',
            onPressed: () {
              setState(() {
                _autoSpeakReplies = !_autoSpeakReplies;
              });
              if (!_autoSpeakReplies && isSpeaking) {
                _stopAllAudio();
              }
            },
          ),
          IconButton(
            icon: Icon(
              _showAvatarBanner
                  ? Icons.expand_less_rounded
                  : Icons.person_pin_rounded,
              color: accentTextColor,
            ),
            tooltip: _showAvatarBanner
                ? 'Réduire le portrait d’Aleckse'
                : 'Afficher le portrait d’Aleckse',
            onPressed: () {
              setState(() {
                _showAvatarBanner = !_showAvatarBanner;
              });
            },
          ),
          if (widget.mode == 'td' && widget.methodologyId != null)
            IconButton(
              icon: const Icon(Icons.menu_book_rounded),
              tooltip: 'Voir la méthodologie officielle IPN',
              onPressed: () {
                LegalDocumentViewerScreen.show(
                  context,
                  title: 'Méthodologie Officielle IPN',
                  assetPath: 'assets/methodologie/${widget.methodologyId}',
                );
              },
            ),
        ],
      ),
      body: Column(
        children: [
          if (_showAvatarBanner)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withValues(alpha: 0.08),
                    AppColors.secondary.withValues(alpha: 0.14),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.secondary.withValues(alpha: 0.35),
                  ),
                ),
              ),
              child: Row(
                children: [
                  AleckseAvatarWidget(
                    size: 68,
                    isSpeaking: isSpeaking,
                    isThinking: _isLoading,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isSpeaking
                              ? 'Aleckse vous répond à voix haute'
                              : (_isLoading
                                  ? 'Aleckse prépare sa réponse…'
                                  : 'Aleckse · Votre Professeure Virtuelle'),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                            color: accentTextColor,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Ensemble, cultivons la pensée !',
                          style: TextStyle(
                            fontSize: 12,
                            fontStyle: FontStyle.italic,
                            color: mutedTextColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 1.5),
                              child: Icon(
                                Icons.info_outline_rounded,
                                size: 13,
                                color: accentTextColor.withValues(alpha: 0.85),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                'Assistante IA pédagogique · Vérifie toujours les notions clés dans ton cours officiel IPN.',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: primaryTextColor.withValues(alpha: 0.78),
                                  height: 1.25,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            InkWell(
                              onTap: () {
                                if (isSpeaking || isAudioLoading) {
                                  _stopAllAudio();
                                } else {
                                  final lastIdx = _lastAleckseMessageIndex();
                                  if (lastIdx != null) {
                                    _speakMessageAt(lastIdx);
                                  }
                                }
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isSpeaking
                                      ? Colors.redAccent
                                      : AppColors.primary,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (isAudioLoading)
                                      const SizedBox(
                                        width: 13,
                                        height: 13,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.white),
                                        ),
                                      )
                                    else
                                      Icon(
                                        isSpeaking
                                            ? Icons.stop_rounded
                                            : Icons.volume_up_rounded,
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                    const SizedBox(width: 5),
                                    Text(
                                      isAudioLoading
                                          ? 'Chargement…'
                                          : (isSpeaking
                                              ? 'Arrêter'
                                              : 'Écouter Aleckse'),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: accentTextColor,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          "Aleckse réfléchit...",
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: primaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final message = _messages[index];
                final isMe = message['isMe'] as bool;
                final rawMessageText = message['text'] as String? ?? '';
                final messageText = rawMessageText.trim().isEmpty
                    ? 'Réponse indisponible. Reformule ta question.'
                    : rawMessageText;
                final speechText = MathTextFormatter.toSpeechText(messageText);
                final isThisDeviceSpeaking =
                    _voice.isSpeaking.value && _speakingMessageIndex == index;
                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isMe
                          ? (isDark ? AppColors.primaryLight : AppColors.primary)
                          : assistantBubbleBg,
                      border: isDark
                          ? Border.all(
                              color: Colors.white
                                  .withValues(alpha: isMe ? 0.18 : 0.14),
                            )
                          : null,
                      borderRadius: BorderRadius.circular(16).copyWith(
                        bottomRight: isMe ? const Radius.circular(0) : null,
                        bottomLeft: !isMe ? const Radius.circular(0) : null,
                      ),
                    ),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.78,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isMe)
                          Text(
                            messageText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              height: 1.45,
                            ),
                          )
                        else
                          MarkdownBody(
                            data: MathTextFormatter.format(messageText),
                            selectable: true,
                            styleSheet:
                                MarkdownStyleSheet.fromTheme(Theme.of(context))
                                    .copyWith(
                              p: TextStyle(
                                color: primaryTextColor,
                                fontSize: 14,
                                height: 1.45,
                              ),
                              h1: TextStyle(
                                color: primaryTextColor,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              h2: TextStyle(
                                color: primaryTextColor,
                                fontSize: 16.5,
                                fontWeight: FontWeight.bold,
                              ),
                              h3: TextStyle(
                                color: primaryTextColor,
                                fontSize: 15.5,
                                fontWeight: FontWeight.bold,
                              ),
                              h4: TextStyle(
                                color: primaryTextColor,
                                fontSize: 14.5,
                                fontWeight: FontWeight.bold,
                              ),
                              h5: TextStyle(
                                color: primaryTextColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              h6: TextStyle(
                                color: primaryTextColor,
                                fontSize: 13.5,
                                fontWeight: FontWeight.bold,
                              ),
                              strong: TextStyle(
                                color: primaryTextColor,
                                fontWeight: FontWeight.bold,
                              ),
                              em: TextStyle(
                                color: primaryTextColor,
                                fontStyle: FontStyle.italic,
                              ),
                              del: TextStyle(
                                color: mutedTextColor,
                                decoration: TextDecoration.lineThrough,
                              ),
                              a: TextStyle(
                                color: accentTextColor,
                                decoration: TextDecoration.underline,
                              ),
                              listBullet: TextStyle(
                                color: primaryTextColor,
                              ),
                              blockquote: TextStyle(
                                color: primaryTextColor.withValues(alpha: 0.9),
                                fontStyle: FontStyle.italic,
                              ),
                              blockquoteDecoration: BoxDecoration(
                                color: accentTextColor.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(8),
                                border: Border(
                                  left: BorderSide(
                                    color: accentTextColor,
                                    width: 3,
                                  ),
                                ),
                              ),
                              code: TextStyle(
                                color: accentTextColor,
                                backgroundColor: codeBg,
                                fontFamily: 'monospace',
                              ),
                              codeblockDecoration: BoxDecoration(
                                color: codeBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              tableHead: TextStyle(
                                color: primaryTextColor,
                                fontWeight: FontWeight.bold,
                              ),
                              tableBody: TextStyle(
                                color: primaryTextColor,
                              ),
                              tableBorder: TableBorder.all(
                                color: primaryTextColor.withValues(alpha: 0.2),
                              ),
                              horizontalRuleDecoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(
                                    color:
                                        primaryTextColor.withValues(alpha: 0.2),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        if (!isMe) ...[
                          const SizedBox(height: 6),
                          Align(
                            alignment: Alignment.centerRight,
                            child: isThisDeviceSpeaking
                                ? InkWell(
                                    onTap: () => _speakMessageAt(index),
                                    borderRadius: BorderRadius.circular(10),
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.stop_circle_rounded,
                                            size: 15,
                                            color: Colors.redAccent,
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            'Arrêter',
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.redAccent,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : AleckseVoiceButton.optional(
                                    text: speechText,
                                    ttsService: _ttsService,
                                    color: accentTextColor,
                                    onBeforePlay: () {
                                      _voice.stop();
                                    },
                                    onFallbackToDeviceTts: (normalized) async {
                                      if (!mounted) return;
                                      setState(() {
                                        _speakingMessageIndex = index;
                                      });
                                      await _voice.speakText(
                                        normalized,
                                        onCompleted: () {
                                          if (mounted) {
                                            setState(() {
                                              _speakingMessageIndex = null;
                                            });
                                          }
                                        },
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            decoration: BoxDecoration(
              color: inputBarBg,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(
                        _isUnlimitedQuota
                            ? Icons.all_inclusive_rounded
                            : (_remainingQuestions == 0
                                ? Icons.lock_clock_rounded
                                : Icons.school_outlined),
                        size: 14,
                        color: _remainingQuestions == 0 && !_isUnlimitedQuota
                            ? (isDark
                                ? Colors.orange.shade300
                                : Colors.deepOrange)
                            : accentTextColor,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          _isUnlimitedQuota
                              ? 'Mode Super Admin — Questions illimitées (cours EduPocket & classe IPN)'
                              : _dailyLimit == AiService.dailyFreeQuota
                                  ? '$_remainingQuestions/5 questions de compréhension restantes aujourd\'hui • Cours app & classe (IPN)'
                                  : '$_remainingQuestions/$_dailyLimit questions restantes aujourd\'hui • Cours app & classe (IPN)',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: _remainingQuestions == 0 && !_isUnlimitedQuota
                                ? (isDark
                                    ? Colors.orange.shade300
                                    : Colors.deepOrange.shade700)
                                : mutedTextColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        textInputAction: TextInputAction.send,
                        style: TextStyle(color: primaryTextColor),
                        cursorColor: accentTextColor,
                        decoration: InputDecoration(
                          hintText: 'Pose une question sur ton cours (app ou classe)...',
                          hintStyle: TextStyle(
                            color: isDark ? Colors.white54 : Colors.black45,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: inputFillColor,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: _isLoading
                            ? AppColors.accent.withValues(alpha: 0.5)
                            : AppColors.accent,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.send_rounded, color: Colors.white),
                        onPressed: _isLoading ? null : _sendMessage,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
