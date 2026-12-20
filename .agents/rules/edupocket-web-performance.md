---
description: Garde-fous de performance Web mobile pour EduPocket / PhiloPocket (chargement différé, Service Worker unique, démarrage rapide).
---

# Règles de performance Web mobile (EduPocket / PhiloPocket)

Respecter impérativement ces règles pour toute modification touchant au routeur, aux écrans, au Service Worker, à `index.html` ou au build Web Render :

1. **Chargement différé obligatoire dans `app_router.dart`** :
   - Ne conserver en import direct que les écrans d'entrée (`WelcomeScreen`, `AuthScreen`) et le cœur léger.
   - Tout nouvel écran ou module (cours, quiz, 3D, PDF, chat, espace enseignant/parent, etc.) doit être importé avec `deferred as` et encapsulé dans `DeferredRouteLoader` (`lib/core/widgets/deferred_route_loader.dart`) afin de ne pas alourdir le `main.dart.js` initial.
   - Ne jamais ajouter `const` sur les constructeurs ou listes contenant des symboles issus d'une bibliothèque `deferred as`.

2. **Service Worker unique et Cache-First des bundles JS** :
   - Toujours conserver `--pwa-strategy=none` dans `scripts/render_build_web.sh` pour éviter la régénération de `flutter_service_worker.js` (qui entre en conflit avec `edupocket_sw.js` et bloque le démarrage).
   - Dans `philo_pocket/web/edupocket_sw.js`, conserver `main.dart.js` et les chunks `*.part.js` en stratégie **Cache-First** (ne jamais les pré-charger dans `APP_SHELL_URLS` à l'installation pour éviter un double téléchargement).
   - Incrémenter le build number dans `philo_pocket/pubspec.yaml` (`version: x.y.z+N`) lors de tout changement Web majeur afin que `version.json` déclenche `CLEAR_CODE_CACHE` chez les utilisateurs existants.

3. **Démarrage Web non bloquant (`web/index.html`)** :
   - Ne jamais charger de bibliothèque lourde (ex. PDF.js) ni lancer de pré-cache massif (`PRECACHE_COURSES`) avant l'événement `flutter-first-frame`.
   - Différer toute tâche d'arrière-plan après `flutter-first-frame` afin de ne pas saturer la bande passante mobile pendant l'affichage de la page d'accueil.

4. **Vérification de session rapide sur l'accueil (`WelcomeScreen`)** :
   - Ne jamais enchaîner séquentiellement plusieurs requêtes réseau bloquantes avant d'afficher ou rediriger depuis `WelcomeScreen` ; utiliser `Future.wait` avec un timeout court (5 s max) et un repli gracieux.
