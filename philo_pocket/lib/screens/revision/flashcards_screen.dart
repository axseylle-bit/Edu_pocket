import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../modules/payments/payment_settings_service.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/flashcard_model.dart';
import '../../core/models/programmes_officiels.dart';
import '../../core/models/student_level.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/orientation_service.dart';
import '../../core/services/student_activity_trace_service.dart';
import '../../core/services/philo_flashcard_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

class FlashcardsScreen extends StatefulWidget {
  final String notion;
  final String? niveau;
  final SubscriptionTier? overrideTier;
  final bool? overrideHasFullAccess;
  final List<PhiloFlashcard>? initialCards;

  const FlashcardsScreen({
    super.key,
    required this.notion,
    this.niveau,
    this.overrideTier,
    this.overrideHasFullAccess,
    this.initialCards,
  });

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  List<PhiloFlashcard> _allCards = [];
  List<PhiloFlashcard> _queue = [];
  final Set<String> _masteredIds = {};
  final Set<String> _needsReviewIds = {};
  String _activeNotion = '';
  bool _openedFromPicker = false;
  bool _showingNotionPicker = false;
  bool _isLoading = true;
  bool _isFlipped = false;
  bool _sessionRecorded = false;
  int _totalAttempts = 0;

  bool _isGenericNotion(String notion) {
    final trimmed = notion.trim().toLowerCase();
    return trimmed.isEmpty || trimmed == 'philosophie';
  }

  @override
  void initState() {
    super.initState();
    _activeNotion = widget.notion.trim();
    if (widget.initialCards != null) {
      _allCards = List<PhiloFlashcard>.from(widget.initialCards!);
      _queue = List<PhiloFlashcard>.from(_allCards);
      _isLoading = false;
    } else if (_isGenericNotion(_activeNotion)) {
      _openedFromPicker = true;
      _showingNotionPicker = true;
      _isLoading = false;
    } else {
      _loadCards();
    }
  }

  Future<void> _loadCards() async {
    final cards = await PhiloFlashcardService.loadCardsForNotion(
      _activeNotion,
      niveau: widget.niveau ?? '',
    );
    if (!mounted) return;
    setState(() {
      _allCards = cards;
      _queue = List<PhiloFlashcard>.from(cards);
      _isLoading = false;
    });
  }

  void _openNotionDeck(String notion) {
    setState(() {
      _activeNotion = notion;
      _showingNotionPicker = false;
      _isLoading = true;
      _isFlipped = false;
      _sessionRecorded = false;
      _totalAttempts = 0;
      _masteredIds.clear();
      _needsReviewIds.clear();
      _allCards = [];
      _queue = [];
    });
    _loadCards();
  }

  ({SubscriptionTier tier, bool hasFullAccess}) _resolveAccess(
      BuildContext context) {
    if (widget.overrideTier != null || widget.overrideHasFullAccess != null) {
      return (
        tier: widget.overrideTier ?? SubscriptionTier.gratuit,
        hasFullAccess: widget.overrideHasFullAccess ?? false,
      );
    }
    try {
      final student = ProviderScope.containerOf(context, listen: false)
          .read(studentProvider);
      return (
        tier: student.effectiveTier,
        hasFullAccess: student.hasFullAccess,
      );
    } catch (_) {
      return (tier: SubscriptionTier.gratuit, hasFullAccess: false);
    }
  }

  void _flipCard() {
    setState(() {
      _isFlipped = !_isFlipped;
    });
  }

  void _markMastered() {
    if (_queue.isEmpty) return;
    final current = _queue.removeAt(0);
    _masteredIds.add(current.id);
    _totalAttempts++;
    setState(() {
      _isFlipped = false;
    });
    if (_queue.isEmpty) {
      _recordCompletion();
    }
  }

  void _markReviewLater() {
    if (_queue.isEmpty) return;
    final current = _queue.removeAt(0);
    _needsReviewIds.add(current.id);
    _totalAttempts++;
    _queue.add(current);
    setState(() {
      _isFlipped = false;
    });
  }

  void _shuffleRemaining() {
    setState(() {
      _queue.shuffle();
      _isFlipped = false;
    });
  }

  void _restartSession() {
    setState(() {
      _masteredIds.clear();
      _needsReviewIds.clear();
      _queue = List<PhiloFlashcard>.from(_allCards);
      _isFlipped = false;
      _sessionRecorded = false;
      _totalAttempts = 0;
    });
  }

