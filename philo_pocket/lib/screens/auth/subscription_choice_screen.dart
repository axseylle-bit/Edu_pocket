import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/models/student_level.dart';
import '../../core/models/socrate_access_policy.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/legal_transparency_notice.dart';
import 'mobile_money_payment_modal.dart';
import '../../modules/payments/mobile_money_numbers_card.dart';
import '../../modules/payments/payment_settings_service.dart';
import '../../modules/payments/socrate_announcement_card.dart';

class SubscriptionChoiceScreen extends StatefulWidget {
  final String targetDiscipline;
  final bool fromOnboarding;

  const SubscriptionChoiceScreen({
    super.key,
    this.targetDiscipline = 'philo',
    this.fromOnboarding = false,
  });

  @override
  State<SubscriptionChoiceScreen> createState() =>
      _SubscriptionChoiceScreenState();
}

class _SubscriptionChoiceScreenState extends State<SubscriptionChoiceScreen> {
  bool _hasFullAdminAccess(BuildContext context) {
    try {
      return ProviderScope.containerOf(context, listen: false)
          .read(studentProvider)
          .hasFullAccess;
    } catch (_) {
      return SupabaseService().hasFullAdminAccess;
    }
  }
  final bool _isLoading = false;
  int _selectedTab =
      0; // 0: Formules Mensuelles (Pionniers), 1: Packages & Bundles
  MobileMoneyPaymentConfig _config = PaymentSettingsService().currentConfig;
  /// Durée choisie indépendamment pour chaque carte payante (1, 3, 6 ou 9 mois).
  final Map<String, int> _selectedMonthsByCard = {};

  @override
  void initState() {
    super.initState();
    _loadPaymentConfig();
  }

  Future<void> _loadPaymentConfig() async {
    final cfg = await PaymentSettingsService().fetchConfig();
    if (mounted) {
      setState(() => _config = cfg);
    }
  }

  bool _isAdminUser(BuildContext context) {
    try {
      return ProviderScope.containerOf(context, listen: false)
          .read(studentProvider)
          .isAdmin;
    } catch (_) {
      return SupabaseService().isAdmin;
    }
  }

  void _setAdminPreviewTierIfPossible(
    BuildContext context,
    SubscriptionTier? previewTier,
  ) {
    try {
      ProviderScope.containerOf(context, listen: false)
          .read(studentProvider.notifier)
          .setAdminPreviewTier(previewTier);
    } catch (_) {
      SupabaseService().setAdminPreviewTierDbOverride(previewTier?.dbValue);
    }
  }

  SubscriptionTier _tierFromPlanKey(String tierKey, int amountFcfa) {
    if (amountFcfa == 0 ||
        tierKey == 'gratuit' ||
        tierKey == 'socrate' ||
        tierKey == 'heron') {
      return SubscriptionTier.gratuit;
    }
    return SubscriptionTier.fromDbValue(tierKey);
  }

  void _navigateAfterPlanSelection({
    required bool isTechnique,
    required bool isScience,
  }) {
    if (!widget.fromOnboarding && isScience) {
      context.go('/discipline-space?discipline=science&pole=science');
      return;
    }
    context.go('/hub?view=disciplines&tab=${isTechnique ? 1 : 0}');
  }

