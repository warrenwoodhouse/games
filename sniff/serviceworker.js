/* Sniff — offline service worker.
   Follows Warren's maps pattern: upload this file beside index.html in the
   same GitHub Pages folder (e.g. /games/sniff/). A first visit online
   installs the offline copy; after that the game plays with no connection.
   The cache name is scoped to this folder's path, so it never clashes with
   the workers for Warren's other games and maps on the same domain. */

var SCOPE_PATH = new URL(self.registration.scope).pathname;
var CACHE = 'sniff-' + SCOPE_PATH.replace(/[^a-z0-9]+/gi, '-').replace(/^-+|-+$/g, '');

/* Everything the page needs to run offline. The games header plugin and a
   favicon file are not referenced by the current page, so they are not
   listed; if either is added later, add its path here. Entries are cached
   one by one so a single missing optional file cannot block the install. */
var PRECACHE = [
  './',
  './index.html',
  './assets/three.min.js',
  './assets/sniff-logo-transparent.png'
];

self.addEventListener('install', function (event) {
  event.waitUntil(
    caches.open(CACHE).then(function (cache) {
      return Promise.all(PRECACHE.map(function (url) {
        return cache.add(url).catch(function () { /* optional asset missing: skip it */ });
      }));
    }).then(function () { return self.skipWaiting(); })
  );
});

self.addEventListener('activate', function (event) {
  event.waitUntil(
    caches.keys().then(function (keys) {
      return Promise.all(keys.map(function (key) {
        /* Drop older Sniff caches for this same folder only, never another
           game's or map's cache elsewhere on the domain. */
        if (key !== CACHE && key.indexOf(CACHE) === 0) return caches.delete(key);
        return null;
      }));
    }).then(function () { return self.clients.claim(); })
  );
});

self.addEventListener('fetch', function (event) {
  var request = event.request;
  if (request.method !== 'GET') return;

  var url = new URL(request.url);
  var sameOrigin = url.origin === self.location.origin;
  var isFont = url.hostname === 'fonts.googleapis.com' ||
               url.hostname === 'fonts.gstatic.com';
  if (!sameOrigin && !isFont) return; /* let everything else go to the network */

  /* Network-first: fresh copy when online (and saved for later),
     saved copy when offline. Navigations fall back to the cached page. */
  event.respondWith(
    fetch(request).then(function (response) {
      if (response && (response.ok || response.type === 'opaque')) {
        var copy = response.clone();
        caches.open(CACHE).then(function (cache) { cache.put(request, copy); });
      }
      return response;
    }).catch(function () {
      return caches.match(request, { ignoreSearch: true }).then(function (cached) {
        if (cached) return cached;
        if (request.mode === 'navigate') {
          return caches.match('./index.html').then(function (shell) {
            return shell || caches.match('./');
          });
        }
        return Response.error();
      });
    })
  );
});
