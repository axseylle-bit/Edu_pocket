enum MythSceneType {
  platoCave,
  prometheusFire,
  androgyne,
  gygesRing,
  romulusRemus,
  maatWeighing,
  sisyphus,
  mvettEngong,
  erSpindle,
  anansiChest,
}

class MythAct {
  final String title;
  final String subtitle;
  final String narration;
  final String philosophicalDecoding;
  final List<String> concepts;
  final double cameraYaw;
  final double cameraPitch;
  final double cameraZoom;
  final double sceneProgress;
  final String? sceneAssetPath;

  const MythAct({
    required this.title,
    required this.subtitle,
    required this.narration,
    required this.philosophicalDecoding,
    required this.concepts,
    required this.cameraYaw,
    required this.cameraPitch,
    required this.cameraZoom,
    required this.sceneProgress,
    this.sceneAssetPath,
  });
}

class PhiloMyth {
  final String id;
  final String title;
  final String shortTitle;
  final String philosopher;
  final String workTitle;
  final String niveau;
  final List<String> notions;
  final List<String> keywords;
  final String summary;
  final MythSceneType sceneType;
  final List<MythAct> acts;
  final String? model3dUrl;

  const PhiloMyth({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.philosopher,
    required this.workTitle,
    required this.niveau,
    required this.notions,
    required this.keywords,
    required this.summary,
    required this.sceneType,
    required this.acts,
    this.model3dUrl,
  });

  bool get hasExternal3dModel =>
      model3dUrl != null && model3dUrl!.trim().isNotEmpty;

  String? get previewAssetPath {
    for (final act in acts) {
      if (act.sceneAssetPath != null &&
          act.sceneAssetPath!.trim().isNotEmpty) {
        return act.sceneAssetPath;
      }
    }
    return null;
  }
}
