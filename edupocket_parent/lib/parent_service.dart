import 'dart:math';

import 'package:supabase_flutter/supabase_flutter.dart';

class ParentLinkedChild {
  final String id;
  final String nom;
  final String niveau;
  final String serie;

  const ParentLinkedChild({
    required this.id,
    required this.nom,
    required this.niveau,
    required this.serie,
  });

  String get classLabel =>
      [niveau, serie].where((part) => part.trim().isNotEmpty).join(' ');
}

class ParentPlanPrices {
  final int platonFcfa;
  final int aristoteFcfa;
  final String airtelNumber;
  final String moovNumber;

  const ParentPlanPrices({
    this.platonFcfa = 2500,
    this.aristoteFcfa = 4500,
    this.airtelNumber = '',
    this.moovNumber = '',
  });
}

class ParentService {
  SupabaseClient get _client => Supabase.instance.client;

  User? get currentUser => _client.auth.currentUser;
  bool get isAuthenticated => currentUser != null;

  static String? normalizeGabonPhone(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return null;
    var local = digits;
    if (local.startsWith('241')) {
      local = local.substring(3);
    }
    if (!local.startsWith('0') && local.length == 8) {
      local = '0$local';
    }
    if (!RegExp(r'^0(60|62|65|66|74|76|77)\d{6}$').hasMatch(local)) {
      return null;
    }
    return local;
  }

  static String technicalEmailForPhone(String localGabonPhone) =>
      'tel-241${localGabonPhone.substring(1)}@edupocket.internal';

