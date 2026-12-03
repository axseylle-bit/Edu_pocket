import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/student_level.dart';
import '../models/programmes_officiels.dart';
import '../services/supabase_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentState {
  final SubscriptionTier tier;
  final double globalProgress; // 0.0 à 1.0
  final bool isLoading;
  final String userName;
  final String niveau;
  final String serie;
  final int streak;
  final int creditsEva;
  final String statutEva;

  StudentState({
    this.tier = SubscriptionTier.gratuit,
    this.globalProgress = 0.0,
    this.isLoading = false,
    this.userName = 'Élève',
    this.niveau = '',
    this.serie = '',
    this.streak = 0,
    this.creditsEva = 0,
    this.statutEva = 'Initié',
  });

  StudentState copyWith({
    SubscriptionTier? tier,
    double? globalProgress,
    bool? isLoading,
    String? userName,
    String? niveau,
    String? serie,
    int? streak,
    int? creditsEva,
    String? statutEva,
  }) {
    return StudentState(
      tier: tier ?? this.tier,
      globalProgress: globalProgress ?? this.globalProgress,
      isLoading: isLoading ?? this.isLoading,
      userName: userName ?? this.userName,
      niveau: niveau ?? this.niveau,
      serie: serie ?? this.serie,
      streak: streak ?? this.streak,
      creditsEva: creditsEva ?? this.creditsEva,
      statutEva: statutEva ?? this.statutEva,
    );
  }
}

class StudentNotifier extends StateNotifier<StudentState> {
  StudentNotifier() : super(StudentState()) {
    loadStudentData();
  }

  Future<void> loadStudentData() async {
    state = state.copyWith(isLoading: true);

    final supabase = SupabaseService();
    if (!supabase.isAuthenticated) {
      state = state.copyWith(isLoading: false);
      return;
    }

    final user = supabase.currentUser;
    final String name = user?.userMetadata?['nom'] ?? 'Élève';

    final palierString = await supabase.getStudentSubscription();
    final tier = SubscriptionTier.fromDbValue(palierString);

    final profile = await supabase.getStudentProfile();
    final niveau = profile?['niveau'] as String? ?? '1ere';
    final serie = profile?['serie'] as String? ?? 'A1';

    final readCourses =
        await supabase.getReadCourses(discipline: 'philo', niveau: niveau);

    // Calcul de la progression globale
    double progress = 0.0;
    int totalNotions = 0;

    for (int i = 1; i <= 3; i++) {
      final notionsTrimestre = _notionsForDiscipline('philo', niveau, serie, i);
      for (var segment in notionsTrimestre.values) {
        totalNotions += segment.length;
      }
    }

    if (totalNotions > 0) {
      progress = (readCourses.length / totalNotions).clamp(0.0, 1.0);
    }

    // Calcul dynamique de l'Académie EVA (Excell Virtual Academy)
    int dbCredits = (profile?['credits_eva'] as num?)?.toInt() ?? 0;
    int calculatedCredits = 50 + (readCourses.length * 25);
    if (tier == SubscriptionTier.essentiel) calculatedCredits += 100;
    if (tier == SubscriptionTier.confort) calculatedCredits += 250;
    int creditsEva = dbCredits > 0 ? dbCredits : calculatedCredits;

    String statutEva = profile?['statut_eva'] as String? ?? '';
    if (statutEva.isEmpty) {
      statutEva = evaStatusForCredits(creditsEva);
    }

    state = state.copyWith(
      tier: tier,
      globalProgress: progress,
      userName: name,
      niveau: niveau,
      serie: serie,
      creditsEva: creditsEva,
      statutEva: statutEva,
      isLoading: false,
    );

    if (user != null) {
      await _calculateStreak(user.id);
    }
  }

  /// Calcule le statut Académie EVA de manière uniforme dans toute l'application.
  static String evaStatusForCredits(int credits) {
    if (credits >= 1000) return 'Maître';
    if (credits >= 500) return 'Érudit';
    if (credits >= 250) return 'Initié Supérieur';
    if (credits >= 100) return 'Apprenti';
    return 'Initié';
  }

