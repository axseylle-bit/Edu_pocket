import 'package:flutter/foundation.dart';
import '../../core/services/supabase_service.dart';

/// Paramètres de paiement Mobile Money et tarifs chargés dynamiquement depuis
/// `public.app_settings` (avec repli garanti sur les valeurs officielles).
class MobileMoneyPaymentConfig {
  final String airtelMoneyNumber;
  final String moovMoneyNumber;
  final int socrateInscriptionPriceFcfa;
  final DateTime? socrateInscriptionEffectiveDate;
  final int platonPriceFcfa;
  final int aristotePriceFcfa;
  final int passBacBlancPriceFcfa;
  final int passBepcBlancPriceFcfa;
  final int poleUniquePriceFcfa;
  final int techEssentielPriceFcfa;
  final int techConfortPriceFcfa;
  final int packGeneralTrimestrePriceFcfa;
  final int packGeneralAnnuelPriceFcfa;
  final int packTechTrimestrePriceFcfa;
  final int packTechAnnuelPriceFcfa;

  const MobileMoneyPaymentConfig({
    this.airtelMoneyNumber = defaultAirtelMoneyNumber,
    this.moovMoneyNumber = defaultMoovMoneyNumber,
    this.socrateInscriptionPriceFcfa = defaultSocrateInscriptionPriceFcfa,
    this.socrateInscriptionEffectiveDate,
    this.platonPriceFcfa = defaultPlatonPriceFcfa,
    this.aristotePriceFcfa = defaultAristotePriceFcfa,
    this.passBacBlancPriceFcfa = defaultPassBacBlancPriceFcfa,
    this.passBepcBlancPriceFcfa = defaultPassBepcBlancPriceFcfa,
    this.poleUniquePriceFcfa = defaultPoleUniquePriceFcfa,
    this.techEssentielPriceFcfa = defaultTechEssentielPriceFcfa,
    this.techConfortPriceFcfa = defaultTechConfortPriceFcfa,
    this.packGeneralTrimestrePriceFcfa = defaultPackGeneralTrimestrePriceFcfa,
    this.packGeneralAnnuelPriceFcfa = defaultPackGeneralAnnuelPriceFcfa,
    this.packTechTrimestrePriceFcfa = defaultPackTechTrimestrePriceFcfa,
    this.packTechAnnuelPriceFcfa = defaultPackTechAnnuelPriceFcfa,
  });

  static const String defaultAirtelMoneyNumber = '077 14 19 12';
  static const String defaultMoovMoneyNumber = '066 61 53 99';
  static const int defaultSocrateInscriptionPriceFcfa = 1000;
  static const String defaultSocrateInscriptionEffectiveIso = '2026-12-29';
  static const int defaultPlatonPriceFcfa = 2500;
  static const int defaultAristotePriceFcfa = 5000;
  static const int defaultPassBacBlancPriceFcfa = 3500;
  static const int defaultPassBepcBlancPriceFcfa = 2500;
  static const int defaultPoleUniquePriceFcfa = 2500;
  static const int defaultTechEssentielPriceFcfa = 3000;
  static const int defaultTechConfortPriceFcfa = 6000;
  // Packs longue durée : tarif mensuel Confort × durée (3, 6 ou 9 mois) avec −15 %
  static const int defaultPackDiscountPercent = 15;
  static const int defaultPackGeneralTrimestrePriceFcfa = 12750; // 5 000 × 3 − 15 %
  static const int defaultPackGeneralAnnuelPriceFcfa = 38250; // 5 000 × 9 − 15 %
  static const int defaultPackTechTrimestrePriceFcfa = 15300; // 6 000 × 3 − 15 %
  static const int defaultPackTechAnnuelPriceFcfa = 45900; // 6 000 × 9 − 15 %

