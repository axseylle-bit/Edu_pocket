import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/supabase_service.dart';
import '../../modules/payments/mobile_money_numbers_card.dart';
import '../../modules/payments/payment_settings_service.dart';

class MobileMoneyPaymentModal extends StatefulWidget {
  static final RegExp airtelPhoneRegex =
      RegExp(r'^(241)?0?(74|76|77)[0-9]{6}$');
  static final RegExp moovPhoneRegex =
      RegExp(r'^(241)?0?(60|62|65|66)[0-9]{6}$');
  static final RegExp gabonPhoneRegex =
      RegExp(r'^(241)?0?(60|62|65|66|74|76|77)[0-9]{6}$');

  /// Valide que le numéro gabonais saisi appartient bien à l'opérateur choisi
  /// (ARCEP Gabon : Airtel 074/076/077, Moov 060/062/065/066).
  static String? validatePhoneForOperator(String? value, String operateur) {
    final digits = (value ?? '').replaceAll(RegExp(r'[\s\-\+]'), '');
    if (digits.isEmpty) {
      return 'Veuillez saisir le numéro ayant effectué le dépôt.';
    }
    if (!gabonPhoneRegex.hasMatch(digits)) {
      return operateur == 'moov'
          ? 'Numéro Moov invalide (ex : 066 12 34 56).'
          : 'Numéro Airtel invalide (ex : 077 12 34 56).';
    }
    if (operateur == 'airtel' && !airtelPhoneRegex.hasMatch(digits)) {
      return 'Pour Airtel Money, saisissez un numéro Airtel (074, 076 ou 077).';
    }
    if (operateur == 'moov' && !moovPhoneRegex.hasMatch(digits)) {
      return 'Pour Moov Money, saisissez un numéro Moov (060, 062, 065 ou 066).';
    }
    return null;
  }

  final String tierTitle;
  final String tierKey;
  final int amountFcfa;
  final VoidCallback onSuccess;
  final Map<String, dynamic>? metadata;
  final void Function(String? paymentId)? onPaymentSubmitted;

  const MobileMoneyPaymentModal({
    super.key,
    required this.tierTitle,
    required this.tierKey,
    required this.amountFcfa,
    required this.onSuccess,
    this.metadata,
    this.onPaymentSubmitted,
  });

  static Future<void> show(
    BuildContext context, {
    required String tierTitle,
    required String tierKey,
    required int amountFcfa,
    required VoidCallback onSuccess,
    Map<String, dynamic>? metadata,
    void Function(String? paymentId)? onPaymentSubmitted,
  }) {
    if (SupabaseService().hasFullAdminAccess) {
      onPaymentSubmitted?.call(null);
      onSuccess();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Mode Super Admin : $tierTitle déjà débloqué sans paiement.'),
            backgroundColor: AppColors.primary,
          ),
        );
      }
      return Future.value();
    }
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => MobileMoneyPaymentModal(
        tierTitle: tierTitle,
        tierKey: tierKey,
        amountFcfa: amountFcfa,
        onSuccess: onSuccess,
        metadata: metadata,
        onPaymentSubmitted: onPaymentSubmitted,
      ),
    );
  }

  @override
  State<MobileMoneyPaymentModal> createState() =>
      _MobileMoneyPaymentModalState();
}

