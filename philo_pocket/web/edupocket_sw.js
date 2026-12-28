// EduPocket / PhiloPocket — Service Worker PWA Hors-Ligne Intelligent (v2)
// Stratégie optimisée pour mobile (3G/4G) :
// - Fichiers de contrôle légers (index.html, flutter_bootstrap.js, version.json, manifest.json) :
//   Network-First avec repli Cache (toujours à jour en ligne, 100 % accessible hors-ligne).
// - Bundles JS compilés (main.dart.js et chunks différés *.part.js) :
//   Cache-First pur (ouverture instantanée dès la 2e visite ; purgés proprement via CLEAR_CODE_CACHE
//   dès que version.json détecte un nouveau déploiement).
// - Assets statiques (cours .md, livres .md, polices, icônes, CanvasKit) :
//   Cache-First + mise à jour en arrière-plan (Stale-While-Revalidate).
// - Requêtes API externes (Supabase, IA, etc.) ou non-GET : jamais interceptées.

const CACHE_NAME = 'edupocket-offline-v13';

// Shell léger uniquement : on ne pré-charge PAS main.dart.js ici pour éviter un double
// téléchargement pendant l'ouverture initiale de la page d'accueil.
const APP_SHELL_URLS = [
  './',
  './index.html',
  './manifest.json',
  './favicon.png',
  './flutter_bootstrap.js',
  './icons/Icon-192.png',
  './icons/Icon-512.png',
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then(async (cache) => {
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

  if (data.type === 'CLEAR_CODE_CACHE') {
    event.waitUntil(
      clearCompiledCodeCache().finally(() => {
        if (event.ports && event.ports[0]) {
          event.ports[0].postMessage({ cleared: true });
        }
      }),
    );
    return;
  }

  if (data.type === 'PRECACHE_COURSES') {
    event.waitUntil(precachePhiloCoursesAndBooks());
  }
});

async function clearCompiledCodeCache() {
  try {
    const cache = await caches.open(CACHE_NAME);
    const requests = await cache.keys();
    await Promise.all(
      requests.map((req) => {
        const pathname = new URL(req.url).pathname;
        if (
          isCodeBundleAsset(pathname) ||
          pathname.endsWith('.md') ||
          pathname.endsWith('/flutter_bootstrap.js') ||
          pathname.endsWith('/index.html') ||
          pathname === '/'
        ) {
          return cache.delete(req);
        }
        return Promise.resolve(false);
      }),
    );
  } catch (_) {}
}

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

    // Pré-chargement doux par petits lots de 4 pour ne pas saturer une connexion mobile.
    const batchSize = 4;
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
    pathname.endsWith('/version.json') ||
    pathname.endsWith('/manifest.json') ||
    pathname.endsWith('.md')
  );
}

function isCodeBundleAsset(pathname) {
  return (
    pathname.endsWith('/main.dart.js') ||
    /\/main\.dart\.js_\d+\.part\.js$/.test(pathname) ||
    pathname.endsWith('.part.js') ||
    pathname.includes('/canvaskit/')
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

  // 2. Petits fichiers de contrôle : Network-First puis repli Cache.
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

  // 3. Bundles JS compilés (main.dart.js et *.part.js) : Cache-First pur.
  //    La mise à jour lors d'un nouveau déploiement est pilotée par version.json -> CLEAR_CODE_CACHE.
  if (isCodeBundleAsset(url.pathname)) {
    event.respondWith(
      caches.open(CACHE_NAME).then(async (cache) => {
        const cached = await cache.match(request);
        if (cached) {
          return cached;
        }
        try {
          const response = await fetch(request);
          if (response && response.ok) {
            cache.put(request, response.clone());
          }
          return response;
        } catch (_) {
          return Response.error();
        }
      }),
    );
    return;
  }

  // 4. Assets statiques (cours .md, livres, images, polices, canvaskit) :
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
