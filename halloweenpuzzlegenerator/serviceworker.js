/*
 * Halloween Puzzle Expert Generator — offline service worker.
 *
 * Following Warren's maps (warrenwoodhouse.github.io/maps): a copy of
 * serviceworker.js lives in each page's own folder, and index.html
 * registers it from that folder. Upload this file in the SAME folder
 * as the generator's index.html on GitHub Pages. A first visit online
 * installs the offline copy; after that the generator works with no
 * connection. Online visits are network-first, so updates are picked
 * up straight away and the cache is refreshed in passing.
 */

// Cache name scoped by this folder's pathname, as on the maps, so each
// page folder keeps its own cache and never clobbers another page's.
var CACHE_PREFIX = "halloween-puzzle-generator-";
var CACHE_NAME = CACHE_PREFIX + new URL(self.registration.scope).pathname;

// Saved on install: the page itself, Warren's sticky header plugin and
// the favicon — everything the generator needs to run offline.
var PRECACHE_URLS = [
  self.registration.scope,
  new URL("index.html", self.registration.scope).href,
  "https://warrenwoodhouse.github.io/games/plugins/header/plugin.js",
  "https://raw.githubusercontent.com/warrenwoodhouse/games/main/halloweenpuzzlegenerator/favicon.ico"
];

self.addEventListener("install", function (event) {
  event.waitUntil(
    caches.open(CACHE_NAME).then(function (cache) {
      // Cache each file on its own so one unreachable extra (say the
      // favicon host is down) cannot stop the page itself being saved.
      return Promise.all(PRECACHE_URLS.map(function (url) {
        return cache.add(url).catch(function () { /* saved on a later visit instead */ });
      }));
    }).then(function () {
      return self.skipWaiting();
    })
  );
});

self.addEventListener("activate", function (event) {
  event.waitUntil(
    caches.keys().then(function (names) {
      return Promise.all(names.map(function (name) {
        // Clear out this generator's older caches; leave other pages' alone.
        if (name.indexOf(CACHE_PREFIX) === 0 && name !== CACHE_NAME) {
          return caches.delete(name);
        }
        return null;
      }));
    }).then(function () {
      return self.clients.claim();
    })
  );
});

self.addEventListener("fetch", function (event) {
  var request = event.request;
  if (request.method !== "GET") return;

  // Network-first with cache fallback, as on the maps.
  event.respondWith(
    fetch(request).then(function (response) {
      if (response && (response.status === 200 || response.type === "opaque")) {
        var copy = response.clone();
        caches.open(CACHE_NAME).then(function (cache) {
          cache.put(request, copy);
        });
      }
      return response;
    }).catch(function () {
      return caches.match(request, { ignoreSearch: true }).then(function (cached) {
        if (cached) return cached;
        // A page navigation with nothing cached for that exact URL
        // still gets the saved generator shell.
        if (request.mode === "navigate") {
          return caches.match(new URL("index.html", self.registration.scope).href)
            .then(function (shell) {
              return shell || caches.match(self.registration.scope);
            })
            .then(function (shell) {
              return shell || new Response(
                "Offline, and no saved copy of the Halloween Puzzle Expert Generator yet. " +
                "Visit the page once while online and it will work offline after that.",
                { status: 503, headers: { "Content-Type": "text/plain; charset=utf-8" } }
              );
            });
        }
        return new Response("", { status: 503, statusText: "Offline" });
      });
    })
  );
});
