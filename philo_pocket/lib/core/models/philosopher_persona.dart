import 'package:flutter/material.dart';

enum PhilosopherLevel {
  premiere(
    label: 'Première',
    badge: '1ère · Primus',
    subtitle: 'Mythe, Présocratiques & Programme IPN 1ère',
  ),
  terminale(
    label: 'Terminale',
    badge: 'Tle · Elitis',
    subtitle: 'Grandes époques & Préparation au Bac',
  );

  final String label;
  final String badge;
  final String subtitle;

  const PhilosopherLevel({
    required this.label,
    required this.badge,
    required this.subtitle,
  });
}

enum PhilosopherEra {
  antiquite(
    label: 'Antiquité',
    period: 'Av. J.-C. – IIe s.',
    color: Color(0xFF6A4C93),
  ),
  moyenAge(
    label: 'Moyen Âge',
    period: 'IVe – XIVe s.',
    color: Color(0xFF92400E),
  ),
  ageClassique(
    label: 'Renaissance & Âge classique',
    period: 'XVIe – XVIIe s.',
    color: Color(0xFF1E3A8A),
  ),
  lumieres(
    label: 'Lumières',
    period: 'XVIIIe s.',
    color: Color(0xFF0369A1),
  ),
  moderne(
    label: 'Moderne (XIXe)',
    period: 'XIXe s.',
    color: Color(0xFFB45309),
  ),
  contemporaine(
    label: 'Contemporaine (XXe–XXIe)',
    period: 'XXe – XXIe s.',
    color: Color(0xFF9F1239),
  );

  final String label;
  final String period;
  final Color color;

  const PhilosopherEra({
    required this.label,
    required this.period,
    required this.color,
  });
}

enum PhilosopherCurrent {
  mytheEtOrigines(
    label: 'Mythe & Origines',
    subtitle: 'Poètes du Mythos : Homère et Hésiode',
    color: Color(0xFF7C2D12),
  ),
  presocratiques(
    label: 'Présocratiques',
    subtitle: 'Aux origines du Logos et de la Physis',
    color: Color(0xFF0F766E),
  ),
  antiquiteClassique(
    label: 'Antiquité classique',
    subtitle: 'Maïeutique, Idées, Vertu et Bonheur',
    color: Color(0xFF6A4C93),
  ),
  rationalismeLumieres(
    label: 'Rationalisme & Lumières',
    subtitle: 'Méthode, Foi & Raison, Contrat social et Critique',
    color: Color(0xFF1E3A8A),
  ),
  epistemologieScience(
    label: 'Science & Logique',
    subtitle: 'Méthode expérimentale, Théorie et Raison',
    color: Color(0xFF0D9488),
  ),
  idealismeCritique(
    label: 'Idéalisme & Critique',
    subtitle: 'Dialectique, Histoire et Ruptures',
    color: Color(0xFFB45309),
  ),
  existentialismeLiberte(
    label: 'Existentialisme & Liberté',
    subtitle: 'Existence, Choix et Émancipation',
    color: Color(0xFF9F1239),
  ),
  philosophieAfricaine(
    label: 'Philosophie Africaine',
    subtitle: 'Sagesse, Raison critique et Souveraineté',
    color: Color(0xFF1B5E20),
  ),
  sciencesHumainesPouvoir(
    label: 'Sciences Humaines & Pouvoir',
    subtitle: 'Inconscient, Cité, Vérité et Savoir',
    color: Color(0xFF334155),
  );

  final String label;
  final String subtitle;
  final Color color;

  const PhilosopherCurrent({
    required this.label,
    required this.subtitle,
    required this.color,
  });
}

class PhilosopherPersona {
  final String id;
  final String name;
  final String dates;
  final int birthYear;
  final String title;
  final PhilosopherEra era;
  final PhilosopherCurrent current;
  final List<PhilosopherLevel> levels;
  final String keyIdea;
  final String bio;
  final List<String> keyWorks;
  final List<String> notions;
  final List<String> suggestedQuestions;
  final String welcomeGreeting;
  final String systemInstruction;
  final String? avatarUrl;
  final String initials;

  const PhilosopherPersona({
    required this.id,
    required this.name,
    required this.dates,
    required this.birthYear,
    required this.title,
    required this.era,
    required this.current,
    required this.levels,
    required this.keyIdea,
    required this.bio,
    required this.keyWorks,
    required this.notions,
    required this.suggestedQuestions,
    required this.welcomeGreeting,
    required this.systemInstruction,
    required this.avatarUrl,
    required this.initials,
  });

  bool get isPremiere => levels.contains(PhilosopherLevel.premiere);
  bool get isTerminale => levels.contains(PhilosopherLevel.terminale);

  String get levelsBadge {
    if (isPremiere && isTerminale) return '1ère & Tle';
    return isPremiere ? 'Première' : 'Terminale';
  }
}