class _MobileMoneyPaymentModalState extends State<MobileMoneyPaymentModal> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _referenceController = TextEditingController();

  String _operateur = 'airtel';
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _phoneController.dispose();
    _referenceController.dispose();
    super.dispose();
  }

  String _mapSubmissionError(Object error) {
    if (error is PostgrestException) {
      final code = (error.code ?? '').trim();
      if (code == '23505') {
        return 'Cette référence de transaction a déjà été soumise.';
      }
      if (code == '42501') {
        return 'Demande refusée : vérifiez le numéro gabonais ou attendez la validation de vos demandes en cours (max 5 en attente).';
      }
      if (code == '23503') {
        return 'Votre profil utilisateur n’est pas encore synchronisé (code 23503). Déconnectez-vous puis reconnectez-vous.';
      }
      if (code == '42P17') {
        return 'Configuration serveur de paiement à mettre à jour (code 42P17).';
      }
      if (code.isNotEmpty) {
        return 'Enregistrement refusé par le serveur (code $code). Réessayez ou signalez ce code.';
      }
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Impossible d’enregistrer la demande. Vérifiez votre connexion Internet puis réessayez.';
  }

  Future<void> _submitPayment() async {
    if (_isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    final phoneText = _phoneController.text.trim();
    final refUpper = _referenceController.text.trim().toUpperCase();

    try {
      final paymentId = await SupabaseService().enregistrerPaiementMobileMoney(
        referenceTransaction: refUpper,
        operateur: _operateur,
        numeroTelephone: phoneText,
        montant: widget.amountFcfa,
        palierKey: widget.tierKey,
        metadata: widget.metadata,
      );

      if (!mounted) return;
      final messenger = ScaffoldMessenger.maybeOf(context);
      Navigator.of(context).pop();
      messenger?.showSnackBar(
        SnackBar(
          content: Text(
            'Demande enregistrée (réf. $refUpper). Votre formule ${widget.tierTitle} sera activée après vérification du dépôt.',
          ),
          backgroundColor: AppColors.primary,
          duration: const Duration(seconds: 5),
        ),
      );
      widget.onPaymentSubmitted?.call(paymentId);
      widget.onSuccess();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = _mapSubmissionError(e);
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final keyboardInset = mediaQuery.viewInsets.bottom;
    final availableHeight = mediaQuery.size.height - mediaQuery.padding.top;
    final maxSheetHeight = (availableHeight * 0.92).clamp(320.0, double.infinity);

    final baseTheme = Theme.of(context);
    final lightModalTheme = baseTheme.copyWith(
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ).copyWith(
        primary: AppColors.primary,
        surface: Colors.white,
        onSurface: AppColors.textDark,
        onSurfaceVariant: const Color(0xFF4B5563),
      ),
      iconTheme: const IconThemeData(color: AppColors.textDark),
      textTheme: baseTheme.textTheme.apply(
        bodyColor: AppColors.textDark,
        displayColor: AppColors.textDark,
      ),
    );

    return Theme(
      data: lightModalTheme,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxSheetHeight),
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 12, 4),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Mobile Money (Gabon)',
                              overflow: TextOverflow.ellipsis,
                              style: lightModalTheme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.close_rounded,
                              color: Color(0xFF4B5563),
                            ),
                            onPressed: _isSubmitting
                                ? null
                                : () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              Flexible(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(
                    20,
                    4,
                    20,
                    24 + keyboardInset,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Formule ${widget.tierTitle}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        MobileMoneyPaymentConfig.formatFcfa(widget.amountFcfa),
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Étape 1 / 2 · Effectuez votre dépôt',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.22),
                    ),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Ouvrez d’abord votre menu ou application Airtel Money / Moov Money pour faire le transfert. Ne saisissez jamais votre code secret ici.',
                          style: TextStyle(
                            fontSize: 11.5,
                            height: 1.35,
                            color: Color(0xFF1F2937),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                MobileMoneyNumbersCard(
                  highlightedAmountFcfa: widget.amountFcfa,
                  planLabel: 'Formule ${widget.tierTitle}',
                  compact: true,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Étape 2 / 2 · Confirmez votre transfert',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Opérateur utilisé pour le dépôt',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        child: ChoiceChip(
                          label: const Text(
                            'Airtel Money',
                            overflow: TextOverflow.ellipsis,
                          ),
                          selected: _operateur == 'airtel',
                          onSelected: _isSubmitting
                              ? null
                              : (_) {
                                  setState(() => _operateur = 'airtel');
                                  if (_phoneController.text.isNotEmpty) {
                                    _formKey.currentState?.validate();
                                  }
                                },
                          backgroundColor: const Color(0xFFF3F4F6),
                          selectedColor: const Color(0xFFFFE5E8),
                          checkmarkColor: const Color(0xFFB91C1C),
                          side: BorderSide(
                            color: _operateur == 'airtel'
                                ? const Color(0xFFD90429)
                                : const Color(0xFFD1D5DB),
                            width: _operateur == 'airtel' ? 1.4 : 1.0,
                          ),
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _operateur == 'airtel'
                                ? const Color(0xFF991B1B)
                                : const Color(0xFF1F2937),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        child: ChoiceChip(
                          label: const Text(
                            'Moov Money',
                            overflow: TextOverflow.ellipsis,
                          ),
                          selected: _operateur == 'moov',
                          onSelected: _isSubmitting
                              ? null
                              : (_) {
                                  setState(() => _operateur = 'moov');
                                  if (_phoneController.text.isNotEmpty) {
                                    _formKey.currentState?.validate();
                                  }
                                },
                          backgroundColor: const Color(0xFFF3F4F6),
                          selectedColor: const Color(0xFFE0F2FE),
                          checkmarkColor: const Color(0xFF0055A4),
                          side: BorderSide(
                            color: _operateur == 'moov'
                                ? const Color(0xFF0055A4)
                                : const Color(0xFFD1D5DB),
                            width: _operateur == 'moov' ? 1.4 : 1.0,
                          ),
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _operateur == 'moov'
                                ? const Color(0xFF004080)
                                : const Color(0xFF1F2937),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _phoneController,
                  enabled: !_isSubmitting,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  scrollPadding: const EdgeInsets.only(bottom: 120),
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFFFAFAFA),
                    labelText: _operateur == 'moov'
                        ? 'Votre numéro Moov Money'
                        : 'Votre numéro Airtel Money',
                    labelStyle: const TextStyle(color: Color(0xFF374151)),
                    hintText: _operateur == 'moov'
                        ? 'Ex : 066 12 34 56 (060, 062, 065, 066)'
                        : 'Ex : 077 12 34 56 (074, 076, 077)',
                    hintStyle: const TextStyle(color: Color(0xFF6B7280)),
                    prefixIcon: const Icon(
                      Icons.phone_android_rounded,
                      color: Color(0xFF4B5563),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF9CA3AF)),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      MobileMoneyPaymentModal.validatePhoneForOperator(
                    value,
                    _operateur,
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _referenceController,
                  enabled: !_isSubmitting,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.done,
                  scrollPadding: const EdgeInsets.only(bottom: 140),
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFFFAFAFA),
                    labelText: 'Référence du SMS de transfert',
                    labelStyle: const TextStyle(color: Color(0xFF374151)),
                    hintText: _operateur == 'moov'
                        ? 'Ex : MP261223.1422.B67890'
                        : 'Ex : PP261223.0745.A12345',
                    hintStyle: const TextStyle(color: Color(0xFF6B7280)),
                    helperText:
                        'Code indiqué après « Ref : », « ID : » ou « ID Transaction : » dans le SMS reçu après votre transfert. Aucune photo requise.',
                    helperMaxLines: 3,
                    helperStyle: const TextStyle(
                      color: Color(0xFF4B5563),
                      fontSize: 11.5,
                    ),
                    prefixIcon: const Icon(
                      Icons.receipt_long_rounded,
                      color: Color(0xFF4B5563),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF9CA3AF)),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    final ref = (value ?? '').trim();
                    if (ref.length < 4 || ref.length > 64) {
                      return 'Saisissez la référence du SMS (4 à 64 caractères).';
                    }
                    return null;
                  },
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.error_outline_rounded,
                          color: Colors.red.shade700,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: Colors.red.shade900,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: _isSubmitting ? null : _submitPayment,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.send_rounded),
                  label: Text(
                    _isSubmitting
                        ? 'Enregistrement...'
                        : 'Envoyer ma référence de dépôt',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                TextButton(
                  onPressed: _isSubmitting
                      ? null
                      : () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF374151),
                  ),
                  child: const Text('Plus tard'),
                ),
                const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
