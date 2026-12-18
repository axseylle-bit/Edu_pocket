import 'package:flutter/foundation.dart';
import '../../core/services/supabase_service.dart';

/// Paramètres de paiement Mobile Money et tarifs chargés dynamiquement depuis
/// `public.app_settings` (avec repli garanti sur les valeurs officielles).
class MobileMoneyPaymentConfig {
  final String airtelMoneyNumber;
  final String moovMoneyNumber;
  final int platonPriceFcfa;
  final int aristotePriceFcfa;

  const MobileMoneyPaymentConfig({
    this.airtelMoneyNumber = defaultAirtelMoneyNumber,
    this.moovMoneyNumber = defaultMoovMoneyNumber,
    this.platonPriceFcfa = defaultPlatonPriceFcfa,
    this.aristotePriceFcfa = defaultAristotePriceFcfa,
  });

  static const String defaultAirtelMoneyNumber = '077 14 19 12';
  static const String defaultMoovMoneyNumber = '066 61 53 99';
  static const int defaultPlatonPriceFcfa = 2500;
  static const int defaultAristotePriceFcfa = 5000;

  String get airtelRawDigits =>
      airtelMoneyNumber.replaceAll(RegExp(r'\s+'), '');
  String get moovRawDigits =>
      moovMoneyNumber.replaceAll(RegExp(r'\s+'), '');

  static String formatFcfa(int amount) {
    final s = amount.toString();
    if (s.length <= 3) return '$s FCFA';
    return '${s.substring(0, s.length - 3)} ${s.substring(s.length - 3)} FCFA';
  }
}

class PaymentSettingsService {
  static final PaymentSettingsService _instance =
      PaymentSettingsService._internal();
  factory PaymentSettingsService() => _instance;
  PaymentSettingsService._internal();

  MobileMoneyPaymentConfig _cached = const MobileMoneyPaymentConfig();
  bool _hasLoadedFromDb = false;

  MobileMoneyPaymentConfig get currentConfig => _cached;

  Future<MobileMoneyPaymentConfig> fetchConfig({bool forceRefresh = false}) async {
    if (_hasLoadedFromDb && !forceRefresh) {
      return _cached;
    }

    try {
      final rows = await SupabaseService()
          .client
          .from('app_settings')
          .select('key, value')
          .inFilter('key', const [
        'AIRTEL_MONEY_NUMBER',
        'MOOV_MONEY_NUMBER',
        'PLATON_PRICE_FCFA',
        'ARISTOTE_PRICE_FCFA',
      ]);

      String airtel = MobileMoneyPaymentConfig.defaultAirtelMoneyNumber;
      String moov = MobileMoneyPaymentConfig.defaultMoovMoneyNumber;
      int platon = MobileMoneyPaymentConfig.defaultPlatonPriceFcfa;
      int aristote = MobileMoneyPaymentConfig.defaultAristotePriceFcfa;

      for (final raw in (rows as List)) {
        final key = (raw['key'] ?? '').toString().trim().toUpperCase();
        final value = (raw['value'] ?? '').toString().trim();
        if (value.isEmpty) continue;
        switch (key) {
          case 'AIRTEL_MONEY_NUMBER':
            airtel = value;
            break;
          case 'MOOV_MONEY_NUMBER':
            moov = value;
            break;
          case 'PLATON_PRICE_FCFA':
            platon = int.tryParse(value.replaceAll(RegExp(r'[^0-9]'), '')) ??
                platon;
            break;
          case 'ARISTOTE_PRICE_FCFA':
            aristote = int.tryParse(value.replaceAll(RegExp(r'[^0-9]'), '')) ??
                aristote;
            break;
        }
      }

      _cached = MobileMoneyPaymentConfig(
        airtelMoneyNumber: airtel,
        moovMoneyNumber: moov,
        platonPriceFcfa: platon,
        aristotePriceFcfa: aristote,
      );
      _hasLoadedFromDb = true;
    } catch (e) {
      debugPrint('Lecture app_settings Mobile Money indisponible (repli actif): $e');
    }

    return _cached;
  }
}