  /// Calcule le prix remisé d'un pack longue durée (3, 6 ou 9 mois),
  /// arrondi aux 50 FCFA près.
  static int discountedPackPrice(
    int monthlyPriceFcfa,
    int months, {
    int discountPercent = defaultPackDiscountPercent,
    int roundToNearest = 50,
  }) {
    if (months <= 1) return monthlyPriceFcfa;
    final normalTotal = monthlyPriceFcfa * months;
    final rawDiscounted = (normalTotal * (100 - discountPercent)) / 100.0;
    if (roundToNearest <= 1) return rawDiscounted.round();
    return (rawDiscounted / roundToNearest).round() * roundToNearest;
  }

  /// Suffixe canonique de durée ajouté à la clé de palier pour le serveur.
  static String durationKeySuffix(int months) {
    switch (months) {
      case 3:
        return '_trimestre';
      case 6:
        return '_semestre';
      case 9:
        return '_annuel';
      default:
        return '';
    }
  }

  /// Libellé de période affiché sur une carte selon la durée choisie.
  static String durationPeriodLabel(int months) {
    switch (months) {
      case 3:
        return 'trimestre';
      case 6:
        return 'semestre';
      case 9:
        return 'an (9 mois)';
      default:
        return 'mois';
    }
  }

  DateTime get effectiveSocrateDate =>
      socrateInscriptionEffectiveDate ??
      DateTime.parse(defaultSocrateInscriptionEffectiveIso);

  String get airtelRawDigits =>
      airtelMoneyNumber.replaceAll(RegExp(r'\s+'), '');
  String get moovRawDigits =>
      moovMoneyNumber.replaceAll(RegExp(r'\s+'), '');

  static String formatAmount(int amount) {
    final s = amount.toString();
    if (s.length <= 3) return s;
    return '${s.substring(0, s.length - 3)} ${s.substring(s.length - 3)}';
  }

  static String formatFcfa(int amount) => '${formatAmount(amount)} FCFA';

  static String formatFcfaShort(int amount) => '${formatAmount(amount)} F';
}

class PaymentSettingsService {
  static final PaymentSettingsService _instance =
      PaymentSettingsService._internal();
  factory PaymentSettingsService() => _instance;
  PaymentSettingsService._internal();

  MobileMoneyPaymentConfig _cached = const MobileMoneyPaymentConfig();
  bool _hasLoadedFromDb = false;

  MobileMoneyPaymentConfig get currentConfig => _cached;

