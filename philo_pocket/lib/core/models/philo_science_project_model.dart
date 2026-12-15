enum PhiloLabExperimentType {
  freudPsychicMaquette,
  chaoticPendulum,
  galileoFalsification,
  entropyAndTime,
  booleanLogic,
  livingHomeostasis,
}

class ProjectProtocolStep {
  final int stepNumber;
  final String title;
  final String instruction;
  final String observationToRecord;

  const ProjectProtocolStep({
    required this.stepNumber,
    required this.title,
    required this.instruction,
    required this.observationToRecord,
  });
}

class EvaluationCriterion {
  final String title;
  final String description;

  const EvaluationCriterion({
    required this.title,
    required this.description,
  });
}

class ComplementarySuggestion {
  final String title;
  final String description;

  const ComplementarySuggestion({
    required this.title,
    required this.description,
  });
}

class PhiloScienceProject {
  final String id;
  final String title;
  final String shortTitle;
  final String scientificField;
  final String niveau;
  final int trimestre;
  final int progressionOrder;
  final String theme;
  final List<String> notions;
  final List<String> keywords;
  final String philosophicalQuestion;
  final List<String> philosophers;
  final String scientificPrinciple;
  final PhiloLabExperimentType experimentType;
  final String? maquetteGoal;
  final List<String> materials;
  final List<String> tools;
  final List<ProjectProtocolStep> protocolSteps;
  final List<EvaluationCriterion> evaluationCriteria;
  final List<ComplementarySuggestion> complementarySuggestions;
  final String philosophicalTakeaway;
  final String alecksePrompt;

  const PhiloScienceProject({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.scientificField,
    required this.niveau,
    required this.trimestre,
    required this.progressionOrder,
    required this.theme,
    required this.notions,
    required this.keywords,
    required this.philosophicalQuestion,
    required this.philosophers,
    required this.scientificPrinciple,
    required this.experimentType,
    this.maquetteGoal,
    required this.materials,
    this.tools = const [],
    required this.protocolSteps,
    this.evaluationCriteria = const [],
    this.complementarySuggestions = const [],
    required this.philosophicalTakeaway,
    required this.alecksePrompt,
  });
}
