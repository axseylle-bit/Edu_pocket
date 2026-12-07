import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/orientation_profile.dart';

class OrientationService {
  static final OrientationService _instance = OrientationService._internal();
  factory OrientationService() => _instance;
  OrientationService._internal();

  SupabaseClient get _supabase => Supabase.instance.client;

  /// Déduit intelligemment la discipline selon le titre ou les mots-clés de la notion
  static String deduireDiscipline(String notion) {
    final lower = notion.toLowerCase();
    if (lower.contains('chimie') ||
        lower.contains('acide') ||
        lower.contains('reaction') ||
        lower.contains('atome') ||
        lower.contains('ion') ||
        lower.contains('physique') ||
        lower.contains('mecanique') ||
        lower.contains('force') ||
        lower.contains('circuit') ||
        lower.contains('electricite') ||
        lower.contains('optique') ||
        lower.contains('tension') ||
        lower.contains('vitesse') ||
        lower.contains('masse') ||
        lower.contains('poids')) {
      return 'physique_chimie';
    }
    if (lower.contains('math') ||
        lower.contains('fraction') ||
        lower.contains('equation') ||
        lower.contains('triangle') ||
        lower.contains('symetrie') ||
        lower.contains('puissance') ||
        lower.contains('pythagore') ||
        lower.contains('thales') ||
        lower.contains('geometrie') ||
        lower.contains('calcul') ||
        lower.contains('prisme') ||
        lower.contains('cylindre') ||
        lower.contains('nombre')) {
      return 'maths';
    }
    if (lower.contains('philo') ||
        lower.contains('mythe') ||
        lower.contains('conscience') ||
        lower.contains('art') ||
        lower.contains('etat') ||
        lower.contains('liberte') ||
        lower.contains('morale') ||
        lower.contains('verite') ||
        lower.contains('justice') ||
        lower.contains('bonheur')) {
      return 'philosophie';
    }
    if (lower.contains('ses') ||
        lower.contains('marche') ||
        lower.contains('monnaie') ||
        lower.contains('croissance') ||
        lower.contains('socialisation') ||
        lower.contains('gestion') ||
        lower.contains('entreprise') ||
        lower.contains('comptabilite')) {
      return 'ses';
    }
    if (lower.contains('svt') ||
        lower.contains('cellule') ||
        lower.contains('adn') ||
        lower.contains('geologie') ||
        lower.contains('reproduction') ||
        lower.contains('seisme') ||
        lower.contains('volcan') ||
        lower.contains('immunite')) {
      return 'svt';
    }
    return 'sciences';
  }

  /// Récupère le bilan d'orientation de l'élève actuel
  Future<OrientationProfile> getOrientationProfile({String? customId}) async {
    final user = _supabase.auth.currentUser;
    String idEdupocket = customId ?? 'EP-26-4812';

    // 1. Lire d'abord les scores locaux sauvegardés s'ils existent
    final prefs = await SharedPreferences.getInstance();
    final localSciences = prefs.getInt('orient_sciences');
    final localTechnique = prefs.getInt('orient_technique');
    final localLitteraire = prefs.getInt('orient_litteraire');
    final localGestion = prefs.getInt('orient_gestion');
    final localPratique = prefs.getInt('orient_pratique');

    if (user != null) {
      try {
        final profilRes = await _supabase
            .from('profils_eleves')
            .select('identifiant_edupocket')
            .eq('utilisateur_id', user.id)
            .maybeSingle();

        if (profilRes != null && profilRes['identifiant_edupocket'] != null) {
          idEdupocket = profilRes['identifiant_edupocket'];
        }

        final orientationRes = await _supabase
            .from('profils_orientation')
            .select()
            .eq('utilisateur_id', user.id)
            .maybeSingle();

        final avisRes = await _supabase
            .from('recommandations_orientation')
            .select()
            .eq('utilisateur_id', user.id)
            .order('cree_le', ascending: false)
            .limit(1)
            .maybeSingle();

        if (orientationRes != null) {
          final mergedData = {
            ...orientationRes,
            if (avisRes != null) ...avisRes,
            'identifiant_edupocket': idEdupocket,
            // Préfère la valeur la plus récente si mise à jour locale
            if (localSciences != null) 'score_sciences': localSciences,
            if (localTechnique != null) 'score_technique': localTechnique,
            if (localLitteraire != null) 'score_litteraire': localLitteraire,
            if (localGestion != null) 'score_gestion': localGestion,
            if (localPratique != null) 'score_pratique': localPratique,
          };
          return OrientationProfile.fromJson(mergedData);
        }
      } catch (e) {
        debugPrint('Notice OrientationService Supabase: $e');
      }
    }

    // Profil par défaut ajusté avec le cache local
    final mock = OrientationProfile.mock(id: idEdupocket);
    if (localSciences != null) {
      return OrientationProfile(
        identifiantEdupocket: mock.identifiantEdupocket,
        scoreSciences: localSciences,
        scoreTechnique: localTechnique ?? mock.scoreTechnique,
        scoreLitteraire: localLitteraire ?? mock.scoreLitteraire,
        scoreGestion: localGestion ?? mock.scoreGestion,
        scorePratique: localPratique ?? mock.scorePratique,
        dominante: mock.dominante,
        filiereRecommandee: mock.filiereRecommandee,
        tauxAffinite: mock.tauxAffinite,
        filieresAlternatives: mock.filieresAlternatives,
        avisAleckse: mock.avisAleckse,
        metiers: mock.metiers,
      );
    }

    return mock;
  }