  static int _parseInt(String raw, int fallback) {
    return int.tryParse(raw.replaceAll(RegExp(r'[^0-9]'), '')) ?? fallback;
  }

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
        'SOCRATE_INSCRIPTION_PRICE_FCFA',
        'SOCRATE_INSCRIPTION_EFFECTIVE_DATE',
        'PLATON_PRICE_FCFA',
        'ARISTOTE_PRICE_FCFA',
        'PASS_BAC_BLANC_PRICE_FCFA',
        'PASS_BEPC_BLANC_PRICE_FCFA',
        'POLE_UNIQUE_PRICE_FCFA',
        'TECH_ESSENTIEL_PRICE_FCFA',
        'TECH_CONFORT_PRICE_FCFA',
        'PACK_GENERAL_TRIMESTRE_PRICE_FCFA',
        'PACK_GENERAL_ANNUEL_PRICE_FCFA',
        'PACK_TECH_TRIMESTRE_PRICE_FCFA',
        'PACK_TECH_ANNUEL_PRICE_FCFA',
      ]);

      String airtel = MobileMoneyPaymentConfig.defaultAirtelMoneyNumber;
      String moov = MobileMoneyPaymentConfig.defaultMoovMoneyNumber;
      int socrateFee =
          MobileMoneyPaymentConfig.defaultSocrateInscriptionPriceFcfa;
      DateTime socrateEffective = DateTime.parse(
        MobileMoneyPaymentConfig.defaultSocrateInscriptionEffectiveIso,
      );
      int platon = MobileMoneyPaymentConfig.defaultPlatonPriceFcfa;
      int aristote = MobileMoneyPaymentConfig.defaultAristotePriceFcfa;
      int passBac = MobileMoneyPaymentConfig.defaultPassBacBlancPriceFcfa;
      int passBepc = MobileMoneyPaymentConfig.defaultPassBepcBlancPriceFcfa;
      int poleUnique = MobileMoneyPaymentConfig.defaultPoleUniquePriceFcfa;
      int techEss = MobileMoneyPaymentConfig.defaultTechEssentielPriceFcfa;
      int techConf = MobileMoneyPaymentConfig.defaultTechConfortPriceFcfa;
      int genTrim =
          MobileMoneyPaymentConfig.defaultPackGeneralTrimestrePriceFcfa;
      int genAnn = MobileMoneyPaymentConfig.defaultPackGeneralAnnuelPriceFcfa;
      int techTrim = MobileMoneyPaymentConfig.defaultPackTechTrimestrePriceFcfa;
      int techAnn = MobileMoneyPaymentConfig.defaultPackTechAnnuelPriceFcfa;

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
          case 'SOCRATE_INSCRIPTION_PRICE_FCFA':
            socrateFee = _parseInt(value, socrateFee);
            break;
          case 'SOCRATE_INSCRIPTION_EFFECTIVE_DATE':
            socrateEffective = DateTime.tryParse(value) ?? socrateEffective;
            break;
          case 'PLATON_PRICE_FCFA':
            platon = _parseInt(value, platon);
            break;
          case 'ARISTOTE_PRICE_FCFA':
            aristote = _parseInt(value, aristote);
            break;
          case 'PASS_BAC_BLANC_PRICE_FCFA':
            passBac = _parseInt(value, passBac);
            break;
          case 'PASS_BEPC_BLANC_PRICE_FCFA':
            passBepc = _parseInt(value, passBepc);
            break;
          case 'POLE_UNIQUE_PRICE_FCFA':
            poleUnique = _parseInt(value, poleUnique);
            break;
          case 'TECH_ESSENTIEL_PRICE_FCFA':
            techEss = _parseInt(value, techEss);
            break;
          case 'TECH_CONFORT_PRICE_FCFA':
            techConf = _parseInt(value, techConf);
            break;
          case 'PACK_GENERAL_TRIMESTRE_PRICE_FCFA':
            genTrim = _parseInt(value, genTrim);
            break;
          case 'PACK_GENERAL_ANNUEL_PRICE_FCFA':
            genAnn = _parseInt(value, genAnn);
            break;
          case 'PACK_TECH_TRIMESTRE_PRICE_FCFA':
            techTrim = _parseInt(value, techTrim);
            break;
          case 'PACK_TECH_ANNUEL_PRICE_FCFA':
            techAnn = _parseInt(value, techAnn);
            break;
        }
      }

      _cached = MobileMoneyPaymentConfig(
        airtelMoneyNumber: airtel,
        moovMoneyNumber: moov,
        socrateInscriptionPriceFcfa: socrateFee,
        socrateInscriptionEffectiveDate: socrateEffective,
        platonPriceFcfa: platon,
        aristotePriceFcfa: aristote,
        passBacBlancPriceFcfa: passBac,
        passBepcBlancPriceFcfa: passBepc,
        poleUniquePriceFcfa: poleUnique,
        techEssentielPriceFcfa: techEss,
        techConfortPriceFcfa: techConf,
        packGeneralTrimestrePriceFcfa: genTrim,
        packGeneralAnnuelPriceFcfa: genAnn,
        packTechTrimestrePriceFcfa: techTrim,
        packTechAnnuelPriceFcfa: techAnn,
      );
      _hasLoadedFromDb = true;
    } catch (e) {
      debugPrint('Lecture app_settings Mobile Money indisponible (repli actif): $e');
    }

    return _cached;
  }
}
