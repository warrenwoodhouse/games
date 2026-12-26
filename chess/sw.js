/*
 * Offline Service Worker Plugin
 *
 * Author: Warren Woodhouse - github.com/warrenwoodhouse
 * Documentation: github.com/warrenwoodhouse/offlinefunctionality
 *
 * Warren Chess: upload this file in the SAME folder as the game's
 * index.html on GitHub Pages, with sw.js beside it. A first visit online
 * installs the offline copy; after that the game plays with no
 * connection. Online visits are network-first, so updates are picked up
 * straight away and the cache is refreshed in passing.
 */

// Cache name scoped by this folder's pathname, so each page folder keeps
// its own cache and never clobbers another page's.
var CACHE_PREFIX = "warren-chess-v2-";
var CACHE_NAME = CACHE_PREFIX + new URL(self.registration.scope).pathname;

// Saved on install: the page itself plus every file it needs to run
// offline, in both the flat layout (logo.png beside index.html) and the
// assets/ layout. Each file is cached on its own, so one missing extra
// cannot stop the page itself being saved.
var PRECACHE_URLS = [
  self.registration.scope,
  new URL("index.html", self.registration.scope).href,
  new URL("create-your-own-board.html", self.registration.scope).href,
  new URL("lessons.html", self.registration.scope).href,
  new URL("practice-drills.html", self.registration.scope).href,
  new URL("logo.png", self.registration.scope).href,
  new URL("favicon.ico", self.registration.scope).href,
  new URL("favicon.png", self.registration.scope).href,
  new URL("assets/logo.png", self.registration.scope).href,
  new URL("assets/favicon.ico", self.registration.scope).href,
  new URL("assets/favicon.png", self.registration.scope).href,
  "https://warrenwoodhouse.github.io/games/plugins/header/plugin.js"
];

self.addEventListener("install", function (event) {
  event.waitUntil(
    caches.open(CACHE_NAME).then(function (cache) {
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
        // Clear out this game's older caches; leave other pages' alone.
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

  // Network-first with cache fallback.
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
        // still gets the saved game shell.
        if (request.mode === "navigate") {
          return caches.match(new URL("index.html", self.registration.scope).href)
            .then(function (shell) {
              return shell || caches.match(self.registration.scope);
            })
            .then(function (shell) {
              return shell || new Response(
                "Offline, and no saved copy of Warren Chess yet. " +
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
