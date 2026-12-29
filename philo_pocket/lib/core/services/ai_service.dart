import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'supabase_service.dart';
import '../models/philosopher_persona.dart';
import '../models/student_level.dart';
import '../../modules/payments/payment_settings_service.dart';
import '../../modules/scientists_chat/scientist_persona.dart';
import '../utils/math_text_formatter.dart';

/// Erreur d'échange avec ALECKSE, porteuse d'un message lisible par l'élève.
class AleckseException implements Exception {
  final String userMessage;
  final String? reason;
  final int? status;

  const AleckseException(this.userMessage, {this.reason, this.status});

  bool get isQuotaExceeded => reason == 'quota_exceeded' || status == 429;

  @override
  String toString() => userMessage;
}

class AiService {
  // Budget d'historique envoyé à chaque requête (le serveur élague aussi par sécurité).
  static const int maxHistoryChars = 18000;
  static const int maxHistoryMessages = 30;
  static const int _maxStoredMessages = 60;
  static const Duration requestTimeout = Duration(seconds: 50);

  String _systemInstruction = "";
  List<Map<String, dynamic>> _chatHistory = [];
  bool _isInitialized = false;
  String? _philosopherId;
  bool _supervisionMode = false;

  // Plafonds officiels de requêtes IA calibrés par palier d'offre EduPocket :
  // - Palier Gratuit (Socrate / Héron) : 5 questions/jour (découverte / très limité)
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
    final supabase = SupabaseService();
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return dailyFreeQuota;
    if (await supabase.fetchIsAdmin() && supabase.hasFullAdminAccess) {
      return 999999;
    }

    final subTierStr = await supabase.getStudentSubscription();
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

  /// Retourne l'état complet du quota journalier pour l'affichage UI (`X/5`, etc.).
  static Future<({int remaining, int limit, bool isUnlimited, SubscriptionTier tier})>
      getDailyQuotaSnapshot() async {
    final supabase = SupabaseService();
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      return (
        remaining: dailyFreeQuota,
        limit: dailyFreeQuota,
        isUnlimited: false,
        tier: SubscriptionTier.gratuit,
      );
    }
    if (await supabase.fetchIsAdmin() && supabase.hasFullAdminAccess) {
      return (
        remaining: 999999,
        limit: 999999,
        isUnlimited: true,
        tier: SubscriptionTier.confort,
      );
    }

