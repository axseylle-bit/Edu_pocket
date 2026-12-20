// EduPocket / PhiloPocket — Service Worker PWA Hors-Ligne Intelligent
// Stratégie :
// - Navigations & fichiers critiques (index.html, flutter_bootstrap.js, main.dart.js) :
//   Network-First avec repli Cache (toujours à jour en ligne, 100 % accessible hors-ligne).
// - Assets statiques (cours .md, livres .md, polices, icônes, CanvasKit) :
//   Cache-First / Stale-While-Revalidate (instantané et disponible sans connexion).
// - Requêtes API externes (Supabase, IA, etc.) ou non-GET : jamais interceptées.

const CACHE_NAME = 'edupocket-offline-v1';

const APP_SHELL_URLS = [
  './',
  './index.html',
  './manifest.json',
  './favicon.png',
  './flutter_bootstrap.js',
  './main.dart.js',
  './icons/Icon-192.png',
  './icons/Icon-512.png',
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then(async (cache) => {
      // Pré-cache le shell sans faire échouer l'installation si un fichier optionnel manque.
      await Promise.allSettled(
        APP_SHELL_URLS.map(async (url) => {
          try {
            const response = await fetch(url, { cache: 'no-cache' });
            if (response && response.ok) {
              await cache.put(url, response.clone());
            }
          } catch (_) {}
        }),
      );
    }).then(() => self.skipWaiting()),
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(
        keys
          .filter((key) => key !== CACHE_NAME)
          .map((key) => caches.delete(key)),
      ),
    ).then(() => self.clients.claim()),
  );
});

self.addEventListener('message', (event) => {
  const data = event.data;
  if (!data) return;

  if (data.type === 'SKIP_WAITING') {
    self.skipWaiting();
    return;
  }

  if (data.type === 'PRECACHE_COURSES') {
    event.waitUntil(precachePhiloCoursesAndBooks());
  }
});

async function precachePhiloCoursesAndBooks() {
  try {
    const cache = await caches.open(CACHE_NAME);
    const manifestRes = await fetch('./assets/AssetManifest.json', {
      cache: 'no-cache',
    });
    if (!manifestRes || !manifestRes.ok) return;

    await cache.put('./assets/AssetManifest.json', manifestRes.clone());
    const manifest = await manifestRes.json();
    const assetKeys = Object.keys(manifest).filter(
      (key) =>
        key.startsWith('assets/courses/') ||
        key.startsWith('assets/books/') ||
        key.startsWith('assets/legal/') ||
        key.endsWith('FontManifest.json'),
    );

    // Pré-chargement par petits lots pour ne pas saturer la connexion mobile.
    const batchSize = 8;
    for (let i = 0; i < assetKeys.length; i += batchSize) {
      const batch = assetKeys.slice(i, i + batchSize);
      await Promise.allSettled(
        batch.map(async (assetPath) => {
          const url = './assets/' + assetPath;
          const existing = await cache.match(url);
          if (existing) return;
          try {
            const res = await fetch(url);
            if (res && res.ok) {
              await cache.put(url, res.clone());
            }
          } catch (_) {}
        }),
      );
    }
  } catch (_) {}
}

function isNetworkFirstAsset(pathname) {
  return (
    pathname === '/' ||
    pathname.endsWith('/index.html') ||
    pathname.endsWith('/flutter_bootstrap.js') ||
    pathname.endsWith('/main.dart.js') ||
    pathname.endsWith('/version.json') ||
    pathname.endsWith('/manifest.json')
  );
}

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET') return;

  const url = new URL(request.url);
  // Ne jamais intercepter les appels externes (Supabase, Google Fonts API, IA, etc.).
  if (url.origin !== self.location.origin) return;

  // Ne jamais mettre en cache le script du service worker lui-même.
  if (url.pathname.endsWith('/edupocket_sw.js')) return;

  // 1. Navigation SPA : Network-First puis repli vers index.html en cache.
  if (request.mode === 'navigate') {
    event.respondWith(
      fetch(request)
        .then((response) => {
          if (response && response.ok) {
            const copy = response.clone();
            caches.open(CACHE_NAME).then((cache) => {
              cache.put('./index.html', copy);
            });
          }
          return response;
        })
        .catch(async () => {
          const cache = await caches.open(CACHE_NAME);
          return (
            (await cache.match('./index.html')) ||
            (await cache.match('./')) ||
            Response.error()
          );
        }),
    );
    return;
  }

  // 2. Fichiers critiques de démarrage : Network-First puis repli Cache.
  if (isNetworkFirstAsset(url.pathname)) {
    event.respondWith(
      fetch(request)
        .then((response) => {
          if (response && response.ok) {
            const copy = response.clone();
            caches.open(CACHE_NAME).then((cache) => cache.put(request, copy));
          }
          return response;
        })
        .catch(async () => {
          const cache = await caches.open(CACHE_NAME);
          return (await cache.match(request)) || Response.error();
        }),
    );
    return;
  }

  // 3. Assets statiques (cours .md, livres, images, polices, canvaskit) :
  //    Cache-First + mise à jour en arrière-plan (Stale-While-Revalidate).
  event.respondWith(
    caches.open(CACHE_NAME).then(async (cache) => {
      const cached = await cache.match(request);
      const networkFetch = fetch(request)
        .then((response) => {
          if (response && response.ok) {
            cache.put(request, response.clone());
          }
          return response;
        })
        .catch(() => null);

      if (cached) {
        return cached;
      }
      const networkResponse = await networkFetch;
      return networkResponse || Response.error();
    }),
  );
});