  Future<AuthResponse> signIn({
    required String identifier,
    required String password,
  }) async {
    final trimmed = identifier.trim();
    final phone = normalizeGabonPhone(trimmed);
    final email = phone != null ? technicalEmailForPhone(phone) : trimmed;
    return _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> signUp({
    required String fullName,
    required String identifier,
    required String password,
  }) async {
    final trimmed = identifier.trim();
    final phone = normalizeGabonPhone(trimmed);
    final email = phone != null ? technicalEmailForPhone(phone) : trimmed;
    final cleanName = fullName.trim().isNotEmpty ? fullName.trim() : 'Parent';
    final res = await _client.auth.signUp(
      email: email,
      password: password,
      data: {
        'nom': cleanName,
        'role': 'parent',
        'telephone': ?phone,
      },
    );
    final user = res.user;
    if (user != null) {
      try {
        await _client.from('utilisateurs').upsert({
          'id': user.id,
          'email': email,
          'nom': cleanName,
          'role': 'parent',
        });
      } catch (_) {}
    }
    return res;
  }

  Future<void> signOut() => _client.auth.signOut();

  Future<String> loadParentName() async {
    final user = currentUser;
    if (user == null) return 'Parent';
    try {
      final row = await _client
          .from('utilisateurs')
          .select('nom')
          .eq('id', user.id)
          .maybeSingle();
      final nom = row?['nom']?.toString().trim() ?? '';
      if (nom.isNotEmpty) return nom;
    } catch (_) {}
    return user.userMetadata?['nom']?.toString().trim() ?? 'Parent';
  }

  Future<List<ParentLinkedChild>> loadLinkedChildren() async {
    final user = currentUser;
    if (user == null) return const [];
    final links = await _client
        .from('liaisons_parents')
        .select('eleve_id')
        .eq('parent_id', user.id);

    final ids = (links as List)
        .map((row) => row['eleve_id']?.toString() ?? '')
        .where((id) => id.isNotEmpty)
        .toList();
    if (ids.isEmpty) return const [];

    final children = <ParentLinkedChild>[];
    for (final id in ids) {
      final snap = await loadChildDashboard(id);
      if (snap != null && snap['success'] == true) {
        final c = Map<String, dynamic>.from(snap['child'] as Map);
        children.add(
          ParentLinkedChild(
            id: id,
            nom: c['nom']?.toString() ?? 'Élève',
            niveau: c['niveau']?.toString() ?? '',
            serie: c['serie']?.toString() ?? '',
          ),
        );
      } else {
        children.add(
          ParentLinkedChild(id: id, nom: 'Élève lié', niveau: '', serie: ''),
        );
      }
    }
    return children;
  }

  Future<({bool success, String message})> linkChildByCode(String code) async {
    final cleanCode =
        code.replaceAll(RegExp(r'[^A-Za-z0-9]'), '').toUpperCase();
    if (cleanCode.isEmpty) {
      return (success: false, message: 'Veuillez saisir le code de votre enfant.');
    }
    try {
      final response = await _client.rpc(
        'lier_parent_eleve',
        params: {'code_invitation_saisi': cleanCode},
      );
      if (response is Map) {
        return (
          success: response['success'] == true,
          message: response['message']?.toString() ??
              (response['success'] == true
                  ? 'Enfant lié avec succès !'
                  : 'Code invalide ou erreur de liaison.'),
        );
      }
      return (success: true, message: 'Enfant lié avec succès !');
    } on PostgrestException catch (e) {
      return (
        success: false,
        message: e.message.isNotEmpty
            ? e.message
            : 'Impossible de valider ce code pour le moment.',
      );
    } catch (_) {
      return (
        success: false,
        message: 'Erreur de connexion. Vérifiez votre réseau et réessayez.',
      );
    }
  }

  Future<Map<String, dynamic>?> loadChildDashboard(String childId) async {
    try {
      final res = await _client.rpc(
        'get_parent_child_dashboard',
        params: {'p_eleve_id': childId},
      );
      if (res is Map) {
        return Map<String, dynamic>.from(res);
      }
    } catch (_) {}
    return null;
  }

  Future<ParentPlanPrices> loadPlanPrices() async {
    try {
      final row = await _client
          .from('app_settings')
          .select('value')
          .eq('key', 'mobile_money_payments')
          .maybeSingle();
      final val = row?['value'];
      if (val is Map) {
        return ParentPlanPrices(
          platonFcfa: (val['platon_price_fcfa'] as num?)?.toInt() ?? 2500,
          aristoteFcfa: (val['aristote_price_fcfa'] as num?)?.toInt() ?? 4500,
          airtelNumber: val['airtel_number']?.toString() ?? '',
          moovNumber: val['moov_number']?.toString() ?? '',
        );
      }
    } catch (_) {}
    return const ParentPlanPrices();
  }

  Future<({bool success, String message})> submitMobileMoneyRequest({
    required ParentLinkedChild child,
    required String operatorCode,
    required String phoneNumber,
    required String palierKey,
    required int amountFcfa,
  }) async {
    final user = currentUser;
    if (user == null) {
      return (success: false, message: 'Veuillez vous reconnecter.');
    }
    final normalizedPhone = normalizeGabonPhone(phoneNumber);
    if (normalizedPhone == null) {
      return (
        success: false,
        message: 'Numéro gabonais invalide (ex. 077 12 34 56 ou 062 12 34 56).',
      );
    }
    final rng = Random.secure();
    final suffix = List.generate(6, (_) => rng.nextInt(10)).join();
    final reference = 'EP-PAR-${DateTime.now().millisecondsSinceEpoch}-$suffix';
    try {
      await _client.from('paiements_mobile_money').insert({
        'utilisateur_id': user.id,
        'reference_transaction': reference,
        'operateur': operatorCode,
        'numero_telephone': normalizedPhone,
        'montant': amountFcfa,
        'palier_key': palierKey,
        'statut': 'en_attente',
        'idempotence_token': reference,
        'metadata': {
          'source': 'edupocket_parent',
          'eleve_id': child.id,
          'eleve_nom': child.nom,
        },
      });
      return (
        success: true,
        message:
            'Demande enregistrée ($reference). Dès validation par l’équipe EduPocket, l’accès de ${child.nom} sera activé.',
      );
    } on PostgrestException catch (e) {
      return (
        success: false,
        message: e.message.isNotEmpty
            ? 'Enregistrement impossible : ${e.message}'
            : 'Enregistrement impossible pour le moment.',
      );
    } catch (_) {
      return (
        success: false,
        message: 'Erreur réseau. Veuillez réessayer dans un instant.',
      );
    }
  }
}