  void _onSelectPlan({
    required String tierKey,
    required String tierTitle,
    required int amountFcfa,
    required bool isTechnique,
  }) {
    final isScienceTarget =
        widget.targetDiscipline.toLowerCase().trim() == 'science';
    final routeIsTech = !isScienceTarget &&
        (isTechnique ||
            tierKey.contains('technique') ||
            tierKey == 'heron' ||
            tierKey == 'leonard_de_vinci' ||
            tierKey == 'gustave_eiffel');
    final isFreePlan = amountFcfa == 0 ||
        tierKey == 'gratuit' ||
        tierKey == 'socrate' ||
        tierKey == 'heron';

    if (_isAdminUser(context)) {
      final selectedTier = _tierFromPlanKey(tierKey, amountFcfa);
      _setAdminPreviewTierIfPossible(context, selectedTier);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Aperçu actif : $tierTitle (${selectedTier.name}). '
            'Tu peux maintenant vérifier cet espace dans cette formule.',
          ),
          backgroundColor: AppColors.primary,
          duration: const Duration(seconds: 4),
        ),
      );
      _navigateAfterPlanSelection(
        isTechnique: routeIsTech,
        isScience: isScienceTarget,
      );
      return;
    }

    if (isFreePlan) {
      _activateFreeSubscription(
        isTechnique: routeIsTech,
        isScience: isScienceTarget,
      );
      return;
    }

    MobileMoneyPaymentModal.show(
      context,
      tierTitle: tierTitle,
      tierKey: tierKey,
      amountFcfa: amountFcfa,
      onSuccess: () {
        if (mounted) {
          _navigateAfterPlanSelection(
            isTechnique: routeIsTech,
            isScience: isScienceTarget,
          );
        }
      },
    );
  }

  void _activateFreeSubscription({
    bool isTechnique = false,
    bool isScience = false,
  }) {
    // Le palier gratuit est le comportement par défaut côté serveur.
    // Le client ne crée ni ne modifie aucune ligne d'abonnement.
    _navigateAfterPlanSelection(
      isTechnique: isTechnique,
      isScience: isScience,
    );
  }

  Widget _buildSubscriptionCard(
    BuildContext context, {
    required String title,
    String? subtitle,
    required String price,
    String? originalPrice,
    String? discountBadge,
    String? billingPeriod,
    required List<String> features,
    required Color color,
    required IconData icon,
    required String tierKey,
    int amountFcfa = 0,
    bool isPopular = false,
    String? badgeText,
    bool isTechnique = false,
    bool enableDurationPicker = false,
    bool isSocrateTransition = false,
    String? socrateFeeMention,
    bool hasPaidSocrateInscription = false,
  }) {
    final effectiveBadge = badgeText ?? (isPopular ? 'LE PLUS CHOISI' : null);
    final socrateFeeFcfa = _config.socrateInscriptionPriceFcfa;
    final socrateFeeShort =
        MobileMoneyPaymentConfig.formatFcfaShort(socrateFeeFcfa);
    final socrateEffective = SocrateAccessPolicy.isEffectiveNow(
      effectiveDate: _config.effectiveSocrateDate,
    );
    final cardSurfaceColor = isSocrateTransition
        ? const Color(0xFFF1F5F9)
        : Colors.white;
    final cardBorderColor = isSocrateTransition
        ? const Color(0xFF94A3B8)
        : ((isPopular || badgeText != null)
            ? color
            : AppColors.border.withValues(alpha: 0.5));
    final selectedMonths =
        enableDurationPicker && amountFcfa > 0 ? (_selectedMonthsByCard[tierKey] ?? 1) : 1;
    final effectiveAmount = enableDurationPicker && amountFcfa > 0
        ? MobileMoneyPaymentConfig.discountedPackPrice(amountFcfa, selectedMonths)
        : amountFcfa;
    final normalTotal = amountFcfa * selectedMonths;
    final computedSavings = normalTotal - effectiveAmount;
    final effectiveOriginalPrice = enableDurationPicker && selectedMonths > 1 && computedSavings > 0
        ? MobileMoneyPaymentConfig.formatFcfa(normalTotal)
        : originalPrice;
    final effectivePriceLabel = enableDurationPicker && amountFcfa > 0
        ? '${MobileMoneyPaymentConfig.formatFcfa(effectiveAmount)} / ${MobileMoneyPaymentConfig.durationPeriodLabel(selectedMonths)}'
        : price;
    final effectiveDiscountBadge =
        enableDurationPicker && selectedMonths > 1 && computedSavings > 0
            ? '−${MobileMoneyPaymentConfig.defaultPackDiscountPercent} % · Économisez ${MobileMoneyPaymentConfig.formatFcfa(computedSavings)}'
            : discountBadge;
    final effectiveBillingPeriod = enableDurationPicker && selectedMonths > 1
        ? 'Paiement unique pour $selectedMonths mois (Soit ${MobileMoneyPaymentConfig.formatFcfaShort((effectiveAmount / selectedMonths).round())}/mois) · Accès limité à cette formule'
        : billingPeriod;
    final effectiveTierKey = enableDurationPicker && selectedMonths > 1
        ? '$tierKey${MobileMoneyPaymentConfig.durationKeySuffix(selectedMonths)}'
        : tierKey;
    final effectiveTitle =
        enableDurationPicker && selectedMonths > 1 ? '$title ($selectedMonths mois)' : title;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: cardSurfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: cardBorderColor,
          width: (isPopular || badgeText != null) ? 2 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: (isSocrateTransition ? const Color(0xFF64748B) : color)
                .withValues(alpha: isSocrateTransition ? 0.08 : 0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: _isLoading
              ? null
              : (isSocrateTransition && !hasPaidSocrateInscription
                  ? () => openSocrateInscriptionPaymentModal(context)
                  : () => _onSelectPlan(
                        tierKey: effectiveTierKey,
                        tierTitle: effectiveTitle,
                        amountFcfa: effectiveAmount,
                        isTechnique: isTechnique,
                      )),
          child: Opacity(
            opacity: isSocrateTransition ? 0.90 : 1.0,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (effectiveBadge != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: isSocrateTransition
                            ? const Color(0xFF64748B)
                            : color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        effectiveBadge,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, color: color, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.textDark,
                                  fontSize: 18,
                                ),
                          ),
                          if (subtitle != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                          const SizedBox(height: 4),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              if (effectiveOriginalPrice != null)
                                Text(
                                  effectiveOriginalPrice,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    decoration: TextDecoration.lineThrough,
                                    decorationColor: AppColors.textMuted,
                                    decorationThickness: 1.8,
                                  ),
                                ),
                              Text(
                                effectivePriceLabel,
                                style: TextStyle(
                                  color: color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          if (effectiveDiscountBadge != null) ...[
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDCFCE7),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFF16A34A)
                                      .withValues(alpha: 0.45),
                                ),
                              ),
                              child: Text(
                                effectiveDiscountBadge,
                                style: const TextStyle(
                                  color: Color(0xFF15803D),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                          if (effectiveBillingPeriod != null) ...[
                            const SizedBox(height: 3),
                            Text(
                              effectiveBillingPeriod,
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 11,
                              ),
                            ),
                          ],
                          if (isSocrateTransition &&
                              socrateFeeMention != null) ...[
                            const SizedBox(height: 5),
                            Text(
                              socrateFeeMention,
                              style: const TextStyle(
                                color: Color(0xFF92400E),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.arrow_forward_ios_rounded,
                            color: AppColors.border),
                  ],
                ),
                if (enableDurationPicker && amountFcfa > 0) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: const [1, 3, 6, 9].map((months) {
                      final isSelected = selectedMonths == months;
                      final label = months == 1
                          ? '1 mois'
                          : '$months mois · −15%';
                      return ChoiceChip(
                        label: Text(
                          label,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: isSelected
                                ? FontWeight.w800
                                : FontWeight.w600,
                            color: isSelected
                                ? Colors.white
                                : AppColors.textDark,
                          ),
                        ),
                        selected: isSelected,
                        showCheckmark: false,
                        selectedColor: color,
                        backgroundColor: color.withValues(alpha: 0.08),
                        side: BorderSide(
                          color: isSelected
                              ? color
                              : color.withValues(alpha: 0.28),
                        ),
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        onSelected: (_) {
                          setState(() {
                            _selectedMonthsByCard[tierKey] = months;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  if (selectedMonths == 1) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0FDF4),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color:
                              const Color(0xFF16A34A).withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 1),
                            child: Icon(
                              Icons.local_offer_rounded,
                              size: 14,
                              color: Color(0xFF15803D),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '−${MobileMoneyPaymentConfig.defaultPackDiscountPercent} % longue durée : '
                              '${MobileMoneyPaymentConfig.formatFcfaShort(MobileMoneyPaymentConfig.discountedPackPrice(amountFcfa, 3))} (3m) · '
                              '${MobileMoneyPaymentConfig.formatFcfaShort(MobileMoneyPaymentConfig.discountedPackPrice(amountFcfa, 6))} (6m) · '
                              '${MobileMoneyPaymentConfig.formatFcfaShort(MobileMoneyPaymentConfig.discountedPackPrice(amountFcfa, 9))} (9m)',
                              style: const TextStyle(
                                color: Color(0xFF166534),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                ...features.map((feature) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_rounded,
                              color: color, size: 18),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              feature,
                              style: const TextStyle(
                                color: AppColors.textDark,
                                fontSize: 13.5,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 12),
                if (isSocrateTransition) ...[
                  SocrateAnnouncementCard(
                    hasPaidInscription: hasPaidSocrateInscription,
                    compact: true,
                    onPayPressed: () =>
                        openSocrateInscriptionPaymentModal(context),
                  ),
                  if (!hasPaidSocrateInscription && !socrateEffective) ...[
                    const SizedBox(height: 6),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton.icon(
                        onPressed: _isLoading
                            ? null
                            : () => _onSelectPlan(
                                  tierKey: effectiveTierKey,
                                  tierTitle: effectiveTitle,
                                  amountFcfa: 0,
                                  isTechnique: isTechnique,
                                ),
                        icon: const Icon(Icons.play_arrow_rounded, size: 17),
                        label: Text(
                          'Découvrir gratuitement avant le 29 déc. (frais $socrateFeeShort ensuite)',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF475569),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ] else
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading
                          ? null
                          : () => _onSelectPlan(
                                tierKey: effectiveTierKey,
                                tierTitle: effectiveTitle,
                                amountFcfa: effectiveAmount,
                                isTechnique: isTechnique,
                              ),
                      icon: Icon(
                        effectiveAmount > 0
                            ? Icons.payment_rounded
                            : Icons.play_arrow_rounded,
                        size: 18,
                      ),
                      label: Text(
                        effectiveAmount > 0
                            ? 'Choisir & payer cette formule'
                            : 'Continuer gratuitement',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 14, bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 14.5,
                    color: color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Détection si la demande concerne l'enseignement technique & professionnel
    const techDisciplineCodes = {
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
      'genie_civil',
      'agricole',
      'ac',
      'si',
      'mi',
      'er',
      'isec',
      'biomed',
      'biomédical',
      'froid',
    };
    final normalizedDiscipline = widget.targetDiscipline.toLowerCase().trim();
    final isTechnique = normalizedDiscipline == 'technique' ||
        normalizedDiscipline == 'technique_pro' ||
        normalizedDiscipline.startsWith('f') && normalizedDiscipline != 'francais' ||
        normalizedDiscipline.startsWith('sti') ||
        normalizedDiscipline.startsWith('stmg') ||
        normalizedDiscipline.startsWith('stl') ||
        normalizedDiscipline.startsWith('cet') ||
        normalizedDiscipline == 'pro' ||
        techDisciplineCodes.contains(normalizedDiscipline);

    // Noms, sous-noms et prix des paliers historiques (Philo Pocket & Enseignement Général)
    String tier1Name = 'Socrate';
    String? tier1Subtitle;
    String tier2Name = 'Platon';
    String? tier2Subtitle;
    String tier3Name = 'Aristote';
    String? tier3Subtitle;
    bool showTier3 = true;
    String subjectName = "la philosophie";

    final cfg = _config;
    int tier2Amount = cfg.platonPriceFcfa;
    int tier3Amount = cfg.aristotePriceFcfa;
    String tier1Price = 'Gratuit';
    String tier2Price =
        '${MobileMoneyPaymentConfig.formatFcfa(cfg.platonPriceFcfa)}/mois (Essentiel)';
    String tier3Price =
        '${MobileMoneyPaymentConfig.formatFcfa(cfg.aristotePriceFcfa)}/mois (Confort)';
    String tier1Key = 'socrate';
    String tier2Key = 'platon';
    String tier3Key = 'aristote';

    Color tier1Color = AppColors.socrateGreen; // Vert foncé (0xFF1B5E20)
    Color tier2Color =
        AppColors.platonCoral; // Orange un peu rose / Corail (0xFFE06D53)
    Color tier3Color = AppColors.aristoteViolet; // Violet (0xFF6A4C93)

    IconData tier1Icon = Icons.menu_book_rounded;
    IconData tier2Icon = Icons.psychology_rounded;
    IconData tier3Icon = Icons.military_tech_rounded;

    String? tier2Badge = 'LE PLUS CHOISI';
    String? tier3Badge;

    List<String> tier1Features = [
      'Accès aux fiches de cours simples conformes IPN (déblocage progressif mois par mois)',
      'Quiz d\'évaluation (5 questions par notion)',
      'ALECKSE accès limité (5 requêtes / jour)',
      'Académie EVA : Statut Initié & 50 Crédits EVA offerts',
    ];

    List<String> tier2Features = [
      'Tout le contenu Socrate',
      'Quiz enrichis (7 questions/notion) & Flashcards recto/verso',
      'Anthologie de citations choisies',
      'Travaux Dirigés (TD) guidés pas-à-pas avec ALECKSE',
      'ALECKSE accès élargi (40 requêtes / jour)',
      'Suivi détaillé & bulletin hebdomadaire pour les parents',
      'Académie EVA : Statut Disciple & Crédits EVA x2',
    ];

    List<String> tier3Features = [
      'Tout le contenu Platon',
      'Quiz complets (9 questions/notion) & QCM approfondis chronométrés type Bac',
      'Mythes philosophiques en 3D (1ère & Tle)',
      'TP & Labo Philo-Sciences (Tle)',
      'Chat avec des Philosophes · L’Agora des 58 auteurs',
      'ALECKSE avancé (150 requêtes / jour)',
      'Mode hors ligne',
      'Académie EVA : Statut Maître & Badges d\'Excellence certifiés',
    ];

    // MODÈLE ÉCONOMIQUE TECHNIQUE : PIONNIERS DE L'INGÉNIERIE & MINIMUM 3000 FCFA
    if (isTechnique) {
      tier1Name = 'Héron';
      tier1Subtitle = null;
      tier2Name = 'Léonard de Vinci';
      tier2Subtitle = null;
      tier3Name = 'Gustave Eiffel';
      tier3Subtitle = null;
      showTier3 = true;
      subjectName = "l'enseignement technique & professionnel";

      tier2Amount = cfg.techEssentielPriceFcfa;
      tier3Amount = cfg.techConfortPriceFcfa;
      tier1Price = 'Gratuit';
      tier2Price =
          '${MobileMoneyPaymentConfig.formatFcfa(cfg.techEssentielPriceFcfa)}/mois (Essentiel Pro)';
      tier3Price =
          '${MobileMoneyPaymentConfig.formatFcfa(cfg.techConfortPriceFcfa)}/mois (Confort & Ateliers)';
      tier1Key = 'heron';
      tier2Key = 'leonard_de_vinci';
      tier3Key = 'gustave_eiffel';

      tier1Color = AppColors.socrateGreen;
      tier2Color = AppColors.platonCoral;
      tier3Color = AppColors.aristoteViolet;

      tier1Icon = Icons.handyman_rounded;
      tier2Icon = Icons.precision_manufacturing_rounded;
      tier3Icon = Icons.engineering_rounded;
      tier2Badge = 'LE PLUS CHOISI (PRO)';

      tier1Features = [
        'Syllabus officiel & fiches d\'initiation aux ateliers',
        'Panorama complet des filières industrielles & débouchés au Gabon',
        '1 fiche méthodologique par module technologique',
        'Accès à la communauté technique PhiloPocket',
        'Académie EVA : Statut Initié Pro & 50 Crédits EVA',
      ];

      tier2Features = [
        'Tout le contenu Héron',
        'Cours théoriques & technologiques complets (STI, STL, STMG, CET dès la 4e)',
        'Schémas techniques industriels & dessins cotés aux normes',
        'ALECKSE IA Assistant Technique spécialisé d\'atelier',
        'QCM industriels & situations-problèmes d\'atelier illimités',
        'Rapport de compétences pour les parents',
        'Académie EVA : Statut Disciple Pro & Crédits EVA x2',
      ];

      tier3Features = [
        'Tout le contenu Léonard de Vinci',
        'Guides complets de Travaux Pratiques (TP) & protocoles d\'atelier',
        'Annales officielles corrigées du Baccalauréat Technologique (CGBT) & CAP',
        'Préparation aux épreuves pratiques (LTNOB, Léconi, Bikélé, Nkok)',
        'Correction IA pas-à-pas des calculs appliqués, RDM et schémas',
        'Mode hors-ligne pour réviser à l\'atelier sans connexion Internet',
        'Académie EVA : Statut Maître Technique & Badges d\'Excellence d\'atelier',
      ];
    } else if (widget.targetDiscipline == 'science') {
      tier1Name = 'Thalès & Pythagore';
      tier2Name = 'Archimède';
      tier3Name = 'Isaac Newton';
      tier1Price = 'Gratuit';
      tier2Price =
          '${MobileMoneyPaymentConfig.formatFcfa(cfg.platonPriceFcfa)}/mois (Essentiel)';
      tier3Price =
          '${MobileMoneyPaymentConfig.formatFcfa(cfg.aristotePriceFcfa)}/mois (Confort)';
      tier1Color = AppColors.socrateGreen;
      tier2Color = AppColors.platonCoral;
      tier3Color = AppColors.aristoteViolet;
      tier1Icon = Icons.calculate_rounded;
      tier2Icon = Icons.science_rounded;
      tier3Icon = Icons.military_tech_rounded;
      tier2Badge = 'LE PLUS CHOISI';
      subjectName = "les sciences & mathématiques";
      tier1Features = [
        'Accès aux fiches de cours & formules fondamentales',
        'Méthodologie IPN de base',
        '1 quiz d\'évaluation par notion',
        'ALECKSE basique',
        'Académie EVA : Statut Initié & 50 Crédits EVA offerts',
      ];
      tier2Features = [
        'Tout le contenu gratuit',
        'TD dirigés & résolutions pas-à-pas',
        'Quiz d\'entraînement enrichis par notion',
        'Bulletin hebdomadaire pour les parents',
        'Académie EVA : Statut Disciple Scientifique & Crédits x2',
      ];
      tier3Features = [
        'Tout le contenu Essentiel',
        'Annales officielles résolues du Baccalauréat',
        'Simulations d\'épreuves complexes',
        'ALECKSE résolveur d\'exercices avancé (150 requêtes / jour)',
        'Mode hors ligne',
        'Académie EVA : Statut Maître des Sciences & Badges d\'Excellence',
      ];
    } else if (const {
      'litterature',
      'francais',
      'anglais',
      'espagnol',
      'allemand',
      'chinois',
      'arabe',
      'fang',
      'punu',
      'myene',
    }.contains(widget.targetDiscipline)) {
      tier1Name = 'Montesquieu';
      tier2Name = 'Victor Hugo & Senghor';
      showTier3 =
          false; // Un seul palier payant pour la Littérature et Langues (2 500 FCFA)
      tier1Price = 'Gratuit';
      tier2Price =
          '${MobileMoneyPaymentConfig.formatFcfa(cfg.poleUniquePriceFcfa)}/mois (Palier Unique)';
      tier2Amount = cfg.poleUniquePriceFcfa;
      tier2Key = 'pack_pole_litteraire';
      tier1Color = AppColors.socrateGreen;
      tier2Color = AppColors.platonCoral;
      tier1Icon = Icons.menu_book_rounded;
      tier2Icon = Icons.edit_note_rounded;
      tier2Badge =
          'PALIER UNIQUE ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.poleUniquePriceFcfa)}';
      subjectName =
          "le français, les langues vivantes (Anglais, Espagnol, Allemand, Chinois, Arabe) & nos langues nationales (Fang, Punu, Myènè)";
      tier1Features = [
        'Accès aux synthèses d\'œuvres & fiches d\'auteurs',
        'Méthodologie IPN de base (Commentaire & Dissertation)',
        '1 quiz d\'évaluation par œuvre',
        'ALECKSE basique',
        'Académie EVA : Statut Initié & 50 Crédits EVA offerts',
      ];
      tier2Features = [
        'Tout le contenu gratuit Montesquieu',
        'Synthèses intégrales des œuvres littéraires au programme IPN',
        'Méthodologie guidée du commentaire composé & dissertation',
        'Modèles rédigés de dissertations d\'excellence avec citations clés',
        'Règles de grammaire, lexique & phonologie pour toutes les langues (Anglais, Espagnol, Allemand, Chinois, Arabe, Fang, Punu, Myènè)',
        'Annales officielles corrigées du Baccalauréat Série A gabonais',
        'ALECKSE IA correcteur de style et d\'argumentation',
        'Mode hors-ligne complet',
        'Académie EVA : Statut Disciple Littéraire & Badges d\'Éloquence',
      ];
    } else if (widget.targetDiscipline == 'economie') {
      tier1Name = 'Hérodote & Adam Smith';
      tier2Name = 'Keynes & Cheikh Anta Diop';
      showTier3 =
          false; // Un seul palier payant pour le Pôle Économie & SHS (2 500 FCFA)
      tier1Price = 'Gratuit';
      tier2Price =
          '${MobileMoneyPaymentConfig.formatFcfa(cfg.poleUniquePriceFcfa)}/mois (Palier Unique)';
      tier2Amount = cfg.poleUniquePriceFcfa;
      tier2Key = 'pack_pole_eco';
      tier1Color = AppColors.socrateGreen;
      tier2Color = AppColors.platonCoral;
      tier1Icon = Icons.trending_up_rounded;
      tier2Icon = Icons.analytics_rounded;
      tier2Badge =
          'PALIER UNIQUE ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.poleUniquePriceFcfa)}';
      subjectName = "l'économie (S.E.S) & Histoire-Géo";
      tier1Features = [
        'Définitions macroéconomiques & fiches IPN',
        'Repères historiques essentiels du Gabon et du monde',
        'Méthodologie de base du raisonnement économique',
        '1 quiz d\'évaluation par chapitre',
        'ALECKSE basique',
        'Académie EVA : Statut Initié & 50 Crédits EVA offerts',
      ];
      tier2Features = [
        'Tout le contenu gratuit',
        'Méthodologie du raisonnement économique et commentaire de documents',
        'Annales officielles résolues du Bac B gabonais (Éco & Histoire-Géo)',
        'Cartographie, schémas géographiques & études de cas contemporaines',
        'Analyses approfondies des mutations socio-économiques',
        'ALECKSE IA pour structurer vos argumentaires économiques',
        'Mode hors-ligne complet',
        'Académie EVA : Statut Disciple Éco & Badges de Rigueur',
      ];
    } else if (widget.targetDiscipline == 'arts_sport') {
      tier1Name = 'Atelier Découverte';
      tier2Name = 'Arts & Sport';
      showTier3 = false;
      tier1Price = 'Gratuit';
      tier2Price =
          '${MobileMoneyPaymentConfig.formatFcfa(cfg.poleUniquePriceFcfa)}/mois (Palier unique)';
      tier2Amount = cfg.poleUniquePriceFcfa;
      tier2Key = 'pack_arts_sport';
      tier1Color = AppColors.socrateGreen;
      tier2Color = AppColors.platonCoral;
      tier1Icon = Icons.palette_outlined;
      tier2Icon = Icons.sports_rounded;
      tier2Badge =
          'PALIER UNIQUE ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.poleUniquePriceFcfa)}';
      subjectName = 'les Arts, la Culture & l’Éducation Physique et Sportive';
      tier1Features = [
        'Découverte des disciplines artistiques et sportives',
        'Ressources IPN publiques disponibles',
        'Académie EVA : Statut Initié & crédits de découverte',
      ];
      tier2Features = [
        'Tout le contenu gratuit',
        'Ressources de révision en EPS, arts plastiques, musique et théâtre',
        'Suivi de progression et exercices dès disponibilité des contenus',
        'Accès aux prochains supports et activités du pôle',
      ];
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: const Text('Choisissez votre formule'),
        centerTitle: true,
        fallbackRoute: widget.targetDiscipline.toLowerCase().trim() == 'science'
            ? '/discipline-space?discipline=science&pole=science'
            : '/hub?view=disciplines',
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: ListView(
              padding: const EdgeInsets.all(20.0),
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: MobileMoneyNumbersCard(),
            ),
            if (widget.fromOnboarding)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppColors.secondary.withValues(alpha: 0.7),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Dernière étape avant d’ouvrir votre bureau',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13.5,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Choisissez une formule d’accompagnement ou démarrez immédiatement sans payer avec l’accès gratuit IPN.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () =>
                          _activateFreeSubscription(isTechnique: isTechnique),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                      label: Text(
                        'Continuer gratuitement ($tier1Name)',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            Text(
              'Débloquez tout le potentiel pour $subjectName avec la formule qui vous correspond.',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // Information Tarification Technique, Vulgarisation & Règle des 3 000 FCFA
            if (isTechnique)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E3A8A).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFF1E3A8A).withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.school_rounded,
                        color: Color(0xFF1E3A8A), size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Orientation Précoce & Réussite dans le Supérieur',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'EduPocket vulgarise l\'ensemble des offres de formation pour briser le piège du « tout-général ». Choisir le technique à temps permet de maîtriser l\'ingénierie et les ateliers dès le secondaire pour réussir le supérieur sans ambages face aux élèves du général. (Minimum strict de ${MobileMoneyPaymentConfig.formatFcfa(cfg.techEssentielPriceFcfa)} respecté par formule technique).',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF1E3A8A),
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            // Bandeau d'honneur Académie EVA (Excell Virtual Academy)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6A4C93), Color(0xFF1E3A8A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6A4C93).withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.workspace_premium_rounded,
                        color: Colors.amber, size: 26),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🏆 Académie EVA (Excell Virtual Academy)',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Système de gamification éthique : chaque formule débloque des Crédits EVA, des Badges d\'assiduité et des distinctions d\'excellence.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11.5,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            if (_hasFullAdminAccess(context))
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFD4AF37).withValues(alpha: 0.7),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.admin_panel_settings_rounded,
                        color: Color(0xFFFBBF24), size: 22),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Mode Super Admin actif : toutes les formules (Socrate, Platon et Aristote) et ALECKSE illimité sont déjà débloqués sans aucun paiement.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // =================================================================
            // SÉLECTEUR D'ONGLETS : PALIERS PIONNIERS VS PACKAGES & BUNDLES
            // =================================================================
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = 0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: _selectedTab == 0
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: _selectedTab == 0
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.08),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : null,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 6),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.psychology_rounded,
                                size: 17,
                                color: _selectedTab == 0
                                    ? (isTechnique
                                        ? const Color(0xFF1E3A8A)
                                        : AppColors.primary)
                                    : AppColors.textMuted,
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  isTechnique
                                      ? 'Filières Techniques & Pro'
                                      : 'Philo Pocket (Vaisseau Amiral)',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.bold,
                                    color: _selectedTab == 0
                                        ? AppColors.textDark
                                        : AppColors.textMuted,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = 1),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 6),
                        decoration: BoxDecoration(
                          color: _selectedTab == 1
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: _selectedTab == 1
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.08),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.all_inclusive_rounded,
                              size: 17,
                              color: _selectedTab == 1
                                  ? const Color(0xFFD97706)
                                  : AppColors.textMuted,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                'Packages de Pôle & Filières',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.bold,
                                  color: _selectedTab == 1
                                      ? AppColors.textDark
                                      : AppColors.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // =================================================================
            // CONTENU ONGLET 0 : FORMULES SOLO (À LA CARTE)
            // =================================================================
            if (_selectedTab == 0) ...[
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.2)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded,
                        size: 20, color: AppColors.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isTechnique
                            ? 'Filières Techniques & Professionnelles (LTNOB, Léconi, Bikélé, CET dès la 4e) : Paliers Héron (Gratuit), Léonard de Vinci (${MobileMoneyPaymentConfig.formatFcfaShort(cfg.techEssentielPriceFcfa)}/mois) et Gustave Eiffel (${MobileMoneyPaymentConfig.formatFcfaShort(cfg.techConfortPriceFcfa)}/mois). Minimum légal de ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.techEssentielPriceFcfa)} respecté pour les paliers payants.'
                            : (normalizedDiscipline == 'science'
                                ? 'Pôle Sciences (Maths, Physique-Chimie & SVT) : choisis une formule pour ouvrir directement l’espace scientifique et vérifier son contenu (Thalès & Pythagore gratuit, Archimède ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.platonPriceFcfa)}, Isaac Newton ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.aristotePriceFcfa)}).'
                                : 'Philo Pocket est le vaisseau amiral 100% indépendant : la Philosophie ne se mélange à aucune autre matière et fonctionne en solo avec ses 3 paliers d\'excellence (Socrate gratuit, Platon ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.platonPriceFcfa)}, Aristote ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.aristotePriceFcfa)}). Retrouvez les autres matières réunies par pôles dans l\'onglet Packages ci-contre.'),
                        style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.textDark,
                            height: 1.3),
                      ),
                    ),
                  ],
                ),
              ),
              Builder(builder: (context) {
                final isSocrateCard = tier1Key == 'socrate';
                bool hasPaidSocrate = false;
                if (isSocrateCard) {
                  try {
                    final st = ProviderScope.containerOf(
                      context,
                      listen: false,
                    ).read(studentProvider);
                    hasPaidSocrate = st.hasFullAccess ||
                        SocrateAccessPolicy.hasPaidSocrateInscription(
                          st.activePalierKeys,
                        );
                  } catch (_) {}
                }
                return _buildSubscriptionCard(
                  context,
                  title: tier1Name,
                  subtitle: isSocrateCard
                      ? 'Transition vers inscription annuelle unique'
                      : tier1Subtitle,
                  price: isSocrateCard ? 'Cours gratuit' : tier1Price,
                  billingPeriod: null,
                  badgeText: isSocrateCard
                      ? 'COURS GRATUIT · TRANSITION'
                      : null,
                  color: isSocrateCard ? const Color(0xFF64748B) : tier1Color,
                  icon: tier1Icon,
                  tierKey: tier1Key,
                  amountFcfa: 0,
                  isSocrateTransition: isSocrateCard,
                  hasPaidSocrateInscription: hasPaidSocrate,
                  socrateFeeMention: isSocrateCard
                      ? SocrateAccessPolicy.shortFeeMention(
                          feeFcfa: cfg.socrateInscriptionPriceFcfa,
                          effectiveDate: cfg.effectiveSocrateDate,
                        )
                      : null,
                  features: tier1Features,
                );
              }),
              _buildSubscriptionCard(
                context,
                title: tier2Name,
                subtitle: tier2Subtitle,
                price: tier2Price,
                billingPeriod: null,
                color: tier2Color,
                icon: tier2Icon,
                isPopular: true,
                badgeText: tier2Badge,
                tierKey: tier2Key,
                amountFcfa: tier2Amount,
                enableDurationPicker: true,
                features: tier2Features,
              ),
              if (showTier3)
                _buildSubscriptionCard(
                  context,
                  title: tier3Name,
                  subtitle: tier3Subtitle,
                  price: tier3Price,
                  billingPeriod: null,
                  color: tier3Color,
                  icon: tier3Icon,
                  badgeText: tier3Badge,
                  tierKey: tier3Key,
                  amountFcfa: tier3Amount,
                  enableDurationPicker: true,
                  features: tier3Features,
                ),
            ],

            // =================================================================
            // CONTENU ONGLET 1 : PACKAGES & BUNDLES (OFFRES GROUPÉES)
            // =================================================================
            if (_selectedTab == 1) ...[
              // Information pedagogique sur les Poles
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFD97706).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                      color: const Color(0xFFD97706).withValues(alpha: 0.25)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.stars_rounded,
                        color: Color(0xFFD97706), size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Pôles d\'Excellence & Filières : Choisissez votre pack mutualisé (Sciences, Littérature & Langues, Économie, ou Technique & Pro). En enseignement général, il n\'y a que deux tarifs pour deux paliers : ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.platonPriceFcfa)} et ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.aristotePriceFcfa)} (seuls la Philo et les Sciences ont 2 paliers en raison des niveaux de difficulté ; la Littérature et l\'Éco ont un palier unique à ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.poleUniquePriceFcfa)}). Seules les matières du Technique sont à ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.techEssentielPriceFcfa)} et ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.techConfortPriceFcfa)}. Philo Pocket reste 100% solo et indépendant dans le 1er onglet.',
                        style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.textDark,
                            height: 1.3),
                      ),
                    ),
                  ],
                ),
              ),

              // ===============================================================
              // 1. PÔLE SCIENCES (SÉRIES C & D) : 2 PALIERS PAYANTS (2 500 & 5 000 F)
              // ===============================================================
              _buildSectionHeader(
                title: '🔬 PÔLE SCIENCES (SÉRIES C & D)',
                subtitle:
                    'Mathématiques + Physique-Chimie + S.V.T. mutualisées (2 Paliers)',
                icon: Icons.science_rounded,
                color: const Color(0xFF00897B),
              ),

              // Palier Essentiel Sciences (2 500 FCFA / mois)
              _buildSubscriptionCard(
                context,
                title: 'Pôle Sciences · Palier Essentiel (Galilée & Newton)',
                subtitle:
                    'Socle scientifique renforcé sur les 3 matières du pôle',
                price: '${MobileMoneyPaymentConfig.formatFcfa(cfg.platonPriceFcfa)} / mois',
                billingPeriod:
                    'Maths + Physique-Chimie + SVT réunies (${MobileMoneyPaymentConfig.formatFcfa(cfg.platonPriceFcfa)} / mois)',
                badgeText: 'PÔLE SCIENCES · ESSENTIEL',
                color: const Color(0xFF00897B),
                icon: Icons.science_rounded,
                tierKey: 'pack_pole_sciences_essentiel',
                amountFcfa: cfg.platonPriceFcfa,
                enableDurationPicker: true,
                features: [
                  'Débloque les 3 matières phares du Bac scientifique (Maths, Physique-Chimie, SVT)',
                  'Formulaires complets & synthèses de cours conformes IPN',
                  'TD d\'exercices résolus et méthodes de raisonnement scientifique',
                  'ALECKSE IA tuteur scientifique polyvalent (40 requêtes / jour sur les 3 matières)',
                  'Quiz d\'auto-évaluation réguliers par chapitre',
                  'Académie EVA : Statut Disciple des Sciences & Crédits EVA x2',
                ],
              ),

              // Palier Confort Sciences (5 000 FCFA / mois)
              _buildSubscriptionCard(
                context,
                title: 'Pôle Sciences · Palier Confort (Albert Einstein)',
                subtitle:
                    'Préparation d\'excellence intégrale au Baccalauréat C & D',
                price: '${MobileMoneyPaymentConfig.formatFcfa(cfg.aristotePriceFcfa)} / mois',
                billingPeriod:
                    'Toutes les matières scientifiques en formule d\'excellence',
                badgeText: 'PÔLE SCIENCES · CONFORT (EXCELLENCE)',
                isPopular: true,
                color: AppColors.aristoteViolet,
                icon: Icons.military_tech_rounded,
                tierKey: 'pack_pole_sciences_confort',
                amountFcfa: cfg.aristotePriceFcfa,
                enableDurationPicker: true,
                features: [
                  'Tout le contenu Essentiel Sciences',
                  'Annales officielles résolues du Baccalauréat C & D gabonais',
                  'Problèmes de synthèse avancés & simulations d\'épreuves types',
                  'ALECKSE IA résolveur d\'exercices pas-à-pas (150 requêtes / jour)',
                  'Protocoles d\'expérimentation & fiches d\'analyses de graphiques',
                  'Mode hors-ligne complet pour réviser sans connexion Internet',
                  'Académie EVA : Statut Maître des Sciences & Badges d\'Excellence certifiés',
                ],
              ),

              // ===============================================================
              // 2. PÔLE LITTÉRATURE & LANGUES (SÉRIES A & COLLÈGE) : PALIER UNIQUE 2 500 F
              // ===============================================================
              _buildSectionHeader(
                title: '📚 PÔLE LITTÉRATURE ET LANGUES',
                subtitle:
                    'Français, Anglais, Espagnol, Allemand, Chinois, Arabe + Fang, Punu, Myènè (${MobileMoneyPaymentConfig.formatFcfa(cfg.poleUniquePriceFcfa)}/mois)',
                icon: Icons.menu_book_rounded,
                color: const Color(0xFFE65100),
              ),

              // Palier Unique Littéraire & Langues (2 500 FCFA / mois)
              _buildSubscriptionCard(
                context,
                title:
                    'Pôle Littérature et Langues · Palier Unique',
                subtitle:
                    'Méthodes littéraires, LV1/LV2 & langues nationales du Gabon',
                price: '${MobileMoneyPaymentConfig.formatFcfa(cfg.poleUniquePriceFcfa)} / mois',
                billingPeriod:
                    'Français · LV (Chinois, Arabe…) · Fang, Punu, Myènè réunis',
                badgeText: 'PÔLE LITTÉRATURE ET LANGUES · PALIER UNIQUE ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.poleUniquePriceFcfa)}',
                color: const Color(0xFFE65100),
                icon: Icons.menu_book_rounded,
                tierKey: 'pack_pole_litteraire',
                amountFcfa: cfg.poleUniquePriceFcfa,
                enableDurationPicker: true,
                features: [
                  'Synthèses intégrales des œuvres littéraires au programme IPN',
                  'Méthodologie guidée du commentaire composé & de la dissertation',
                  'Modèles rédigés de dissertations d\'excellence avec citations clés',
                  'Grammaire, lexique et oralité : Anglais, Espagnol, Allemand, Chinois, Arabe, Fang, Punu, Myènè',
                  'Annales officielles corrigées du Baccalauréat Série A gabonais',
                  'Simulations d\'épreuves écrites et orales de langues vivantes',
                  'ALECKSE IA spécialiste en expression écrite et argumentation',
                  'Mode hors-ligne complet pour réviser sans connexion Internet',
                  'Académie EVA : Statut Disciple des Lettres & Badges d\'Éloquence',
                ],
              ),

              // ===============================================================
              // 3. PÔLE ÉCONOMIQUE & SCIENCES HUMAINES (SÉRIE B) : PALIER UNIQUE 2 500 F
              // ===============================================================
              _buildSectionHeader(
                title: '📈 PÔLE ÉCONOMIQUE & SCIENCES HUMAINES (SÉRIE B)',
                subtitle:
                    'Histoire-Géographie + Économie (S.E.S) (Palier Unique : ${MobileMoneyPaymentConfig.formatFcfa(cfg.poleUniquePriceFcfa)}/mois)',
                icon: Icons.trending_up_rounded,
                color: const Color(0xFF2E7D32),
              ),

              // Palier Unique Éco & Humain (2 500 FCFA / mois)
              _buildSubscriptionCard(
                context,
                title:
                    'Pôle Éco & Humain · Palier Unique (Adam Smith & Keynes)',
                subtitle:
                    'Analyse économique approfondie & maîtrise du Baccalauréat Série B',
                price: '${MobileMoneyPaymentConfig.formatFcfa(cfg.poleUniquePriceFcfa)} / mois',
                billingPeriod: 'Histoire-Géographie + S.E.S incluses',
                badgeText: 'PÔLE ÉCO & HUMAIN · PALIER UNIQUE ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.poleUniquePriceFcfa)}',
                color: const Color(0xFF2E7D32),
                icon: Icons.trending_up_rounded,
                tierKey: 'pack_pole_eco',
                amountFcfa: cfg.poleUniquePriceFcfa,
                enableDurationPicker: true,
                features: [
                  'Définitions macroéconomiques & fiches IPN en sciences économiques',
                  'Repères historiques essentiels, frises chronologiques & cartes du Gabon',
                  'Méthodologie du raisonnement économique et du commentaire de documents',
                  'Annales officielles résolues du Bac B gabonais (Économie & Histoire-Géo)',
                  'Études de cas économiques contemporaines et dissertations modèles',
                  'Analyses approfondies des mutations socio-économiques internationales',
                  'ALECKSE IA pour structurer vos plans et argumentaires économiques',
                  'Mode hors-ligne complet',
                  'Académie EVA : Statut Disciple Éco & Badges de Rigueur d\'Analyse',
                ],
              ),

              // ===============================================================
              // 4. FILIÈRES TECHNIQUES & PROFESSIONNELLES (LYCÉES TECH & CET)
              // ===============================================================
              _buildSectionHeader(
                title: '⚙️ FILIÈRES TECHNIQUES & PROFESSIONNELLES',
                subtitle:
                    'Lycées Techniques (LTNOB, Léconi, Bikélé, Nkok...) & CET (Dès la 4e de métier)',
                icon: Icons.precision_manufacturing_rounded,
                color: const Color(0xFF1E3A8A),
              ),

              // Palier Léonard de Vinci (3 000 FCFA / mois - min strict)
              _buildSubscriptionCard(
                context,
                title:
                    'Filières Tech · Palier Léonard de Vinci (Essentiel Pro)',
                subtitle:
                    'Cours théoriques & technologiques de filière (Minimum strict ${MobileMoneyPaymentConfig.formatFcfaShort(cfg.techEssentielPriceFcfa)})',
                price: '${MobileMoneyPaymentConfig.formatFcfa(cfg.techEssentielPriceFcfa)} / mois',
                billingPeriod:
                    'Mensuel · Minimum strict de ${MobileMoneyPaymentConfig.formatFcfa(cfg.techEssentielPriceFcfa)} respecté',
                badgeText: 'MIN. STRICT ${MobileMoneyPaymentConfig.formatFcfa(cfg.techEssentielPriceFcfa)} (PRO)',
                color: const Color(0xFF0284C7),
                icon: Icons.precision_manufacturing_rounded,
                tierKey: 'leonard_de_vinci',
                amountFcfa: cfg.techEssentielPriceFcfa,
                isTechnique: true,
                enableDurationPicker: true,
                features: [
                  'Cours technologiques complets (STI, STL, STMG, CET dès la 4e de métier)',
                  'Schémas techniques industriels, cotations & plans normalisés',
                  'ALECKSE IA Assistant Technique spécialisé d\'atelier',
                  'QCM industriels & situations-problèmes d\'atelier',
                  'Renouvellement mensuel sans engagement',
                  'Académie EVA : Statut Disciple Pro & Crédits EVA x2',
                ],
              ),

              // Palier Gustave Eiffel (6 000 FCFA / mois)
              _buildSubscriptionCard(
                context,
                title:
                    'Filières Tech · Palier Gustave Eiffel (Confort & Ateliers TP)',
                subtitle:
                    'Pratique intensive en atelier & protocoles de travaux pratiques',
                price: '${MobileMoneyPaymentConfig.formatFcfa(cfg.techConfortPriceFcfa)} / mois',
                billingPeriod: 'Mensuel · Formule atelier d\'excellence',
                badgeText: 'ATELIERS & TRAVAUX PRATIQUES',
                color: const Color(0xFF1E3A8A),
                icon: Icons.engineering_rounded,
                tierKey: 'gustave_eiffel',
                amountFcfa: cfg.techConfortPriceFcfa,
                isTechnique: true,
                enableDurationPicker: true,
                features: [
                  'Tout le contenu Léonard de Vinci',
                  'Guides complets de Travaux Pratiques (TP) & protocoles d\'atelier',
                  'Annales officielles corrigées du Baccalauréat Technologique (CGBT) & CAP',
                  'Préparation aux épreuves pratiques (LTNOB, Léconi, Bikélé, Nkok)',
                  'Correction IA pas-à-pas des calculs appliqués, RDM et schémas',
                  'Mode hors-ligne pour réviser à l\'atelier sans connexion Internet',
                  'Académie EVA : Statut Maître Technique & Badges d\'Excellence d\'atelier',
                ],
              ),

              // Pack Filière Complète All-in-One (6 000 FCFA / mois)
              _buildSubscriptionCard(
                context,
                title: 'Pack Filière Intégrale (All-in-One Technique)',
                subtitle:
                    'Toutes les matières techniques + enseignement général de la série',
                price: '${MobileMoneyPaymentConfig.formatFcfa(cfg.techConfortPriceFcfa)} / mois',
                billingPeriod: 'Toutes les matières de la filière incluses',
                badgeText: 'FORMULE TOUT-EN-UN COMPLÈTE',
                color: const Color(0xFFD97706),
                icon: Icons.account_tree_rounded,
                tierKey: 'pack_technique_filiere',
                amountFcfa: cfg.techConfortPriceFcfa,
                isTechnique: true,
                enableDurationPicker: true,
                features: [
                  'Débloque 100% des matières de votre filière (STI, STL, STMG ou CET)',
                  'Matières technologiques ET matières générales (Maths appliquées, etc.)',
                  'Tuteur IA ALECKSE polyvalent sur l\'ensemble du cursus technique',
                  'Guides de Travaux Pratiques (TP) d\'atelier et protocoles',
                  'Rapports de compétences pour la famille',
                  'Académie EVA : Statut Maître de Filière & Trophée d\'Ingénierie',
                ],
              ),

              // Pack Trimestre Réussite Tech (6 000 × 3 = 18 000 − 15 % = 15 300 FCFA)
              Builder(builder: (context) {
                final normalTotal = cfg.techConfortPriceFcfa * 3;
                final savings = normalTotal - cfg.packTechTrimestrePriceFcfa;
                final pct = normalTotal > 0 && savings > 0
                    ? ((savings * 100) / normalTotal).round()
                    : 0;
                return _buildSubscriptionCard(
                  context,
                  title: 'Pack Trimestre Réussite Tech (3 Mois)',
                  subtitle:
                      'Forfait 90 jours pour sécuriser tout le trimestre en lycée technique',
                  originalPrice: savings > 0
                      ? MobileMoneyPaymentConfig.formatFcfa(normalTotal)
                      : null,
                  price:
                      '${MobileMoneyPaymentConfig.formatFcfa(cfg.packTechTrimestrePriceFcfa)} / trimestre',
                  discountBadge: savings > 0
                      ? '−$pct % · Économisez ${MobileMoneyPaymentConfig.formatFcfa(savings)}'
                      : null,
                  billingPeriod:
                      'Paiement unique pour 3 mois (Soit ${MobileMoneyPaymentConfig.formatFcfaShort((cfg.packTechTrimestrePriceFcfa / 3).round())}/mois)',
                  badgeText: 'FORFAIT 90 JOURS · −15 %',
                  color: const Color(0xFF059669),
                  icon: Icons.date_range_rounded,
                  tierKey: 'pack_technique_trimestre',
                  amountFcfa: cfg.packTechTrimestrePriceFcfa,
                  features: [
                    'Accès ininterrompu pendant 3 mois consécutifs (90 jours)',
                    'Toutes les matières de la filière incluses sans restriction',
                    'Préparation ciblée aux devoirs surveillés & compositions trimestrielles',
                    'Sujets types et protocoles de validation des compétences d\'atelier',
                    'Mode hors-ligne pour réviser à l\'atelier sans data',
                    'Académie EVA : Statut Élite Trimestriel & 500 Crédits EVA bonus',
                  ],
                );
              }),

              // Pack Annuel Examen d'État Tech (6 000 × 9 = 54 000 − 15 % = 45 900 FCFA)
              Builder(builder: (context) {
                final normalTotal = cfg.techConfortPriceFcfa * 9;
                final savings = normalTotal - cfg.packTechAnnuelPriceFcfa;
                final pct = normalTotal > 0 && savings > 0
                    ? ((savings * 100) / normalTotal).round()
                    : 0;
                return _buildSubscriptionCard(
                  context,
                  title: 'Pack Annuel Examen d\'État Tech (Bac Tech / CAP)',
                  subtitle:
                      'Abonnement annuel intégral jusqu\'aux épreuves pratiques et écrites du Bac ou CAP',
                  originalPrice: savings > 0
                      ? MobileMoneyPaymentConfig.formatFcfa(normalTotal)
                      : null,
                  price:
                      '${MobileMoneyPaymentConfig.formatFcfa(cfg.packTechAnnuelPriceFcfa)} / an',
                  discountBadge: savings > 0
                      ? '−$pct % · Économisez ${MobileMoneyPaymentConfig.formatFcfa(savings)}'
                      : null,
                  billingPeriod:
                      'Paiement unique pour 9 mois (Soit ${MobileMoneyPaymentConfig.formatFcfaShort((cfg.packTechAnnuelPriceFcfa / 9).round())}/mois)',
                  badgeText: 'PACK ANNUEL TECH · 9 MOIS · −15 %',
                  color: const Color(0xFF1E3A8A),
                  icon: Icons.workspace_premium_rounded,
                  tierKey: 'pack_technique_annuel',
                  amountFcfa: cfg.packTechAnnuelPriceFcfa,
                  features: [
                    'Accès garanti 9 mois (octobre à juillet, jusqu\'aux délibérations)',
                    'Toutes les annales officielles du CGBT & CAP avec corrigés ministériels',
                    'Coaching intensif aux épreuves pratiques (LTNOB, Léconi, Bikélé, Nkok)',
                    'Mode hors-ligne illimité et téléchargement de tous les cours',
                    'Assistance prioritaire ALECKSE IA 24h/24 jusqu\'au jour J',
                    'Académie EVA : Statut Major de Promotion Tech & Trophée Annuel d\'Or',
                  ],
                );
              }),

              // ===============================================================
              // 5. PACKS ANNUELS & MULTI-TRIMESTRES (ENSEIGNEMENT GÉNÉRAL)
              // ===============================================================
              _buildSectionHeader(
                title: '🎓 PACKS ANNUELS & TRIMESTRES (ENSEIGNEMENT GÉNÉRAL)',
                subtitle:
                    'Forfaits longue durée Confort (−15 % sur le montant global)',
                icon: Icons.school_rounded,
                color: AppColors.primary,
              ),

              // Pack Trimestre Réussite Général (5 000 × 3 = 15 000 − 15 % = 12 750 FCFA)
              Builder(builder: (context) {
                final normalTotal = cfg.aristotePriceFcfa * 3;
                final savings = normalTotal - cfg.packGeneralTrimestrePriceFcfa;
                final pct = normalTotal > 0 && savings > 0
                    ? ((savings * 100) / normalTotal).round()
                    : 0;
                return _buildSubscriptionCard(
                  context,
                  title: 'Pack Trimestre Réussite Général (3 Mois)',
                  subtitle:
                      'Couvre l\'intégralité d\'un trimestre scolaire en formule Confort',
                  originalPrice: savings > 0
                      ? MobileMoneyPaymentConfig.formatFcfa(normalTotal)
                      : null,
                  price:
                      '${MobileMoneyPaymentConfig.formatFcfa(cfg.packGeneralTrimestrePriceFcfa)} / trimestre',
                  discountBadge: savings > 0
                      ? '−$pct % · Économisez ${MobileMoneyPaymentConfig.formatFcfa(savings)}'
                      : null,
                  billingPeriod:
                      'Paiement unique pour 3 mois (Soit ${MobileMoneyPaymentConfig.formatFcfaShort((cfg.packGeneralTrimestrePriceFcfa / 3).round())}/mois)',
                  badgeText: 'FORFAIT 90 JOURS · −15 %',
                  color: AppColors.socrateGreen,
                  icon: Icons.date_range_rounded,
                  tierKey: 'pack_general_trimestre',
                  amountFcfa: cfg.packGeneralTrimestrePriceFcfa,
                  features: [
                    'Accès ininterrompu pendant 90 jours consécutifs',
                    'Devoirs surveillés types & compositions trimestrielles corrigées',
                    'ALECKSE IA Correcteur de copies et coaching méthodique',
                    'Relevé de notes et synthèse des compétences pour la famille',
                    'Académie EVA : Statut Élite Trimestriel & 500 Crédits EVA bonus',
                  ],
                );
              }),

              // Pack Annuel Examen d'État Bac Général (5 000 × 9 = 45 000 − 15 % = 38 250 FCFA)
              Builder(builder: (context) {
                final normalTotal = cfg.aristotePriceFcfa * 9;
                final savings = normalTotal - cfg.packGeneralAnnuelPriceFcfa;
                final pct = normalTotal > 0 && savings > 0
                    ? ((savings * 100) / normalTotal).round()
                    : 0;
                return _buildSubscriptionCard(
                  context,
                  title: 'Pack Annuel Examen d\'État (Bac Général - 9 Mois)',
                  subtitle:
                      'Abonnement annuel complet Confort pour toute l\'année scolaire (9 mois)',
                  originalPrice: savings > 0
                      ? MobileMoneyPaymentConfig.formatFcfa(normalTotal)
                      : null,
                  price:
                      '${MobileMoneyPaymentConfig.formatFcfa(cfg.packGeneralAnnuelPriceFcfa)} / an',
                  discountBadge: savings > 0
                      ? '−$pct % · Économisez ${MobileMoneyPaymentConfig.formatFcfa(savings)}'
                      : null,
                  billingPeriod:
                      'Paiement unique pour 9 mois (Soit ${MobileMoneyPaymentConfig.formatFcfaShort((cfg.packGeneralAnnuelPriceFcfa / 9).round())}/mois)',
                  badgeText: 'PACK ANNUEL · 9 MOIS · −15 %',
                  color: AppColors.aristoteViolet,
                  icon: Icons.military_tech_rounded,
                  tierKey: 'pack_general_annuel',
                  amountFcfa: cfg.packGeneralAnnuelPriceFcfa,
                  features: [
                    'Accès garanti pendant 9 mois jusqu\'aux délibérations du Bac',
                    'Toutes les annales officielles du Bac gabonais corrigées pas-à-pas',
                    'Mode hors-ligne complet et fiches imprimables',
                    'ALECKSE IA Grand Confort (150 requêtes / jour) pour réviser sans stress',
                    'Académie EVA : Statut Major de Promotion & Trophée Annuel d\'Or',
                  ],
                );
              }),
            ],
            const SizedBox(height: 12),
            const LegalIndependenceFooter(),
          ],
        ),
          ),
        ),
      ),
    );
  }
}
