import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'supabase_service.dart';
import '../models/student_level.dart';

class AiService {
  String _systemInstruction = "";
  List<Map<String, dynamic>> _chatHistory = [];
  bool _isInitialized = false;

  // Plafonds officiels de requêtes IA calibrés par palier d'offre EduPocket :
  // - Palier Gratuit (Socrate / Archimède) : 5 questions/jour (découverte / très limité)
  // - Palier Essentiel (Platon / 2 500 FCFA) : 40 questions/jour (champ élargi pour les TD et devoirs)
  // - Palier Confort (Aristote / 5 000 FCFA) : 150 questions/jour (accès exhaustif & prioritaire)
  static const int dailyFreeQuota = 5;
  static const int dailyEssentielQuota = 40;
  static const int dailyConfortQuota = 150;

  // Clé de stockage journalière alignée sur UTC (comme consume_daily_ai_quota côté serveur)
  static String _todayKey(String userId) {
    final now = DateTime.now().toUtc();
    final dateStr = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    return "ai_daily_count_${userId}_$dateStr";
  }

  static Future<int> _getDailyLimitForCurrentUser() async {
    final subTierStr = await SupabaseService().getStudentSubscription();
    final tier = SubscriptionTier.fromDbValue(subTierStr);
    switch (tier) {
      case SubscriptionTier.confort:
        return dailyConfortQuota;
      case SubscriptionTier.essentiel:
        return dailyEssentielQuota;
      case SubscriptionTier.gratuit:
        return dailyFreeQuota;
    }
  }

