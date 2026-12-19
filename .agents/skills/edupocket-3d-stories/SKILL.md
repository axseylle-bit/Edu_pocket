---
name: edupocket-3d-stories
description: >-
  Use this skill when creating, extending, or debugging an interactive 3D
  storytelling, museum diorama, or artefact module in EduPocket (`philo_pocket`),
  such as Voyages dans l'Histoire or Origine des grandes inventions.
---

# Standard des modules 3D narratifs EduPocket

## 1. Réutiliser le composant 3D partagé
- Importer et utiliser `Story3DViewer`, `Story3DProjector`, `Story3DDraw` et `Interactive3DHotspot` depuis `philo_pocket/lib/core/widgets/story_3d_viewer.dart` au lieu de dupliquer le contrôleur de caméra, les hotspots ou `model_viewer_plus`.
- Paramétrer le rendu avec un `Story3DSceneTheme` clair et lumineux (style musée virtuel / vitrine épurée), adapté subtilement au `CampusPavilion` (Bronze / Argent / Or).
- Garder une rotation 360° continue (`full360Rotation: true`), le zoom pincement/`+-`, le recentrage, la bascule secours 2D hors-ligne et le support optionnel `.glb`/`.gltf` via `modelUrl`.

## 2. Architecture hors-ligne & base de données
- Créer une table Supabase dédiée (ex. `history_stories`) avec : `is_published`, `ipn_levels TEXT[]`, `hotspots JSONB`, index de filtrage, trigger `updated_at`, RLS stricte (lecture publique uniquement si `is_published = true` ou admin ; écriture admin).
- Fournir un seed SQL idempotent (`ON CONFLICT (slug) DO NOTHING`) strictement aligné avec le seed Dart embarqué (`*_data.dart`) et un cache `SharedPreferences`.
- Respecter le cloisonnement disciplinaire demandé (ex. dans Histoire, vérifier par regex de test l'absence totale de contenu de Géographie).

## 3. Progression & XP d'assiduité
- Comptabiliser les XP une seule fois par fiche complétée (idempotence par `slug` en `SharedPreferences`).
- Pour alimenter la progression quotidienne EduPocket existante, utiliser la constante réelle `DailyEffortTask.course` (et non `courseRead`) dans `ref.read(studentProvider.notifier).recordDailyEffort(...)`.

## 4. Garde-fous UI mobile & tests obligatoires
- Dans les barres d'overlay au-dessus de la scène 3D, toujours envelopper le texte du badge gauche dans `Flexible` (`maxLines: 1`, `TextOverflow.ellipsis`) et regrouper les boutons de droite dans une `Row(mainAxisSize: MainAxisSize.min)` pour éviter tout `RenderFlex overflow` à `390 px`.
- Couvrir chaque module par un fichier `test/*_stories_test.dart` validant :
  1. Le périmètre disciplinaire et l'aller-retour `fromMap`/`toMap`.
  2. L'idempotence du badge XP.
  3. Le hub et la fiche en `390×844` et `1366×600` (zéro exception de layout).
  4. Les hotspots, la bascule 2D, le bouton Aleckse pré-rempli et la frise chronologique (appeler `tester.ensureVisible(timelineScrollable)` avant un défilement horizontal après un scroll vertical).
- Vérifier ensuite avec `flutter analyze` puis `flutter test` ciblé (et sur le module voisin si un composant partagé a été touché).
