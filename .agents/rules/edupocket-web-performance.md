---
description: Garde-fous de performance Web mobile pour EduPocket / PhiloPocket (Service Worker unique, démarrage rapide, stabilité des routes).
---

# Règles de performance Web mobile (EduPocket / PhiloPocket)

Respecter impérativement ces règles pour toute modification touchant au routeur, au Service Worker, à `index.html` ou au build Web Render :

1. **Stabilité des routes avant tout (pas de fragmentation massive en `.part.js`)** :
   - Ne PAS convertir massivement les routes de `app_router.dart` en `deferred as` : cela provoque une explosion combinatoire de centaines de fichiers `.part.js` qui cassent la navigation sur réseau mobile (Mythes 3D, TP, etc.).
   - Garder des imports directs dans `app_router.dart` pour garantir une ouverture instantanée et 100 % fiable de tous les modules, y compris hors-ligne.

2. **Service Worker unique et Cache-First de `main.dart.js`** :
   - Toujours conserver `--pwa-strategy=none` dans `scripts/render_build_web.sh` pour éviter la régénération de `flutter_service_worker.js` (qui entre en conflit avec `edupocket_sw.js` et bloque le démarrage).
   - Dans `philo_pocket/web/edupocket_sw.js`, conserver `main.dart.js` en stratégie **Cache-First** (ne jamais le pré-charger dans `APP_SHELL_URLS` à l'installation pour éviter un double téléchargement).
   - Incrémenter le build number dans `philo_pocket/pubspec.yaml` (`version: x.y.z+N`) lors de tout changement Web majeur afin que `version.json` déclenche `CLEAR_CODE_CACHE` chez les utilisateurs existants.

3. **Démarrage Web non bloquant (`web/index.html`)** :
   - Ne jamais charger de bibliothèque lourde (ex. PDF.js) ni lancer de pré-cache massif (`PRECACHE_COURSES`) avant l'événement `flutter-first-frame`.
   - Différer toute tâche d'arrière-plan après `flutter-first-frame` afin de ne pas saturer la bande passante mobile pendant l'affichage de la page d'accueil.

4. **Vérification de session rapide sur l'accueil (`WelcomeScreen`)** :
   - Ne jamais enchaîner séquentiellement plusieurs requêtes réseau bloquantes avant d'afficher ou rediriger depuis `WelcomeScreen` ; utiliser `Future.wait` avec un timeout court (5 s max) et un repli gracieux.