  void _recordCompletion() {
    if (_sessionRecorded || _allCards.isEmpty) return;
    _sessionRecorded = true;
    final firstPassCount =
        _allCards.where((c) => !_needsReviewIds.contains(c.id)).length;
    final masteryPct = ((firstPassCount / _allCards.length) * 100).round();

    try {
      OrientationService()
          .enregistrerProgressionOrientation(
            notion: _activeNotion,
            scorePourcentage: masteryPct,
            typeActivite: 'flashcards',
          )
          .then<void>((_) {}, onError: (_) {});
      StudentActivityTraceService.record(
        eventType: 'flashcard',
        discipline: 'philo',
        notionTitle: _activeNotion,
        scoreValue: firstPassCount,
        scoreMax: _allCards.length,
      );
    } catch (_) {
      // Hors Supabase dans les tests isolés
    }
    try {
      final notifier = ProviderScope.containerOf(context, listen: false)
          .read(studentProvider.notifier);
      notifier.recordDailyEffort(DailyEffortTask.quizOrTd);
      notifier.addCreditsEva(25);
    } catch (_) {
      // Hors ProviderScope dans les tests isolés
    }
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'Texte Antithétique':
        return AppColors.aristoteViolet;
      case 'Citation expliquée':
        return AppColors.platonCoral;
      case 'Notion clé':
        return const Color(0xFF1B5E20);
      case 'Problématique':
        return Colors.indigo;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final access = _resolveAccess(context);
    final canAccess =
        access.hasFullAccess || access.tier.canAccessFlashcards;

    if (!canAccess) {
      return _buildLockedScreen(context);
    }

    if (_showingNotionPicker) {
      return _buildNotionPickerScreen(context);
    }

    return Scaffold(
      appBar: EduAppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/philo-pocket',
        onBackPressed: _openedFromPicker
            ? () => setState(() => _showingNotionPicker = true)
            : null,
        breadcrumbs: [
          const EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          const EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          if (_openedFromPicker)
            EduBreadcrumbItem(
              'Flashcards',
              onTap: () => setState(() => _showingNotionPicker = true),
            ),
          EduBreadcrumbItem(
            _openedFromPicker ? _activeNotion : 'Flashcards · $_activeNotion',
          ),
        ],
        title: Column(
          children: [
            Text(
              'Flashcards · $_activeNotion',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'Palier Platon · Recto / Verso',
              style: TextStyle(fontSize: 11, color: Colors.grey.shade200),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          if (_queue.length > 1)
            IconButton(
              onPressed: _shuffleRemaining,
              tooltip: 'Mélanger les cartes restantes',
              icon: const Icon(Icons.shuffle_rounded),
            ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _allCards.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Text(
                        'Aucune carte mémoire disponible pour cette notion.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : _queue.isEmpty
                    ? _buildCompletedView(context)
                    : _buildStudyView(context),
      ),
    );
  }

  Widget _buildNotionPickerScreen(BuildContext context) {
    String studentNiveau = widget.niveau ?? '';
    String studentSerie = 'A';
    try {
      final student = ProviderScope.containerOf(context, listen: false)
          .read(studentProvider);
      if (studentNiveau.trim().isEmpty) studentNiveau = student.niveau;
      if (student.serie.trim().isNotEmpty) studentSerie = student.serie;
    } catch (_) {
      // Hors ProviderScope dans les tests isolés
    }

    final lowerNiv = studentNiveau.toLowerCase();
    final isPremiere = lowerNiv.contains('1') || lowerNiv.contains('prem');
    final normalizedNiveau = isPremiere ? '1ère' : 'Tle';

    final grouped = <int, List<String>>{};
    for (final trimestre in [1, 2, 3]) {
      final map = ProgrammeOfficiel.getPhilosophieNotions(
        trimestre,
        niveau: normalizedNiveau,
        serie: studentSerie,
      );
      final seen = <String>{};
      final notions = <String>[];
      for (final list in map.values) {
        for (final n in list) {
          final lower = n.trim().toLowerCase();
          if (lower.startsWith('introduction au segment') ||
              lower.startsWith('introduction générale') ||
              lower.contains('étude de l\'œuvre') ||
              lower.contains('contrôle de lecture')) {
            continue;
          }
          if (seen.add(lower)) {
            notions.add(n.trim());
          }
        }
      }
      if (notions.isNotEmpty) {
        grouped[trimestre] = notions;
      }
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/philo-pocket',
        breadcrumbs: const [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('Flashcards'),
        ],
        title: Column(
          children: [
            const Text(
              'Flashcards Philo',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'Choisis une notion · $normalizedNiveau',
              style: TextStyle(fontSize: 11, color: Colors.grey.shade200),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.platonCoral.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.platonCoral.withValues(alpha: 0.35),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.style_rounded, color: AppColors.platonCoral),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Cartes recto/verso générées depuis chaque cours, ses citations expliquées et ses Textes Antithétiques.',
                      style: TextStyle(fontSize: 12.5, height: 1.35),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            for (final entry in grouped.entries) ...[
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 8),
                child: Text(
                  'TRIMESTRE ${entry.key}',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                    color: AppColors.primary,
                  ),
                ),
              ),
              for (final notion in entry.value)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _openNotionDeck(notion),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.platonCoral
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.style_outlined,
                                size: 18,
                                color: AppColors.platonCoral,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                notion,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: AppColors.textMuted,
                            ),
                          ],
                        ),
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

  Widget _buildLockedScreen(BuildContext context) {
    return Scaffold(
      appBar: const EduAppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        breadcrumbDark: true,
        fallbackRoute: '/philo-pocket',
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Philosophie', route: '/philo-pocket'),
          EduBreadcrumbItem('Flashcards'),
        ],
        title: Text('Flashcards Philo'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.platonCoral,
                    width: 1.6,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.platonCoral.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.style_rounded,
                        size: 40,
                        color: AppColors.platonCoral,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Flashcards réservées au Palier Platon',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Révise vite les notions clés, les citations expliquées et les Textes Antithétiques grâce aux cartes recto/verso interactives.\n\nLe Palier Platon (${MobileMoneyPaymentConfig.formatFcfa(PaymentSettingsService().currentConfig.platonPriceFcfa)} / mois) inclut aussi +2 questions au Quiz (7 questions/notion), les TD résolus et l\'anthologie de citations.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            context.push('/subscription?discipline=philo'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.platonCoral,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.lock_open_rounded),
                        label: const Text(
                          'Débloquer le Palier Platon',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text('Retour au cours'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStudyView(BuildContext context) {
    final current = _queue.first;
    final total = _allCards.length;
    final mastered = _masteredIds.length;
    final progress = total > 0 ? mastered / total : 0.0;
    final catColor = _categoryColor(current.category);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Text(
                    'Maîtrisées : $mastered / $total',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13.5,
                    ),
                  ),
                  Text(
                    'Restantes : ${_queue.length}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.grey.shade200,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Colors.green),
                ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                key: const Key('flashcard_tap_area'),
                onTap: _flipCard,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(end: _isFlipped ? math.pi : 0),
                  duration: const Duration(milliseconds: 360),
                  curve: Curves.easeInOut,
                  builder: (context, angle, _) {
                    final showBack = angle > math.pi / 2;
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.0012)
                        ..rotateY(angle),
                      child: showBack
                          ? Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()..rotateY(math.pi),
                              child: _buildCardFace(
                                label: 'VERSO · RÉPONSE',
                                category: current.category,
                                content: current.back,
                                source: current.source,
                                accent: catColor,
                                isBack: true,
                              ),
                            )
                          : _buildCardFace(
                              label: 'RECTO · QUESTION',
                              category: current.category,
                              content: current.front,
                              source: 'Touche la carte pour voir la réponse',
                              accent: catColor,
                              isBack: false,
                            ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              if (!_isFlipped)
                ElevatedButton.icon(
                  key: const Key('flashcard_flip_button'),
                  onPressed: _flipCard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.platonCoral,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.flip_rounded),
                  label: const Text(
                    'Retourner la carte',
                    style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                  ),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('flashcard_review_button'),
                        onPressed: _markReviewLater,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.orange.shade800,
                          side: BorderSide(color: Colors.orange.shade700),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text(
                          'À revoir',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        key: const Key('flashcard_mastered_button'),
                        onPressed: _markMastered,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.check_circle_rounded),
                        label: const Text(
                          'Maîtrisée ✓',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardFace({
    required String label,
    required String category,
    required String content,
    required String source,
    required Color accent,
    required bool isBack,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 290),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isBack ? accent.withValues(alpha: 0.06) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent, width: isBack ? 2.0 : 1.4),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                    color: accent,
                  ),
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              content,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isBack ? 15.5 : 18.5,
                fontWeight: isBack ? FontWeight.w500 : FontWeight.bold,
                height: 1.5,
                color: AppColors.textDark,
              ),
            ),
          ),
          Text(
            source,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedView(BuildContext context) {
    final firstPass =
        _allCards.where((c) => !_needsReviewIds.contains(c.id)).length;
    final pct = _allCards.isEmpty
        ? 0
        : ((firstPass / _allCards.length) * 100).round();

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.green.shade400, width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified_rounded,
                    size: 64, color: Colors.green.shade600),
                const SizedBox(height: 12),
                const Text(
                  'Session Flashcards terminée !',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  '${_allCards.length} cartes maîtrisées en $_totalAttempts passages.\nMaîtrise au premier passage : $pct %',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14.5, height: 1.5),
                ),
                const SizedBox(height: 10),
                Text(
                  '+25 Crédits EVA gagnés automatiquement',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade900,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _restartSession,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Recommencer'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => context.pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.arrow_back_rounded),
                        label: const Text('Retour'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
