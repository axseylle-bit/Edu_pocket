---
name: philopocket-experiences
description: >-
  Use this skill when the user asks to add, extend, or debug a 3D philosophical myth
  or a Philo-Sciences interactive project in PhiloPocket (`philo_pocket`).
---

# Ajouter un Mythe 3D ou un Projet Philo-Sciences dans PhiloPocket

## 1. Vérifier les sources canoniques avant toute rédaction
- **Textes philosophiques** : consulter en priorité `C:\Users\NVT\Documents\Memoire_Centralise\Corpus_Numerique\`, `philo_pocket\assets\books\` et `C:\Users\NVT\Documents\mytho-sophia\`.
- **Notions officielles** : vérifier l'intitulé exact dans `philo_pocket/lib/core/models/programmes_officiels.dart` afin que `getMythForNotion` / `getProjectForNotion` résolvent la notion automatiquement.

## 2. Ajouter un Mythe Philosophique 3D
1. Ajouter une valeur dans `enum MythSceneType` (`philo_pocket/lib/core/models/philo_myth_model.dart`).
2. Ajouter l'entrée `PhiloMyth` (avec 3 à 4 `MythAct` progressifs, `concepts` et `cameraYaw`/`cameraPitch`/`sceneProgress`) dans `PhiloMythService.catalog` (`philo_pocket/lib/core/services/philo_myth_service.dart`).
3. Implémenter le rendu 3D correspondant dans `_MythScene3DPainter` (`philo_pocket/lib/screens/cours/widgets/interactive_myth_3d_canvas.dart`) et son icône dans `Myths3DHubScreen`.

## 3. Ajouter un Projet Philo-Sciences
1. Ajouter une valeur dans `enum PhiloLabExperimentType` (`philo_pocket/lib/core/models/philo_science_project_model.dart`).
2. Ajouter le `PhiloScienceProject` (question philosophique, principe scientifique, auteurs, matériel simple accessible et `protocolSteps`) dans `PhiloScienceProjectService.catalog` (`philo_pocket/lib/core/services/philo_science_project_service.dart`).
3. Implémenter l'expérience interactive correspondante dans `philo_pocket/lib/screens/tp/widgets/philo_science_lab_widget.dart` et son icône dans `PhiloProjectsScreen`.

## 4. Règles techniques et validation obligatoire
- **Cycle de vie** : toujours appeler `.dispose()` sur tous les `AnimationController` et stopper tout `Stopwatch` / `Timer` dans `dispose()`.
- **Encodage & API** : UTF-8 strict, utiliser `.withValues(alpha: ...)` (pas `.withOpacity`), zéro `SnackBar` provisoire.
- **Tests** : ajouter des tests unitaires et widget dans `philo_pocket/test/myths_and_philo_projects_test.dart`. Pour les écrans avec animations continues ou `ListView`, utiliser `tester.pump(const Duration(milliseconds: 100))` et `tester.scrollUntilVisible(...)` au lieu de `pumpAndSettle()`.
- **Commandes de validation** (dans `philo_pocket/`) :
  - `flutter analyze` sur les fichiers modifiés/créés (0 erreur, 0 warning).
  - `flutter test` sur toute la suite (100 % de réussite).
