import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/academic_progression.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/ai_service.dart';
import '../../core/utils/math_text_formatter.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';

class RituelDuSoirScreen extends ConsumerStatefulWidget {
  static const int maxSessionSeconds = 7 * 60;

  const RituelDuSoirScreen({super.key});

  @override
  ConsumerState<RituelDuSoirScreen> createState() => _RituelDuSoirScreenState();
}

class _RituelDuSoirScreenState extends ConsumerState<RituelDuSoirScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final AiService _aiService = AiService();

  // Liste des messages du chat
  final List<Map<String, dynamic>> _messages = [];
  bool _isLoading = false;
  bool _isFinished = false;
  Timer? _sessionTimer;
  int _remainingSeconds = RituelDuSoirScreen.maxSessionSeconds;
  bool _oneMinuteWarningSent = false;

  // État didactique de la session
  // 0: Accueil & Saisie des matières du jour
  // 1: Débriefing dynamique matière par matière (1 à N)
  // 2: Demande des matières et chapitres de demain
  // 3: Coup d'avance & Clôture avec Fiche Cahier EduPocket
  int _currentStep = 0;

  // Matières identifiées pour aujourd'hui
  List<String> _matieresAujourdhui = [];
  int _currentMatiereIndex = 0;


  // Notes compilées pour le Cahier EduPocket physique
  final List<Map<String, String>> _notesCahier = [];

  // Suggestions rapides pour la sélection des matières
  final List<String> _commonSubjects = [
    'Maths',
    'Physique-Chimie',
    'Français',
    'SVT',
    'Histoire-Géo',
    'Philosophie',
    'Anglais',
    'SES',
  ];
  final Set<String> _selectedChips = {};

  @override
  void initState() {
    super.initState();
    _startRituel();
    _startSessionTimer();
  }

  @override
  void dispose() {
    _sessionTimer?.cancel();
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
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
                '⏱️ **Dernière minute !** La Synthèse Révision est limitée à 7 minutes maximum pour te laisser te reposer. Bouclons rapidement ton coup d\'avance pour demain !',
          });
        });
        _scrollToBottom();
      }
    });
  }

  Future<void> _finishByTimeLimit() async {
    if (_isFinished || !mounted) return;
    final hasParticipated = _currentStep >= 1 || _notesCahier.isNotEmpty;
    setState(() {
      _remainingSeconds = 0;
      _isFinished = true;
      _messages.add({
        'isMe': false,
        'text': hasParticipated
            ? '⏱️ **Temps écoulé (7 minutes max atteintes) !**\n'
                'Bravo pour ta synthèse : ta journée est validée et ton Cahier EduPocket est prêt. File te reposer !'
            : '⏱️ **Temps écoulé (7 minutes max atteintes) !**\n'
                'La séance est close pour préserver ton temps de repos. Reviens demain pour un résumé rapide !',
      });
    });
    _scrollToBottom();

    if (hasParticipated) {
      final notifier = ref.read(studentProvider.notifier);
      await notifier.addCreditsEva(50);
      await notifier.recordDailyEffort(DailyEffortTask.synthesisOrAleckse);
    }
  }

  String _formatRemainingTime() {
    final mins = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _startRituel() {
    final student = ref.read(studentProvider);
    final prenom = student.userName.isNotEmpty && student.userName != 'Élève'
        ? student.userName
        : 'champion';

    _messages.add({
      'isMe': false,
      'text':
          "Bonsoir $prenom ! 🌙 C'est l'heure de ton **Rituel du Soir EduPocket** (7 minutes maximum).\n\n"
          "Pour préparer ton **Cahier EduPocket** et impressionner tes profs demain, dis-moi :\n"
          "👉 **Quelles sont les matières que tu as eues aujourd'hui en classe ?**",
    });

    _initAiTutor();
  }

  Future<void> _initAiTutor() async {
    final student = ref.read(studentProvider);
    await _aiService.initRituelSoir(
      studentNiveau: student.niveau,
      studentSerie: student.serie,
      initialModelMessage: _messages.first['text'],
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // Envoi d'un message par l'élève
  Future<void> _handleUserSubmit([String? textOverride]) async {
    final text = (textOverride ?? _inputController.text).trim();
    if (text.isEmpty || _isLoading) return;

    _inputController.clear();
    setState(() {
      _messages.add({'isMe': true, 'text': text});
      _isLoading = true;
    });
    _scrollToBottom();

    // Machine d'état du Rituel du Soir
    if (_currentStep == 0) {
      await _processStep0Matieres(text);
    } else if (_currentStep == 1) {
      await _processStep1DebriefMatiere(text);
    } else if (_currentStep == 2) {
      await _processStep2AnticipationDemain(text);
    } else {
      // Échanges complémentaires ou questions libres
      await _sendFreeAiMessage(text);
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  // ÉTAPE 0 : Identification et décompte des matières du jour
  Future<void> _processStep0Matieres(String userText) async {
    // Si l'élève a utilisé les chips ou a tapé du texte
    final Set<String> detected = Set.from(_selectedChips);

    if (detected.isEmpty) {
      // Détection par mots-clés dans la saisie libre
      for (final s in _commonSubjects) {
        if (userText.toLowerCase().contains(s.toLowerCase().substring(0, 4))) {
          detected.add(s);
        }
      }
    }

    if (detected.isEmpty) {
      // Découpage simple par virgule ou "et"
      final parts = userText
          .replaceAll(' et ', ',')
          .split(RegExp(r'[,;]'))
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
      detected.addAll(parts);
    }

    _matieresAujourdhui = detected.toList();
    if (_matieresAujourdhui.isEmpty) {
      _matieresAujourdhui = ['Physique-Chimie', 'Mathématiques'];
    }

    _currentStep = 1;
    _currentMatiereIndex = 0;

    final n = _matieresAujourdhui.length;
    final premiereMatiere = _matieresAujourdhui[0];

    final reply = "C'est noté ! Tu as eu **$n matière${n > 1 ? 's' : ''}** aujourd'hui : "
        "${_matieresAujourdhui.join(', ')}.\n\n"
        "Passons-les en revue l'une après l'autre très rapidement (1 minute par cours) !\n\n"
        "📘 **Matière 1/$n : $premiereMatiere**\n"
        "En 1 ou 2 phrases très simples : **qu'as-tu retenu d'important aujourd'hui**, ou quelle formule/notion avez-vous vue ?";

    _messages.add({'isMe': false, 'text': reply});
  }

  // ÉTAPE 1 : Débriefing dynamique pour chaque matière (1 à N)
  Future<void> _processStep1DebriefMatiere(String eleveResponse) async {
    final matiereEnCours = _matieresAujourdhui[_currentMatiereIndex];
    final total = _matieresAujourdhui.length;

    // Appel IA pour formuler la synthèse choc pour le cahier
    String prompt = "L'élève débriefe son cours de $matiereEnCours. "
        "Voici ce qu'il a retenu : \"$eleveResponse\". "
        "1. Félicite-le brièvement. "
        "2. Formule explicitement la ligne clé exacte qu'il doit recopier dans son Cahier EduPocket avec la balise : "
        "'✍️ **À noter dans ton Cahier EduPocket ($matiereEnCours) :** [définition, formule ou règle clé concise]'. "
        "Ne sois pas trop long (max 3-4 lignes).";

    String? aiReply;
    try {
      aiReply = await _aiService.sendMessage(prompt);
    } catch (_) {}

    aiReply ??= "Très bien résumé ! C'est exactement le cœur de la leçon.\n\n"
        "✍️ **À noter dans ton Cahier EduPocket ($matiereEnCours) :**\n"
        "• Notion vue : $eleveResponse\n"
        "• Règle clé à ressortir au prof : Définition fondamentale et application directe en classe.";

    // Enregistrer la note pour le Cahier
    _notesCahier.add({
      'matiere': matiereEnCours,
      'type': 'Hier',
      'note': eleveResponse,
    });

    _currentMatiereIndex++;

    if (_currentMatiereIndex < total) {
      // Passer à la matière suivante
      final prochaineMatiere = _matieresAujourdhui[_currentMatiereIndex];
      final stepStr = "📘 **Matière ${_currentMatiereIndex + 1}/$total : $prochaineMatiere**\n"
          "Qu'avez-vous abordé ou quelle règle as-tu retenue dans ce cours ?";

      _messages.add({
        'isMe': false,
        'text': "$aiReply\n\n---\n\n$stepStr",
      });
    } else {
      // Toutes les matières du jour sont traitées -> Passer à demain
      _currentStep = 2;
      final transition = "$aiReply\n\n---\n\n"
          "🎉 **Superbe travail !** Toutes tes leçons du jour sont fixées dans ta mémoire et dans ton cahier.\n\n"
          "🚀 Maintenant, prenons notre **Coup d'Avance** pour demain :\n"
          "**Quelles matières as-tu au programme demain, et quels chapitres ou leçons prévoyez-vous d'aborder ?**";

      _messages.add({'isMe': false, 'text': transition});
    }
  }

  // ÉTAPE 2 : Anticipation du lendemain & Coup d'Avance
  Future<void> _processStep2AnticipationDemain(String eleveResponse) async {
    _currentStep = 3;
    _isFinished = true;
    _sessionTimer?.cancel();

    String prompt = "L'élève prépare ses cours de demain : \"$eleveResponse\". "
        "Donne-lui un 'Coup d'Avance Secret' : la formule maîtresse, la question piège d'ouverture ou l'énigme que l'enseignant va poser en début de séance pour qu'il soit le premier à lever la main. "
        "Donne explicitement la note à inscrire dans son Cahier EduPocket avec la balise : "
        "'🚀 **Mon Coup d'Avance pour demain :** [formule ou réponse clé]'. "
        "Félicite-le chaleureusement et rappelle-lui qu'il vient de débloquer +50 Crédits EVA !";

    String? aiReply;
    try {
      aiReply = await _aiService.sendMessage(prompt);
    } catch (_) {}

    aiReply ??= "Parfait ! Voici ton arme secrète pour demain :\n\n"
        "🚀 **Mon Coup d'Avance pour demain ($eleveResponse) :**\n"
        "• Question probable du prof : « Qui peut me rappeler l'objectif de ce chapitre ? »\n"
        "• Ta réponse prête : « C'est l'application directe des lois fondamentales vues au cours précédent. »\n\n"
        "✍️ Note cette réponse dans ton Cahier EduPocket ! Dès que le prof pose la question d'amorce, lève la main !";

    _notesCahier.add({
      'matiere': 'Demain',
      'type': 'Demain',
      'note': eleveResponse,
    });

    // Attribution automatique des Crédits EVA + validation tâche synthèse/bilan
    await ref.read(studentProvider.notifier).addCreditsEva(50);
    await ref
        .read(studentProvider.notifier)
        .recordDailyEffort(DailyEffortTask.synthesisOrAleckse);

    _messages.add({
      'isMe': false,
      'text': "$aiReply\n\n"
          "🏆 **+50 Crédits EVA ajoutés à ton statut !**\n"
          "Ton Cahier EduPocket est fin prêt. Tu as maintenant toutes les cartes en main pour dominer les débats en classe demain !",
    });

    _showCelebrationDialog();
  }

  Future<void> _sendFreeAiMessage(String text) async {
    try {
      final reply = await _aiService.sendMessage(text);
      _messages.add({'isMe': false, 'text': reply});
    } on AleckseException catch (e) {
      _messages.add({'isMe': false, 'text': e.userMessage});
    } catch (e) {
      _messages.add({
        'isMe': false,
        'text': "Je suis avec toi ! Garde bien ces notes précieuses dans ton Cahier EduPocket.",
      });
    }
  }

  // Modale de célébration EVA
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
              child: const Icon(Icons.workspace_premium, size: 48, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              'Rituel du Soir Validé ! 🎉',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              '+50 Crédits EVA',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Color(0xFF6A4C93),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Ton Cahier EduPocket est prêt pour demain. Recopie ces quelques lignes dans ton cahier physique pour être la star du cours !',
              style: TextStyle(fontSize: 14, color: AppColors.textMuted, height: 1.4),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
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
                  padding: const EdgeInsets.symmetric(vertical: 14),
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

  // Fiche du Cahier EduPocket (recopiable)
  void _openCahierBottomSheet() {
    final now = DateTime.now();
    final dateStr = "${now.day}/${now.month}/${now.year}";

    final StringBuffer buffer = StringBuffer();
    buffer.writeln("📓 CAHIER EDUPOCKET — RITUEL DU SOIR ($dateStr)");
    buffer.writeln("========================================");
    buffer.writeln("\n📌 1. CE QU'ON A VU AUJOURD'HUI :");
    for (final note in _notesCahier.where((n) => n['type'] == 'Hier')) {
      buffer.writeln("• [${note['matiere']}] : ${note['note']}");
    }
    buffer.writeln("\n🚀 2. MON COUP D'AVANCE POUR DEMAIN :");
    for (final note in _notesCahier.where((n) => n['type'] == 'Demain')) {
      buffer.writeln("• ${note['note']}");
    }
    buffer.writeln("\n========================================");
    buffer.writeln("Objectif : Lever la main dès la première minute du cours !");

    final ficheText = buffer.toString();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.edit_note, color: Color(0xFF6A4C93), size: 28),
                    SizedBox(width: 10),
                    Text(
                      'Mon Cahier EduPocket',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Voici la synthèse exacte à recopier dans ton cahier pour demain :',
              style: TextStyle(fontSize: 13, color: AppColors.textMuted),
            ),
            const SizedBox(height: 16),
            Container(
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
                  fontFamily: 'monospace',
                  fontSize: 13,
                  height: 1.4,
                  color: Color(0xFF1E293B),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: ficheText));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('📋 Synthèse copiée dans le presse-papier !'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B4D3E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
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
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Bleu nuit premium
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🌙 Le Rituel du Soir',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              'Cahier EduPocket • 7 min max',
              style: TextStyle(fontSize: 12, color: Colors.amber.shade300),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8, top: 10, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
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
                  size: 14,
                  color: _remainingSeconds <= 60
                      ? Colors.redAccent.shade100
                      : Colors.white,
                ),
                const SizedBox(width: 4),
                Text(
                  _formatRemainingTime(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: _remainingSeconds <= 60
                        ? Colors.redAccent.shade100
                        : Colors.white,
                  ),
                ),
              ],
            ),
          ),
          // Badge Crédits EVA
          Container(
            margin: const EdgeInsets.only(right: 12, top: 10, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.6)),
            ),
            child: Row(
              children: [
                const Icon(Icons.stars, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  '${student.creditsEva} EVA',
                  style: const TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Barre de progression didactique
            _buildStepIndicator(),

            // Liste des messages
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  final isMe = msg['isMe'] == true;
                  return _buildMessageBubble(msg['text'] as String, isMe);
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
                    Text(
                      'ALECKSE prépare ta fiche...',
                      style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                    ),
                  ],
                ),
              ),

            // Chips de matières rapides (affichés uniquement à l'étape 0)
            if (_currentStep == 0) _buildSubjectChips(),

            // Barre de saisie
            _buildInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: const Color(0xFF1E293B),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _stepChip('1. Matières', _currentStep == 0),
          const Icon(Icons.chevron_right, color: Colors.white24, size: 18),
          _stepChip(
            _matieresAujourdhui.isNotEmpty
                ? '2. ${_matieresAujourdhui.length} cours'
                : '2. Débrief',
            _currentStep == 1,
          ),
          const Icon(Icons.chevron_right, color: Colors.white24, size: 18),
          _stepChip('3. Demain', _currentStep == 2),
          const Icon(Icons.chevron_right, color: Colors.white24, size: 18),
          _stepChip('4. Fiche Cahier', _currentStep == 3),
        ],
      ),
    );
  }

  Widget _stepChip(String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isActive ? Colors.amber.withValues(alpha: 0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isActive ? Colors.amber : Colors.white12,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.amber : Colors.white38,
          fontSize: 11,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildSubjectChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFF1E293B),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Touche tes matières d\'aujourd\'hui puis valide :',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: _commonSubjects.map((subject) {
              final isSelected = _selectedChips.contains(subject);
              return FilterChip(
                label: Text(subject),
                selected: isSelected,
                selectedColor: const Color(0xFF6A4C93),
                backgroundColor: const Color(0xFF0F172A),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                    color: isSelected ? const Color(0xFF8B5CF6) : Colors.white24,
                  ),
                ),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedChips.add(subject);
                    } else {
                      _selectedChips.remove(subject);
                    }
                  });
                },
              );
            }).toList(),
          ),
          if (_selectedChips.isNotEmpty) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  _handleUserSubmit(_selectedChips.join(', '));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.check, size: 18),
                label: Text(
                  'Valider (${_selectedChips.length} matière${_selectedChips.length > 1 ? 's' : ''})',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageBubble(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.82,
        ),
        decoration: BoxDecoration(
          color: isMe
              ? const Color(0xFF6A4C93) // Violet EVA élève
              : const Color(0xFF1E293B), // Slate sombre coach ALECKSE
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
                  Text(
                    'ALECKSE • Coach EduPocket',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
            ],
            if (isMe)
              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.45,
                ),
              )
            else
              MarkdownBody(
                data: MathTextFormatter.format(text),
                selectable: true,
                styleSheet: MarkdownStyleSheet(
                  p: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.45,
                  ),
                  strong: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF1E293B),
        border: Border(top: BorderSide(color: Colors.white10)),
      ),
      child: Row(
        children: [
          if (_isFinished) ...[
            IconButton(
              icon: const Icon(Icons.menu_book, color: Colors.amber),
              tooltip: 'Voir mon Cahier EduPocket',
              onPressed: _openCahierBottomSheet,
            ),
          ],
          Expanded(
            child: TextField(
              controller: _inputController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: _currentStep == 0
                    ? 'Tape tes matières (ex: Maths, Physique)...'
                    : _currentStep == 1
                        ? 'Ce que tu as retenu en 1 phrase...'
                        : 'Matières et chapitres de demain...',
                hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
                filled: true,
                fillColor: const Color(0xFF0F172A),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
            backgroundColor: Colors.amber,
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.black, size: 20),
              onPressed: _handleUserSubmit,
            ),
          ),
        ],
      ),
    );
  }
}