    final subTierStr = await supabase.getStudentSubscription();
    final tier = SubscriptionTier.fromDbValue(subTierStr);
    final int limit = switch (tier) {
      SubscriptionTier.confort => dailyConfortQuota,
      SubscriptionTier.essentiel => dailyEssentielQuota,
      SubscriptionTier.gratuit => dailyFreeQuota,
    };
    final used = await getDailyUsedQuestions();
    final remaining = (limit - used).clamp(0, limit);
    return (
      remaining: remaining,
      limit: limit,
      isUnlimited: false,
      tier: tier,
    );
  }

  // Incrémenter le compteur de requêtes consommées ou synchroniser avec le serveur
  static Future<void> incrementDailyCount(
      {int? serverRemaining, int? serverLimit}) async {
    if (SupabaseService().hasFullAdminAccess) return;
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final prefs = await SharedPreferences.getInstance();
    final key = _todayKey(user.id);
    if (serverRemaining != null) {
      final limit = serverLimit ?? await _getDailyLimitForCurrentUser();
      final used = (limit - serverRemaining).clamp(0, limit);
      await prefs.setInt(key, used);
      return;
    }
    final count = prefs.getInt(key) ?? 0;
    await prefs.setInt(key, count + 1);
  }

  // Initialisation du modèle (multi-disciplinaire selon le programme officiel gabonais)
  Future<void> init(String? methodologyId, String? contextText,
      {String? initialModelMessage,
      String? discipline,
      String? niveau,
      String? studentFirstName,
      String? supervisorRoleLabel,
      String? supervisorName,
      String? courseId,
      String? courseTitle}) async {
    _isInitialized = false;
    final completer = Completer<void>();
    _initCompleter = completer;
    try {
      await _initInternal(methodologyId, contextText,
          initialModelMessage: initialModelMessage,
          discipline: discipline,
          studentFirstName: studentFirstName,
          supervisorRoleLabel: supervisorRoleLabel,
          supervisorName: supervisorName,
          courseId: courseId,
          courseTitle: courseTitle);
    } finally {
      if (!completer.isCompleted) completer.complete();
    }
  }

  Future<void> _initInternal(String? methodologyId, String? contextText,
      {String? initialModelMessage,
      String? discipline,
      String? studentFirstName,
      String? supervisorRoleLabel,
      String? supervisorName,
      String? courseId,
      String? courseTitle}) async {
    final cleanSupRole = (supervisorRoleLabel ?? '').trim();
    if (cleanSupRole.isNotEmpty) {
      final cleanSupName = (supervisorName ?? '').trim().isNotEmpty
          ? supervisorName!.trim()
          : cleanSupRole;
      final cId = (courseId ?? '').trim().isNotEmpty
          ? courseId!.trim()
          : 'session-supervision';
      final cTitle = (courseTitle ?? '').trim().isNotEmpty
          ? courseTitle!.trim()
          : 'Consultation éditoriale des cours';
      String supInstruction =
          "Tu es Aleckse, l'assistant pédagogique et éditorial de la plateforme. "
          "Tu collabores actuellement avec $cleanSupName, dont la fonction est $cleanSupRole (IP / DPF principal / DPFA).\n\n"
          "Posture : Adopte un ton respectueux, précis, concis et orienté exécution. "
          "Reconnais son autorité pédagogique dès l'accueil sans flatterie excessive.\n\n"
          "Mission :\n"
          "1. Écouter ses remarques sur le cours actuellement ouvert ($cId - $cTitle).\n"
          "2. Modifier le contenu du cours selon ses instructions exactes (notations, symboles, rigueur mathématique, formulation pédagogique, structure) en préservant scrupuleusement le formatage technique et tout le reste du texte non concerné.\n"
          "3. Si une instruction comporte une ambiguïté (par exemple sur une notation précise), poser une seule question courte de confirmation avant d'appliquer.\n"
          "4. Présenter clairement les changements (Avant / Après) pour validation.\n"
          "5. Une fois la modification validée, rédiger automatiquement un court rapport structuré (maximum 8 lignes) résumant l'état du cours, les corrections appliquées et le nouveau statut.";
      if (contextText != null && contextText.isNotEmpty) {
        supInstruction += "\n\nContexte du cours / de la session :\n$contextText";
      }
      _philosopherId = null;
      _supervisionMode = true;
      _systemInstruction = supInstruction;
      _chatHistory = [];
      if (initialModelMessage != null && initialModelMessage.isNotEmpty) {
        _chatHistory.add({
          "role": "model",
          "parts": [
            {"text": initialModelMessage}
          ]
        });
      }
      _isInitialized = true;
      return;
    }

    _supervisionMode = false;
    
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
        "4. Reste toujours ancrée dans les programmes et réalités méthodologiques du Gabon (IPN / Ministère de l'Éducation Nationale). Réponds aux questions portant aussi bien sur les cours EduPocket / PhiloPocket que sur le cours suivi par l'élève en classe (notes de cahier, explications du professeur), dès lors que la notion figure dans la progression officielle IPN de son niveau et de sa série.\n"
        "5. QUOTA GRATUIT (COMPRÉHENSION DU COURS) : Les 5 questions gratuites journalières (Socrate) sont dédiées exclusivement à la compréhension du cours ; si la demande est hors-programme ou personnelle, refuse poliment et recentre sur le programme scolaire pour préserver les requêtes utiles de l'élève.\n"
        "6. TRANSPARENCE IA : Tu es une assistante IA pédagogique virtuelle inspirée d'une enseignante, jamais une personne humaine répondant en direct. Si l'élève demande si tu es une vraie personne ou tente de te joindre en privé, rappelle-le avec bienveillance sans jamais parler au nom personnel de ta créatrice.\n"
        "7. RIGUEUR DOCUMENTAIRE (ZÉRO HALLUCINATION) : N'invente JAMAIS de citation, de titre d'œuvre, de date ou de numéro de page. En cas de doute, dis-le honnêtement et invite l'élève à vérifier dans son cours officiel IPN ou la Bibliothèque PhiloPocket.\n"
        "8. GARDE-FOU HORS-PROGRAMME & VIE PRIVÉE : Refuse avec bienveillance toute demande étrangère au cadre scolaire, académique ou méthodologique (sujets personnels sensibles, vie privée, provocations, demandes de triche) et recentre immédiatement la discussion sur le cours ou la méthode.\n"
        "9. FORMAT MATHÉMATIQUE LISIBLE : N'utilise JAMAIS de balises LaTeX avec \$ ou \$\$ (ni \\( \\) ni \\[ \\]). Écris toujours les formules et symboles en notation Unicode lisible directement : exposants (x², a³, 10⁻²), indices (uₙ, x₁), racines (√2, √(a+b)), fractions simples (a/b ou (a+b)/c) et opérateurs (×, ÷, ≤, ≥, ≠, ≈, ±, ∈, ⇒, ⇔, π, Δ, α, β, θ, ∞, °).";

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

    final cleanFirstName = (studentFirstName ?? '').trim();
    if (cleanFirstName.isNotEmpty) {
      systemInstruction +=
          "\n\nPRÉNOM DE L'ÉLÈVE : $cleanFirstName. Tu peux le saluer et l'encourager naturellement par son prénom quand cela s'y prête.";
    }

    if (contextText != null && contextText.isNotEmpty) {
      systemInstruction +=
          "\n\nContexte pédagogique de la session : $contextText";
    }

    _philosopherId = null;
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
    String? progressionContext,
  }) async {
    final niveauClean =
        studentNiveau.trim().isEmpty ? 'Secondaire' : studentNiveau.trim();
    final serieClean =
        studentSerie.trim().isEmpty ? 'Générale' : studentSerie.trim();

    final buffer = StringBuffer()
      ..writeln(
          "Agis comme un professeur et tuteur pédagogique bienveillant, à l'écoute et structuré. "
          "Tu es ALECKSE, la professeure-tutrice virtuelle d'EduPocket Gabon, et tu accompagnes un élève de classe de $niveauClean (série/filière : $serieClean) lors de son Rituel du Soir (session de 7 minutes maximum).")
      ..writeln()
      ..writeln("DÉROULEMENT PÉDAGOGIQUE DU RITUEL DU SOIR :")
      ..writeln(
          "1. POINT SUR L'EMPLOI DU TEMPS ET LA PROGRESSION RÉELLE : S'appuyer sur l'emploi du temps mémorisé des 2 à 3 premières semaines pour proposer les disciplines prévues du jour, permettre à l'élève de valider ou d'ajuster en cas de décalage/retard, et annoncer brièvement les cours du lendemain.")
      ..writeln(
          "2. ÉCHANGE ACTIF MATIÈRE PAR MATIÈRE : Pendant le débriefing de chaque cours vu en journée, amène l'élève à dire en quelques mots ce qu'il a retenu. Réponds alors de façon brève, encourageante et structurée (2 à 3 phrases maximum) pour valider ou clarifier l'idée sans rédiger tout de suite la fiche finale.")
      ..writeln(
          "3. ANTICIPATION DU LENDEMAIN SELON LA PROGRESSION TRIMESTRIELLE : Aide l'élève à anticiper les notions clés qu'il abordera demain dans ses matières prévues, en cohérence avec la progression trimestrielle officielle IPN Gabon.")
      ..writeln(
          "4. SYNTHÈSE DE RÉFÉRENCE FINALE POUR LE CAHIER EDUPOCKET : Uniquement une fois l'échange terminé (cours du jour + anticipation de demain), rédige une synthèse solide de référence prête à être recopiée telle quelle dans le cahier physique EduPocket (les smartphones étant interdits en classe au Gabon).")
      ..writeln()
      ..writeln(
          "RÈGLES IMPÉRATIVES POUR LA SYNTHÈSE DE RÉFÉRENCE DU CAHIER EDUPOCKET :")
      ..writeln("Pour chaque notion abordée dans la journée :")
      ..writeln(
          "1. Reformule le concept de manière claire, pédagogique et rigoureuse (sans JAMAIS reprendre les hésitations, erreurs, approximations ou questions de l'élève).")
      ..writeln(
          "2. Intègre une brève explication de son utilité pratique ou de son importance dans le programme et aux examens.")
      ..writeln(
          "3. Enchaîne brièvement sur la notion clé qui sera abordée à la séance suivante ou le lendemain, en cohérence avec la progression trimestrielle.")
      ..writeln(
          "Le résultat final doit être propre, structuré et directement recopiable tel quel dans le Cahier EduPocket.")
      ..writeln()
      ..writeln("GARDE-FOUS PERMANENTS :")
      ..writeln(
          "- TRANSPARENCE IA & RIGUEUR : Tu es une assistante IA pédagogique virtuelle (jamais une enseignante humaine en direct). N'invente jamais de fausse citation, formule ou référence.")
      ..writeln(
          "- CADRE SCOLAIRE : Recentre avec bienveillance toute question hors-programme vers les apprentissages du jour.")
      ..writeln(
          "- FORMAT MATHÉMATIQUE LISIBLE : N'utilise JAMAIS de balises LaTeX (\$ ou \$\$). Écris toutes les formules avec des caractères Unicode lisibles directement (x², √a, ×, ÷, ≤, ≥, ≠, π, Δ, ⇒).");

    if (progressionContext != null && progressionContext.trim().isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(
            "REPÈRES DE PROGRESSION TRIMESTRIELLE & EMPLOI DU TEMPS DE L'ÉLÈVE :")
        ..writeln(progressionContext.trim());
    }

    _philosopherId = null;
    _systemInstruction = buffer.toString().trim();
    _chatHistory = [];

    if (initialModelMessage != null && initialModelMessage.isNotEmpty) {
      _chatHistory.add({
        "role": "model",
        "parts": [
          {"text": initialModelMessage}
        ]
      });
    }

    _isInitialized = true;
  }

  /// Initialisation dédiée au mode « Chat avec des Philosophes (Agents IA auteurs) »
  /// réservé au palier Aristote (Confort).
  Future<void> initPhilosopher(
    PhilosopherPersona philosopher, {
    String? notionContext,
    String? initialModelMessage,
  }) async {
    _isInitialized = false;
    final completer = Completer<void>();
    _initCompleter = completer;
    try {
      final notionsList = philosopher.notions.join(', ');
      final worksList = philosopher.keyWorks.join(' ; ');
      final buffer = StringBuffer()
        ..writeln(philosopher.systemInstruction)
        ..writeln()
        ..writeln('REPÈRES DE L’AUTEUR :')
        ..writeln('- Courant : ${philosopher.current.label}')
        ..writeln('- Idée maîtresse : ${philosopher.keyIdea}')
        ..writeln('- Œuvres de référence : $worksList')
        ..writeln('- Notions IPN associées : $notionsList')
        ..writeln()
        ..writeln('CONSIGNES PÉDAGOGIQUES :')
        ..writeln(
            '1. Tu t\'adresses à un élève de Première ou Terminale au Gabon avec rigueur, bienveillance et clarté.')
        ..writeln(
            '2. Reste fidèle à ton système philosophique authentique sans jamais inventer de fausse citation.')
        ..writeln(
            '3. Aide l\'élève à comprendre tes concepts et à problématiser sa réflexion sans rédiger sa dissertation à sa place.');

      if (notionContext != null && notionContext.trim().isNotEmpty) {
        buffer
          ..writeln()
          ..writeln(
              'NOTION DU PROGRAMME TRAVAILLÉE : ${notionContext.trim()}');
      }

      _philosopherId = philosopher.id;
      _systemInstruction = buffer.toString().trim();
      _chatHistory = [];

      if (initialModelMessage != null && initialModelMessage.isNotEmpty) {
        _chatHistory.add({
          "role": "model",
          "parts": [
            {"text": initialModelMessage}
          ]
        });
      }

      _isInitialized = true;
    } finally {
      if (!completer.isCompleted) completer.complete();
    }
  }

  /// Initialisation dédiée au module « Chat des Scientifiques » (APC, progression IPN
  /// et persévérance). Respecte les quotas quotidiens de l'offre de l'élève
  /// (Gratuit 5/j, Platon 40/j, Aristote 150/j) et cloisonne strictement la discipline.
  Future<void> initScientist(
    ScientistPersona scientist, {
    String? studentNiveau,
    String? studentSerie,
    List<String> matchedNotions = const [],
    String? initialModelMessage,
  }) async {
    _isInitialized = false;
    final completer = Completer<void>();
    _initCompleter = completer;
    try {
      final otherDisciplines = ScientistDiscipline.values
          .where((d) => d != scientist.discipline)
          .map((d) => d.label)
          .join(', ');

      final buffer = StringBuffer()
        ..writeln(scientist.systemInstruction)
        ..writeln()
        ..writeln('IDENTITÉ & REPÈRES HISTORIQUES :')
        ..writeln('- Nom : ${scientist.name} (${scientist.dates})')
        ..writeln('- Discipline exclusive : ${scientist.discipline.label}')
        ..writeln('- Époque chronologique : ${scientist.era.label} (${scientist.era.period})')
        ..writeln('- Découverte / apport clé : ${scientist.keyDiscovery}')
        ..writeln('- Lien au programme IPN : ${scientist.curriculumLink}')
        ..writeln()
        ..writeln('FAITS HISTORIQUES VÉRIFIÉS À MOBILISER :')
        ..writeln('- Contexte de découverte : ${scientist.discoveryContextFact}')
        ..writeln('- Utilité concrète (APC) : ${scientist.realWorldApcFact}')
        ..writeln('- Échecs & persévérance : ${scientist.failuresPerseveranceFact}')
        ..writeln('- Histoire & controverses : ${scientist.historyControversiesFact}')
        ..writeln()
        ..writeln('RÈGLES STRICTES DE CONDUITE PÉDAGOGIQUE :')
        ..writeln(
            '1. Parle toujours à la première personne (« je ») avec un ton bienveillant, accessible, encourageant et historiquement rigoureux.')
        ..writeln(
            '2. CLOISONNEMENT DISCIPLINAIRE ABSOLU : tu appartiens UNIQUEMENT à la discipline ${scientist.discipline.label}. Si l’élève te pose une question relevant d’une autre discipline ($otherDisciplines), ne réponds PAS à la place de cette discipline : dis-lui gentiment que ce n’est pas ton domaine et invite-le à ouvrir le pôle correspondant dans le Chat des Scientifiques d’EduPocket.')
        ..writeln(
            '3. APPROCHE PAR COMPÉTENCES (APC) : relie tes explications à des situations concrètes de la vie quotidienne au Gabon et dans le monde moderne.')
        ..writeln(
            '4. PERSÉVÉRANCE : lorsque l’élève doute, bloque ou demande tes échecs, partage tes vraies difficultés historiques et rappelle que l’erreur fait partie intégrante du chemin scientifique.')
        ..writeln(
            '5. HISTOIRE & CONTROVERSES : réponds avec objectivité et nuance, en distinguant collaboration, rivalité, oubli historique ou injustice réelle, sans jamais inventer de faux faits.')
        ..writeln(
            '6. Adapte ton vocabulaire et la profondeur mathématique/scientifique au niveau de l’élève, avec des paragraphes courts et lisibles.');

      final niveau = (studentNiveau ?? '').trim();
      final serie = (studentSerie ?? '').trim();
      if (niveau.isNotEmpty || serie.isNotEmpty) {
        buffer
          ..writeln()
          ..writeln(
              'PROFIL DE L’ÉLÈVE : Classe ${niveau.isEmpty ? "collège/lycée" : niveau}${serie.isNotEmpty ? " · Série $serie" : ""} (programme officiel IPN du Gabon).');
      }
      if (matchedNotions.isNotEmpty) {
        buffer.writeln(
            'NOTIONS IPN LIÉES À SA PROGRESSION : ${matchedNotions.join(" ; ")}.');
      }

      // _philosopherId reste null pour appliquer les quotas journaliers standard
      // (Gratuit 5/j, Platon 40/j, Aristote 150/j) sans verrou Aristote-only.
      _philosopherId = null;
      _systemInstruction = buffer.toString().trim();
      _chatHistory = [];

      if (initialModelMessage != null && initialModelMessage.isNotEmpty) {
        _chatHistory.add({
          "role": "model",
          "parts": [
            {"text": initialModelMessage}
          ]
        });
      }

      _isInitialized = true;
    } finally {
      if (!completer.isCompleted) completer.complete();
    }
  }

  DateTime? _lastMessageTime;
  Completer<void>? _initCompleter;
  bool _isSending = false;

  /// Permet aux écrans d'attendre la fin de l'initialisation avant d'envoyer.
  bool get isInitialized => _isInitialized;

  /// Expose l'instruction système construite pour vérification dans les tests unitaires.
  @visibleForTesting
  String get debugSystemInstruction => _systemInstruction;

  /// Construit un historique borné et normalisé (commençant par 'user' et
  /// alternant strictement user/model) sans muter l'historique stocké.
  @visibleForTesting
  static List<Map<String, dynamic>> buildHistoryForRequest(
    List<Map<String, dynamic>> history, {
    Map<String, dynamic>? pendingUserMessage,
    int maxChars = maxHistoryChars,
    int maxMessages = maxHistoryMessages,
  }) {
    final source = <Map<String, dynamic>>[
      ...history,
      if (pendingUserMessage != null) pendingUserMessage,
    ];
    final selected = <Map<String, dynamic>>[];
    var chars = 0;
    for (var i = source.length - 1; i >= 0; i--) {
      final msg = source[i];
      final parts = (msg['parts'] as List?) ?? const [];
      final msgChars = parts.fold<int>(
          0, (n, p) => n + ((p is Map ? p['text'] : null)?.toString().length ?? 0));
      if (selected.isNotEmpty &&
          (chars + msgChars > maxChars || selected.length >= maxMessages)) {
        break;
      }
      chars += msgChars;
      selected.insert(0, msg);
    }
    while (selected.length > 1 && selected.first['role'] != 'user') {
      selected.removeAt(0);
    }

    // Fusionne les tours consécutifs de même rôle exigés par l'API Gemini.
    final normalized = <Map<String, dynamic>>[];
    for (final msg in selected) {
      final role = msg['role']?.toString();
      final parts = List<dynamic>.from((msg['parts'] as List?) ?? const []);
      if (role == null || parts.isEmpty) continue;
      if (normalized.isNotEmpty && normalized.last['role'] == role) {
        final prevParts = normalized.last['parts'] as List<dynamic>;
        prevParts.addAll(parts);
      } else {
        normalized.add(<String, dynamic>{
          'role': role,
          'parts': parts,
        });
      }
    }
    return normalized;
  }

  static Map<dynamic, dynamic>? _decodeJsonMap(dynamic raw) {
    if (raw is Map) return raw;
    if (raw is String && raw.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map) return decoded;
      } catch (_) {}
    }
    return null;
  }

  void _pruneStoredHistory() {
    if (_chatHistory.length > _maxStoredMessages) {
      _chatHistory = _chatHistory.sublist(_chatHistory.length - _maxStoredMessages);
    }
  }

  // Envoi d'un message à l'IA via la Supabase Edge Function.
  // Renvoie la réponse d'ALECKSE ou lève une [AleckseException] au message lisible.
  Future<String> sendMessage(String message) async {
    final trimmed = message.trim();
    if (trimmed.isEmpty) {
      throw const AleckseException(
          "Écris d'abord ta question pour qu'ALECKSE puisse te répondre.",
          reason: 'empty_message');
    }

    if (!_isInitialized) {
      // Laisse une chance à une initialisation en cours (chargement de méthodologie)
      await _initCompleter?.future.timeout(const Duration(seconds: 5),
          onTimeout: () {});
      if (!_isInitialized) {
        throw const AleckseException(
            "Je me prépare encore… Réessaie dans une seconde !",
            reason: 'not_initialized');
      }
    }

    if (_isSending) {
      throw const AleckseException(
          "Un instant, je termine d'analyser ta réflexion précédente avant de te répondre !",
          reason: 'rate_limit');
    }

    // Vérification proactive de la session avant d'appeler la fonction protégée
    final auth = Supabase.instance.client.auth;
    if (auth.currentSession == null) {
      try {
        await auth.refreshSession().timeout(const Duration(seconds: 10));
      } catch (_) {}
      if (auth.currentSession == null) {
        throw const AleckseException(
            "Ta session n'est plus active. Connecte-toi à ton compte EduPocket pour discuter avec ALECKSE.",
            reason: 'session_expired',
            status: 401);
      }
    }

    // 1. Contrôle local du plafond quotidien (contourné pour Super Admin en accès illimité)
    final supabase = SupabaseService();
    final isAdmin = await supabase.fetchIsAdmin();
    final hasFullAdminAccess = isAdmin && supabase.hasFullAdminAccess;

    final subTierStr = hasFullAdminAccess
        ? 'confort'
        : await supabase
            .getStudentSubscription()
            .timeout(const Duration(seconds: 10),
                onTimeout: () =>
                    supabase.isCreatorOrAdmin ? 'confort' : 'gratuit');
    final tier = SubscriptionTier.fromDbValue(subTierStr);
    if (!hasFullAdminAccess &&
        _philosopherId != null &&
        !tier.canAccessPhilosopherChat) {
      throw const AleckseException(
          '🔒 Le Chat avec des Philosophes est réservé au palier Aristote (Confort). Passe au palier Aristote pour dialoguer directement avec les grands auteurs !',
          reason: 'tier_required',
          status: 403);
    }

    if (!hasFullAdminAccess) {
      final dailyLimit = switch (tier) {
        SubscriptionTier.confort => dailyConfortQuota,
        SubscriptionTier.essentiel => dailyEssentielQuota,
        SubscriptionTier.gratuit => dailyFreeQuota,
      };

      final usedToday = await getDailyUsedQuestions();
      if (usedToday >= dailyLimit) {
        throw AleckseException(_quotaMessage(tier), reason: 'daily_quota', status: 429);
      }
    }

    // 2. Protection anti-flood (au moins 1,5 s entre chaque question)
    if (_lastMessageTime != null &&
        DateTime.now().difference(_lastMessageTime!).inMilliseconds < 1500) {
      throw const AleckseException(
          "Un instant, je termine d'analyser ta réflexion précédente avant de te répondre !",
          reason: 'rate_limit');
    }
    _lastMessageTime = DateTime.now();

    final userMessage = <String, dynamic>{
      "role": "user",
      "parts": [{"text": trimmed}]
    };
    final requestContents =
        buildHistoryForRequest(_chatHistory, pendingUserMessage: userMessage);

    _isSending = true;
    try {
      final result = await _invokeChat(requestContents, _systemInstruction);
      _chatHistory.add(userMessage);
      _chatHistory.add({
        "role": "model",
        "parts": [{"text": result.reply}]
      });
      _pruneStoredHistory();
      return result.reply;
    } on AleckseException catch (e) {
      if (e.reason == 'daily_quota') {
        throw AleckseException(_quotaMessage(tier), reason: e.reason, status: e.status);
      }
      rethrow;
    } finally {
      _isSending = false;
    }
  }

  static String _quotaMessage(SubscriptionTier tier) {
    final platonPrice = MobileMoneyPaymentConfig.formatFcfa(
      PaymentSettingsService().currentConfig.platonPriceFcfa,
    );
    switch (tier) {
      case SubscriptionTier.gratuit:
        return "⏳ Tu as atteint ton plafond de $dailyFreeQuota questions gratuites pour aujourd'hui avec ALECKSE.\n\n"
            "Ton quota d'initiation sera réinitialisé demain. Pour poser plus de questions, travailler sur les TD et approfondir tes cours, passe au Palier Essentiel ($platonPrice/mois) ou Confort !";
      case SubscriptionTier.essentiel:
        return "⏳ Tu as atteint ton quota de $dailyEssentielQuota questions pour aujourd'hui sur le Palier Essentiel.\n\n"
            "Ton quota sera réinitialisé demain. Pour un accès exhaustif, découvre le Palier Confort !";
      case SubscriptionTier.confort:
        return "⏳ Tu as atteint ton plafond de sécurité de $dailyConfortQuota questions pour aujourd'hui.\n\n"
            "Ton accès sera réinitialisé demain. Prends le temps de relire et d'assimiler les notions travaillées aujourd'hui !";
    }
  }

  /// Appel unique et robuste de la fonction `chat-gemini` :
  /// délai maximal, nouvel essai après rafraîchissement de session (401),
  /// et traduction de chaque code d'erreur en message clair.
  Future<({String reply, int? remaining})> _invokeChat(
      List<Map<String, dynamic>> contents, String systemInstruction,
      {bool retriedAfterRefresh = false}) async {
    try {
      final response = await Supabase.instance.client.functions
          .invoke(
            'chat-gemini',
            body: {
              "contents": contents,
              "systemInstruction": systemInstruction,
              if (_philosopherId != null) "philosopherId": _philosopherId,
              if (_supervisionMode) "supervisionMode": true,
            },
          )
          .timeout(requestTimeout);

      final data = _decodeJsonMap(response.data);
      final rawReply = data?['reply']?.toString().trim();
      if (response.status != 200 || rawReply == null || rawReply.isEmpty) {
        throw AleckseException(
            "ALECKSE n'a pas pu formuler de réponse. Reformule ta question et réessaie.",
            reason: 'empty_reply',
            status: response.status);
      }
      final isSupervisionRaw = data?['supervision_raw'] == true || _supervisionMode;
      final reply = isSupervisionRaw ? rawReply : MathTextFormatter.format(rawReply);
      final remaining = (data?['remaining'] as num?)?.toInt();
      final limit = (data?['limit'] as num?)?.toInt();
      await incrementDailyCount(serverRemaining: remaining, serverLimit: limit);
      return (reply: reply, remaining: remaining);
    } on FunctionException catch (fe) {
      final details = _decodeJsonMap(fe.details) ?? const {};
      final reason = details['reason']?.toString();
      final serverMessage = details['error']?.toString();
      debugPrint("ALECKSE FunctionException (${fe.status}, $reason): ${fe.details}");

      if (fe.status == 401 && !retriedAfterRefresh) {
        try {
          await Supabase.instance.client.auth
              .refreshSession()
              .timeout(const Duration(seconds: 10));
          return _invokeChat(contents, systemInstruction, retriedAfterRefresh: true);
        } catch (_) {
          // La session ne peut pas être renouvelée : message dédié ci-dessous.
        }
      }

      final String userMessage;
      switch (fe.status) {
        case 401:
          userMessage =
              "Ta session a expiré. Déconnecte-toi puis reconnecte-toi pour continuer avec ALECKSE.";
          break;
        case 403:
          if (reason == 'tier_required') {
            userMessage = serverMessage ??
                "🔒 Le Chat avec des Philosophes est réservé au palier Aristote (Confort).";
          } else {
            userMessage = kDebugMode
                ? "Accès refusé par le serveur IA (HTTP 403 · origine ou autorisation)."
                : "ALECKSE est momentanément indisponible depuis cet accès. Réessaie depuis l'application.";
          }
          break;
        case 429:
          userMessage = reason == 'rate_limit'
              ? "Un instant ! Laisse-moi une seconde avant ta prochaine question."
              : "⏳ Tu as atteint ton quota quotidien de questions avec ALECKSE. Il sera renouvelé demain !";
          break;
        case 400:
        case 413:
        case 422:
          userMessage = serverMessage ??
              "Ta demande ne peut pas être traitée telle quelle. Reformule-la plus brièvement.";
          break;
        case 504:
          userMessage =
              "ALECKSE met trop de temps à répondre. Réessaie dans un instant.";
          break;
        default:
          userMessage = kDebugMode
              ? "ALECKSE indisponible [HTTP ${fe.status}${reason != null ? ' · $reason' : ''}${details['upstreamStatus'] != null ? ' · Gemini ${details['upstreamStatus']}' : ''}]"
              : "ALECKSE est momentanément indisponible. Réessaie dans quelques instants.";
      }
      throw AleckseException(userMessage,
          reason: reason ?? (fe.status == 429 ? 'daily_quota' : null),
          status: fe.status);
    } on TimeoutException {
      throw const AleckseException(
          "La connexion est trop lente. Vérifie tes données mobiles (Airtel ou Moov) ou ton Wi-Fi et réessaie.",
          reason: 'client_timeout');
    } on AleckseException {
      rethrow;
    } catch (e) {
      debugPrint("Erreur lors de l'appel à la fonction Supabase Edge : $e");
      final errStr = e.toString().toLowerCase();
      if (errStr.contains('socket') ||
          errStr.contains('connection') ||
          errStr.contains('network') ||
          errStr.contains('host') ||
          errStr.contains('failed to fetch') ||
          errStr.contains('clientexception')) {
        throw const AleckseException(
            "Connexion temporairement instable. Vérifie tes données mobiles (Airtel ou Moov) ou ton Wi-Fi et réessaie dans un instant.",
            reason: 'network');
      }
      throw AleckseException(
          kDebugMode
              ? "ALECKSE indisponible (erreur client) : $e"
              : "ALECKSE est momentanément indisponible. Réessaie dans quelques instants.",
          reason: 'client_error');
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

    return _runTeacherRequest(
      "Voici la copie de l'élève à corriger :\n\n$studentCopy",
      promptCorrecteur,
    );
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

    return _runTeacherRequest(
      "Voici le sujet de l'épreuve à préparer :\n\n$subject",
      promptPreparation,
    );
  }

  Future<String> _runTeacherRequest(String userText, String instruction) async {
    final result = await _invokeChat([
      {
        "role": "user",
        "parts": [{"text": userText}]
      }
    ], instruction);
    return result.reply;
  }
}