  Future<void> _calculateStreak(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final lastLoginKey = 'last_login_date_$userId';
    final streakKey = 'current_streak_$userId';
    final lastLoginStr = prefs.getString(lastLoginKey);
    int currentStreak = prefs.getInt(streakKey) ?? 0;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (lastLoginStr != null) {
      final lastLoginDate = DateTime.tryParse(lastLoginStr);
      if (lastLoginDate == null) {
        currentStreak = 1;
      } else {
        final difference = today.difference(lastLoginDate).inDays;

        if (difference == 1) {
          currentStreak++;
        } else if (difference > 1) {
          currentStreak = 1; // Remise à zéro mais on compte aujourd'hui
        }
      }
      // si difference == 0, on ne fait rien (même jour)
    } else {
      currentStreak = 1; // Première connexion
    }

    await prefs.setString(lastLoginKey, today.toIso8601String());
    await prefs.setInt(streakKey, currentStreak);

    state = state.copyWith(streak: currentStreak);
  }

  Future<void> reloadProgress(
      {String discipline = 'philo', String? niveau}) async {
    final supabase = SupabaseService();
    if (!supabase.isAuthenticated) return;

    final currentLevel = niveau ?? state.niveau;
    final readCourses = await supabase.getReadCourses(
        discipline: discipline, niveau: currentLevel);
    double progress = 0.0;
    int totalNotions = 0;

    for (int i = 1; i <= 3; i++) {
      final notionsTrimestre =
          _notionsForDiscipline(discipline, currentLevel, state.serie, i);
      for (var segment in notionsTrimestre.values) {
        totalNotions += segment.length;
      }
    }

    if (totalNotions > 0) {
      progress = (readCourses.length / totalNotions).clamp(0.0, 1.0);
    }

    state = state.copyWith(globalProgress: progress);
  }

  Map<String, List<String>> _notionsForDiscipline(
    String discipline,
    String niveau,
    String serie,
    int trimestre,
  ) {
    switch (discipline.toLowerCase()) {
      case 'francais':
      case 'français':
        return ProgrammeOfficiel.getFrancaisNotions(niveau, trimestre);
      case 'anglais':
        return ProgrammeOfficiel.getAnglaisNotions(niveau, trimestre);
      case 'espagnol':
        return ProgrammeOfficiel.getEspagnolNotions(niveau, trimestre);
      case 'allemand':
        return ProgrammeOfficiel.getAllemandNotions(niveau, trimestre);
      case 'maths':
        return ProgrammeOfficiel.getMathematiquesNotions(niveau, trimestre);
      case 'pc':
        return ProgrammeOfficiel.getPhysiqueChimieNotions(niveau, trimestre);
      case 'svt':
        return ProgrammeOfficiel.getSvtNotions(niveau, trimestre);
      default:
        return ProgrammeOfficiel.getNotions(niveau, serie, trimestre);
    }
  }

  void setTier(SubscriptionTier newTier) {
    state = state.copyWith(tier: newTier);
  }

  /// Ajouter des Crédits EVA (Gamification transversale Académie EVA)
  Future<void> addCreditsEva(int amount) async {
    if (amount <= 0) return;
    final boundedAmount = amount.clamp(1, 100);
    var newCredits = state.creditsEva + boundedAmount;
    var newStatut = evaStatusForCredits(newCredits);

    state = state.copyWith(creditsEva: newCredits, statutEva: newStatut);

    try {
      final supabase = SupabaseService();
      final userId = supabase.currentUser?.id;
      if (userId != null) {
        if (supabase.isAuthenticated) {
          try {
            final rpcResult = await supabase.client.rpc(
              'ajouter_credits_eva',
              params: {'p_delta': boundedAmount},
            );
            if (rpcResult is Map && rpcResult['success'] == true) {
              final serverCredits = (rpcResult['credits_eva'] as num?)?.toInt();
              final serverStatut = rpcResult['statut_eva'] as String?;
              if (serverCredits != null) {
                newCredits = serverCredits;
                newStatut = serverStatut ?? evaStatusForCredits(newCredits);
                state = state.copyWith(
                  creditsEva: newCredits,
                  statutEva: newStatut,
                );
              }
            }
          } catch (_) {
            // Fallback transitoire si le RPC n'est pas encore déployé sur l'instance Supabase
            await supabase.client.from('profils_eleves').update({
              'credits_eva': newCredits,
              'statut_eva': newStatut,
            }).eq('utilisateur_id', userId);
          }
        }

        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('credits_eva_$userId', newCredits);
        await prefs.setString('statut_eva_$userId', newStatut);
      }
    } catch (_) {
      // Ignorer silencieusement si la table n'est pas encore migrée
    }
  }
}

final studentProvider =
    StateNotifierProvider<StudentNotifier, StudentState>((ref) {
  return StudentNotifier();
});