  /// Met à jour les scores d'orientation lors de la réussite d'un QCM ou cours
  Future<Map<String, dynamic>> enregistrerProgressionOrientation({
    required String notion,
    required int scorePourcentage,
    String? discipline,
    String typeActivite = 'qcm',
  }) async {
    final disc = discipline ?? deduireDiscipline(notion);
    final profile = await getOrientationProfile();

    int sc = profile.scoreSciences;
    int tc = profile.scoreTechnique;
    int lt = profile.scoreLitteraire;
    int gs = profile.scoreGestion;
    int pr = profile.scorePratique;

    // Bonus proportionnel au score (1 à 6 points)
    final bonus = (scorePourcentage / 18).round().clamp(1, 6);
    String poleImpacte = 'Sciences & Technologie';

    switch (disc) {
      case 'physique_chimie':
        sc = (sc + bonus).clamp(0, 100);
        tc = (tc + (bonus * 0.9).round()).clamp(0, 100);
        pr = (pr + (typeActivite == 'tp' ? bonus : 2)).clamp(0, 100);
        poleImpacte = 'Sciences & Ingénierie';
        break;
      case 'maths':
        sc = (sc + bonus).clamp(0, 100);
        tc = (tc + (bonus * 0.6).round()).clamp(0, 100);
        poleImpacte = 'Raisonnement Logique & Maths';
        break;
      case 'philosophie':
        lt = (lt + bonus).clamp(0, 100);
        poleImpacte = 'Lettres & Pensée Critique';
        break;
      case 'ses':
        gs = (gs + bonus).clamp(0, 100);
        lt = (lt + (bonus * 0.5).round()).clamp(0, 100);
        poleImpacte = 'Économie & Gestion';
        break;
      case 'svt':
        sc = (sc + bonus).clamp(0, 100);
        pr = (pr + bonus).clamp(0, 100);
        poleImpacte = 'Sciences Naturelles & Santé';
        break;
      default:
        sc = (sc + 2).clamp(0, 100);
        tc = (tc + 2).clamp(0, 100);
        poleImpacte = 'Pôle Scientifique';
    }

    // Sauvegarde en cache local
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('orient_sciences', sc);
    await prefs.setInt('orient_technique', tc);
    await prefs.setInt('orient_litteraire', lt);
    await prefs.setInt('orient_gestion', gs);
    await prefs.setInt('orient_pratique', pr);

    // Synchronisation Supabase en ligne si connecté
    final user = _supabase.auth.currentUser;
    if (user != null) {
      try {
        await _supabase.rpc('actualiser_profil_orientation', params: {
          'p_utilisateur_id': user.id,
          'p_score_sciences': sc,
          'p_score_technique': tc,
          'p_score_litteraire': lt,
          'p_score_gestion': gs,
        });
      } catch (e) {
        debugPrint('Notice RPC Supabase actualiser_profil_orientation: $e');
      }
    }

    return {
      'bonus': bonus,
      'pole': poleImpacte,
      'scoreSciences': sc,
      'scoreTechnique': tc,
      'scoreLitteraire': lt,
      'scoreGestion': gs,
    };
  }

  /// Génère le message d'introduction pour le chat avec Aleckse (sans identifiant personnel conformément au principe Privacy by Design)
  String generateAlecksePrompt(OrientationProfile profile) {
    return "Bonjour Aleckse ! "
        "D'après mes résultats dans l'application, ma dominante est '${profile.dominante}' "
        "avec une affinité de ${profile.tauxAffinite}% pour la filière '${profile.filiereRecommandee}'. "
        "Peux-tu m'expliquer concrètement quelles sont les matières clés et les débouchés au Gabon et en Afrique ?";
  }
}