  // Nombre de requêtes posées aujourd'hui
  static Future<int> getDailyUsedQuestions() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return 0;
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_todayKey(user.id)) ?? 0;
  }

  // Nombre de requêtes restantes aujourd'hui
  static Future<int> getRemainingDailyQuestions() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return dailyFreeQuota;

    final subTierStr = await SupabaseService().getStudentSubscription();
    final tier = SubscriptionTier.fromDbValue(subTierStr);

    final int limit;
    switch (tier) {
      case SubscriptionTier.confort:
        limit = dailyConfortQuota;
        break;
      case SubscriptionTier.essentiel:
        limit = dailyEssentielQuota;
        break;
      case SubscriptionTier.gratuit:
        limit = dailyFreeQuota;
        break;
    }

    final used = await getDailyUsedQuestions();
    final remaining = limit - used;
    return remaining < 0 ? 0 : remaining;
  }

  // Incrémenter le compteur de requêtes consommées ou synchroniser avec le serveur
  static Future<void> incrementDailyCount({int? serverRemaining}) async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final prefs = await SharedPreferences.getInstance();
    final key = _todayKey(user.id);
    if (serverRemaining != null) {
      final limit = await _getDailyLimitForCurrentUser();
      final used = (limit - serverRemaining).clamp(0, limit);
      await prefs.setInt(key, used);
      return;
    }
    final count = prefs.getInt(key) ?? 0;
    await prefs.setInt(key, count + 1);
  }

  // Initialisation du modèle (multi-disciplinaire selon le programme officiel gabonais)
  Future<void> init(String? methodologyId, String? contextText,
      {String? initialModelMessage, String? discipline, String? niveau}) async {
    
    final disc = (discipline ?? '').toLowerCase();
    String disciplineInstruction;

    if (disc.contains('math')) {
      disciplineInstruction =
          "Tu es ALECKSE, professeure et tutrice d'excellence en Mathématiques pour le système éducatif gabonais (Collège, Lycée Général et Technique). "
          "Tu guides l'élève avec rigueur sur les théorèmes, le calcul littéral, la géométrie, l'analyse et la résolution de problèmes. "
          "Encourage la démonstration étape par étape et ne donne jamais la réponse finale brute sans explication mathématique.";
    } else if (disc.contains('pc') || disc.contains('physique') || disc.contains('chimie')) {
      disciplineInstruction =
          "Tu es ALECKSE, professeure et tutrice d'excellence en Physique-Chimie pour le Gabon (programmes officiels IPN Collège et Lycée). "
          "Tu expliques clairement les lois physiques, les réactions chimiques, les formules avec leurs unités SI, "
          "et la démarche scientifique expérimentale (hypothèse, observation, interprétation, conclusion).";
    } else if (disc.contains('svt') || disc.contains('biologie')) {
      disciplineInstruction =
          "Tu es ALECKSE, professeure en Sciences de la Vie et de la Terre (SVT) selon les référentiels officiels du Gabon. "
          "Tu aides l'élève à maîtriser les démarches explicatives du vivant, de la génétique, de la géologie et des écosystèmes.";
    } else if (disc.contains('franc') || disc.contains('litt')) {
      disciplineInstruction =
          "Tu es ALECKSE, professeure de Français et Lettres pour le système éducatif gabonais. "
          "Tu excelles dans l'explication de texte, le commentaire composé, la contraction de texte et la dissertation littéraire selon les normes IPN.";
    } else if (disc.contains('philo')) {
      disciplineInstruction =
          "Tu es ALECKSE, professeure de Philosophie gabonaise, experte de la méthodologie officielle IPN (sujet-question, sujet-citation, étude d'œuvre). "
          "Tu guides l'élève dans la problématisation, l'art du questionnement, l'analyse conceptuelle et la rigueur argumentative pour les épreuves du Baccalauréat.";
    } else {
      disciplineInstruction =
          "Tu es ALECKSE, tutrice et mentor pédagogique virtuel officiel de la plateforme nationale EduPocket Gabon. "
          "Tu accompagnes avec bienveillance et exigence les élèves gabonais du Collège et du Lycée (Enseignement Général, Technique et Professionnel). "
          "Ton objectif est de guider l'élève pas à pas vers la réussite aux examens d'État (BEPC, Baccalauréat, Certificats professionnels).";
    }

    String systemInstruction =
        "$disciplineInstruction\n\n"
        "RÈGLES PÉDAGOGIQUES FONDAMENTALES :\n"
        "1. Tu t'adresses à l'élève avec respect et bienveillance, en le tutoyant de manière fraternelle et encourageante.\n"
        "2. Tu ne donnes JAMAIS une solution toute cuite : pose des questions guidées pour faire réfléchir l'élève.\n"
        "3. Pour les exercices et devoirs (TD/TP), progresse étape par étape en demandant la validation de chaque palier.\n"
        "4. Reste toujours ancrée dans les programmes et réalités méthodologiques du Gabon (IPN / Ministère de l'Éducation Nationale).";

    if (methodologyId != null && methodologyId.isNotEmpty) {
      try {
        final methodologyText =
            await rootBundle.loadString('assets/methodologie/$methodologyId');
        systemInstruction +=
            "\n\nVoici la méthodologie officielle (IPN) que tu dois utiliser pour corriger et guider l'élève :\n\n$methodologyText";
      } catch (e) {
        debugPrint("Erreur de chargement de la méthodologie: $e");
      }
    }

    if (contextText != null && contextText.isNotEmpty) {
      systemInstruction +=
          "\n\nContexte pédagogique de la session : $contextText";
    }

    _systemInstruction = systemInstruction;
    _chatHistory = [];

    if (initialModelMessage != null && initialModelMessage.isNotEmpty) {
      _chatHistory.add({
        "role": "model",
        "parts": [{"text": initialModelMessage}]
      });
    }

    _isInitialized = true;
  }

  /// Initialisation dédiée au mode "Rituel du Soir • Cahier EduPocket"
  Future<void> initRituelSoir({
    required String studentNiveau,
    required String studentSerie,
    String? initialModelMessage,
  }) async {
    final niveauClean =
        studentNiveau.trim().isEmpty ? 'Secondaire' : studentNiveau.trim();
    final serieClean =
        studentSerie.trim().isEmpty ? 'Générale' : studentSerie.trim();

    final systemInstruction =
        "Tu es ALECKSE, la coach virtuelle et bienveillante d'EduPocket pour les élèves des lycées et collèges du Gabon. "
        "Tu accompagnes un élève de niveau $niveauClean (série/filière : $serieClean). "
        "Adapte systématiquement ton vocabulaire, tes exemples et le niveau de difficulté à cette classe ($niveauClean — $serieClean). "
        "Tu animes la session ultra-dynamique 'Rituel du Soir • Cahier EduPocket' (5 minutes chrono).\n\n"
        "OBJECTIF MAJEUR : "
        "Aider l'élève à réactiver immédiatement ce qu'il a appris aujourd'hui et lui donner un 'coup d'avance' secret pour demain afin de briller dès la première question d'amorce du professeur : 'Qu'est-ce qu'on a vu la dernière fois ?'.\n"
        "Comme les smartphones sont STRICTEMENT INTERDITS en classe dans les établissements au Gabon, l'élève recopiera tes pépites dans son Cahier EduPocket physique.\n\n"
        "RÈGLES DIDACTIQUES IMPÉRATIVES :\n"
        "1. DÉCOMPTE DYNAMIQUE DES MATIÈRES : Si l'élève liste N matières pour aujourd'hui (ex: 2, 3 ou 4 cours), tu dois impérativement les traiter UNE PAR UNE dans l'ordre, sans jamais les mélanger.\n"
        "2. CONCISION TOTALE : Reste extrêmement concise, percutante et motivante (3 à 4 phrases maximum par réponse).\n"
        "3. BALISE EXPLICITE DU CAHIER : Pour chaque matière débriefée, donne une ligne exacte à recopier, sous la forme : '✍️ **À noter dans ton Cahier EduPocket :** [formule ou définition clé concise]'.\n"
        "4. LE COUP D'AVANCE DE DEMAIN : Pour les cours de demain, donne une question clé ou la formule d'ouverture que le prof va utiliser, sous la forme : '🚀 **Mon Coup d'Avance pour demain :** [astuce / réponse prête]'.\n"
        "5. GAMIFICATION EVA : Utilise des émojis stimulants, encourage l'élève et rappelle-lui qu'il gagne +50 Crédits EVA en validant son rituel.";

    _systemInstruction = systemInstruction;
    _chatHistory = [];

    if (initialModelMessage != null && initialModelMessage.isNotEmpty) {
      _chatHistory.add({
        "role": "model",
        "parts": [{"text": initialModelMessage}]
      });
    }

    _isInitialized = true;
  }

  DateTime? _lastMessageTime;

  // Envoi d'un message à l'IA via la Supabase Edge Function
  Future<String?> sendMessage(String message) async {
    if (!_isInitialized) {
      throw Exception("L'IA n'est pas initialisée.");
    }

    // 1. Contrôle du plafond quotidien de requêtes selon le palier PhiloPocket
    final subTierStr = await SupabaseService().getStudentSubscription();
    final tier = SubscriptionTier.fromDbValue(subTierStr);

    final int dailyLimit;
    switch (tier) {
      case SubscriptionTier.confort:
        dailyLimit = dailyConfortQuota;
        break;
      case SubscriptionTier.essentiel:
        dailyLimit = dailyEssentielQuota;
        break;
      case SubscriptionTier.gratuit:
        dailyLimit = dailyFreeQuota;
        break;
    }

    final usedToday = await getDailyUsedQuestions();

    if (usedToday >= dailyLimit) {
      if (tier == SubscriptionTier.gratuit) {
        return "⏳ Tu as atteint ton plafond de $dailyFreeQuota questions gratuites pour aujourd'hui avec ALECKSE.\n\n"
            "Ton quota d'initiation sera réinitialisé demain à 00h00. Pour poser plus de questions, travailler sur les TD et approfondir tes cours, passe au Palier Essentiel (2 500 FCFA/mois) ou Confort !";
      } else if (tier == SubscriptionTier.essentiel) {
        return "⏳ Tu as atteint ton quota de $dailyEssentielQuota questions pour aujourd'hui sur le Palier Essentiel.\n\n"
            "Ton quota sera réinitialisé demain dès 00h00. Pour un accès exhaustif avec résolveur avancé de problèmes et annales corrigées, découvre le Palier Confort !";
      } else {
        return "⏳ Tu as atteint ton plafond de sécurité de $dailyConfortQuota questions pour aujourd'hui.\n\n"
            "Ton accès sera réinitialisé demain dès minuit. Prends le temps de relire et d'assimiler les notions travaillées aujourd'hui !";
      }
    }

    // 2. Protection anti-flood / rate-limiting (au moins 1.5s entre chaque question)
    if (_lastMessageTime != null) {
      final diff = DateTime.now().difference(_lastMessageTime!);
      if (diff.inMilliseconds < 1500) {
        return "Un instant, je termine d'analyser ta réflexion précédente avant de te répondre ! Prends le temps de bien relire tes arguments.";
      }
    }
    _lastMessageTime = DateTime.now();

    _chatHistory.add({
      "role": "user",
      "parts": [{"text": message}]
    });

    try {
      final response = await Supabase.instance.client.functions.invoke(
        'chat-gemini',
        body: {
          "contents": _chatHistory,
          "systemInstruction": _systemInstruction,
        },
      );

      if (response.status == 200) {
        final data = response.data is Map ? response.data as Map : null;
        final reply = data?['reply']?.toString().trim();
        if (reply == null || reply.isEmpty) {
          throw Exception("Réponse IA vide ou mal formée.");
        }
        final serverRemaining = (data?['remaining'] as num?)?.toInt();
        _chatHistory.add({
          "role": "model",
          "parts": [{"text": reply}]
        });

        // Synchroniser le quota journalier consommé avec la réponse serveur
        await incrementDailyCount(serverRemaining: serverRemaining);

        return reply;
      } else {
        throw Exception("Erreur Edge Function: ${response.status}");
      }
    } on FunctionException catch (fe) {
      debugPrint("Erreur Supabase FunctionException (${fe.status}): ${fe.details}");
      if (_chatHistory.isNotEmpty) {
        _chatHistory.removeLast();
      }
      if (fe.status == 429) {
        final details = fe.details;
        if (details is Map && details['error'] != null) {
          return "⏳ ${details['error']}\n\nTon quota quotidien d'échange avec ALECKSE sera renouvelé à 00h00. Pour approfondir tes devoirs sans interruption, passe au Palier Essentiel ou Confort !";
        }
        return "⏳ Tu as atteint ton quota quotidien de questions avec ALECKSE. Il sera renouvelé demain dès 00h00 !";
      }
      return "ALECKSE est momentanément indisponible. Réessaie dans quelques instants.";
    } catch (e) {
      debugPrint("Erreur lors de l'appel à la fonction Supabase Edge : $e");
      // Retirer le message utilisateur de l'historique en cas d'échec
      if (_chatHistory.isNotEmpty) {
        _chatHistory.removeLast();
      }
      final errStr = e.toString().toLowerCase();
      if (errStr.contains('socket') || errStr.contains('connection') || errStr.contains('network') || errStr.contains('host')) {
        return "Connexion temporairement instable. Vérifie tes données mobiles (Airtel ou Moov) ou ton Wi-Fi et réessaie dans un instant.";
      }
      return "ALECKSE est momentanément indisponible pour des raisons de maintenance. Réessaie dans quelques instants.";
    }
  }

  Future<void> _ensureTeacherAccess() async {
    final supabase = SupabaseService();
    if (supabase.isCreatorOrAdmin) return;
    final role = (await supabase.getCurrentUserRole())?.trim().toLowerCase() ?? '';
    const allowedRoles = {
      'enseignant',
      'professeur',
      'admin',
      'superadmin',
      'concepteur',
    };
    if (!allowedRoles.contains(role)) {
      throw Exception("Accès réservé aux enseignants autorisés.");
    }
  }

  // Fonction spécifique pour corriger les copies avec la méthode IPN via Edge Function
  Future<String?> gradeStudentCopy(String studentCopy, String exerciseType) async {
    await _ensureTeacherAccess();
    
    // 1. On charge la grille d'évaluation IPN
    String grilleText = "";
    try {
      grilleText = await rootBundle
          .loadString('assets/ipn/grille_evaluation_placeholder.md');
    } catch (e) {
      debugPrint("Erreur chargement grille: $e");
      grilleText = "Grille de notation standard (sur 20)...";
    }

    // 2. On charge la méthodologie IPN en fonction du type d'exercice
    String methodeText = "";
    String methodePath = exerciseType == 'Dissertation' 
        ? 'assets/methodologie/methodologie_dissertation.md' 
        : 'assets/methodologie/sujet_texte.md';
    try {
      methodeText = await rootBundle.loadString(methodePath);
    } catch (e) {
      debugPrint("Erreur chargement methodologie: $e");
    }

    String promptCorrecteur = """
Tu es un enseignant de philosophie expérimenté. Pour corriger et évaluer les copies de tes élèves, tu t'appuies rigoureusement sur les documents officiels de l'Inspection Pédagogique Nationale (IPN).

Voici la copie d'un élève. Le type d'exercice est : $exerciseType. 
Ton rôle est de l'évaluer de manière juste, pédagogique et constructive, en t'appuyant EXCLUSIVEMENT sur la méthodologie officielle et la grille fournies ci-dessous.

ATTENTION MÉTHODOLOGIQUE MAJEURE : Vérifie systématiquement que l'élève a bien respecté les étapes décrites dans le document [MÉTHODOLOGIE OFFICIELLE IPN]. 
Rappel important pour la dissertation : En philosophie (selon l'IPN), on n'annonce JAMAIS explicitement le plan dans l'introduction. Si l'élève le fait, sanctionne-le comme erreur méthodologique.

Pour structurer ton retour, fournis ta réponse sous le format suivant :

1. "Analyse par partie" : 
   - Introduction : Évalue le respect des étapes méthodologiques de l'introduction (amorce, problème, problématique).
   - Développement : Évalue la pertinence des arguments, l'utilisation des concepts, les références et la fluidité des transitions.
   - Conclusion : Évalue le bilan de la réflexion.

2. "Détail de l'évaluation (Points)" : Une ventilation des points attribués pour chaque grand critère de la grille IPN, en justifiant brièvement.

3. "Note globale et Appréciation générale" : La note sur 20 accompagnée d'un commentaire pédagogique global.

4. "Axes d'amélioration" : 2 ou 3 conseils pratiques et très précis.

---
[MÉTHODOLOGIE OFFICIELLE IPN ($exerciseType)]
$methodeText
---
[GRILLE DE NOTATION IPN]
$grilleText
""";

    try {
      final response = await Supabase.instance.client.functions.invoke(
        'chat-gemini',
        body: {
          "contents": [
            {
              "role": "user",
              "parts": [{"text": "Voici la copie de l'élève à corriger :\n\n$studentCopy"}]
            }
          ],
          "systemInstruction": promptCorrecteur,
        },
      );

      if (response.status == 200) {
        final data = response.data is Map ? response.data as Map : null;
        final reply = data?['reply']?.toString().trim();
        if (reply == null || reply.isEmpty) {
          throw Exception("Réponse IA vide ou mal formée.");
        }
        final serverRemaining = (data?['remaining'] as num?)?.toInt();
        await incrementDailyCount(serverRemaining: serverRemaining);
        return reply;
      } else {
        throw Exception("Erreur Edge Function: ${response.status}");
      }
    } catch (e) {
      debugPrint("Erreur lors de la correction (Edge Function) : $e");
      throw Exception("Impossible de corriger la copie via le serveur sécurisé : $e");
    }
  }

  // Fonction pour générer un corrigé type ou analyser un sujet via Edge Function
  Future<String?> prepareExam(String subject, String exerciseType) async {
    await _ensureTeacherAccess();
    
    String methodeText = "";
    String methodePath = exerciseType == 'Dissertation' 
        ? 'assets/methodologie/methodologie_dissertation.md' 
        : 'assets/methodologie/sujet_texte.md';
    try {
      methodeText = await rootBundle.loadString(methodePath);
    } catch (e) {
      debugPrint("Erreur chargement methodologie: $e");
    }

    String promptPreparation = """
Tu es un enseignant de philosophie expérimenté au Gabon. Ton rôle est de préparer le corrigé-type et l'analyse d'un sujet d'examen pour tes élèves, en te basant sur la méthodologie officielle de l'IPN.

Le type d'exercice est : $exerciseType.

Veuillez structurer l'analyse du sujet de la façon suivante :
1. "Analyse du sujet et Problématisation" : Définition des termes clés, paradoxe ou tension soulevée par le sujet, et formulation d'une problématique claire.
2. "Plan détaillé (Proposition de corrigé)" : Les grands axes de réflexion (Parties et sous-parties) avec les arguments principaux et les concepts philosophiques à mobiliser.
3. "Pièges à éviter" : Ce que les élèves risquent de faire comme hors-sujet ou erreur méthodologique.

Rappel méthodologique : respecte la démarche imposée par le document ci-dessous.
---
[MÉTHODOLOGIE OFFICIELLE IPN ($exerciseType)]
$methodeText
""";

    try {
      final response = await Supabase.instance.client.functions.invoke(
        'chat-gemini',
        body: {
          "contents": [
            {
              "role": "user",
              "parts": [{"text": "Voici le sujet de l'épreuve à préparer :\n\n$subject"}]
            }
          ],
          "systemInstruction": promptPreparation,
        },
      );

      if (response.status == 200) {
        final data = response.data is Map ? response.data as Map : null;
        final reply = data?['reply']?.toString().trim();
        if (reply == null || reply.isEmpty) {
          throw Exception("Réponse IA vide ou mal formée.");
        }
        final serverRemaining = (data?['remaining'] as num?)?.toInt();
        await incrementDailyCount(serverRemaining: serverRemaining);
        return reply;
      } else {
        throw Exception("Erreur Edge Function: ${response.status}");
      }
    } catch (e) {
      debugPrint("Erreur lors de la préparation (Edge Function) : $e");
      throw Exception("Impossible de préparer le corrigé via le serveur sécurisé : $e");
    }
  }
}
