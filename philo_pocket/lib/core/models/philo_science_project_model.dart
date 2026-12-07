enum PhiloLabExperimentType {
  perceptualIllusion,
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

class PhiloScienceProject {
  final String id;
  final String title;
  final String shortTitle;
  final String scientificField;
  final String niveau;
  final List<String> notions;
  final List<String> keywords;
  final String philosophicalQuestion;
  final List<String> philosophers;
  final String scientificPrinciple;
  final PhiloLabExperimentType experimentType;
  final List<String> materials;
  final List<ProjectProtocolStep> protocolSteps;
  final String philosophicalTakeaway;
  final String alecksePrompt;

  const PhiloScienceProject({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.scientificField,
    required this.niveau,
    required this.notions,
    required this.keywords,
    required this.philosophicalQuestion,
    required this.philosophers,
    required this.scientificPrinciple,
    required this.experimentType,
    required this.materials,
    required this.protocolSteps,
    required this.philosophicalTakeaway,
    required this.alecksePrompt,
  });
}
