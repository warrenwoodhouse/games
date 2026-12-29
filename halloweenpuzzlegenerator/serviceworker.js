/*
 * Halloween Puzzle Expert Generator — offline service worker.
 *
 * Following Warren's maps: a copy of serviceworker.js lives in each
 * page's own folder, and index.html registers it from that folder.
 * Upload this file in the SAME folder as index.html and every
 * icon-*.png on GitHub Pages (games/halloweenpuzzlegenerator).
 * A first visit online saves the page and all 32 icons; after that
 * the generator works with no connection. Online visits are
 * network-first, so updates are picked up straight away and the
 * saved copy is refreshed in passing.
 */

// Cache name scoped by this folder's pathname, so each page folder
// keeps its own cache and never clobbers another page's. The final
// suffix marks this upload, so older saved copies are cleared out.
var CACHE_PREFIX = "halloween-puzzle-generator-";
var CACHE_NAME = CACHE_PREFIX + new URL(self.registration.scope).pathname + "-final-2026-12-24";

// Saved on install: the page itself, all 32 piece icons beside it,
// Warren's sticky header plugin and the favicon.
var ICON_FILES = [
  "icon-pumpkin.png", "icon-witchhat.png", "icon-ghost.png", "icon-skull.png",
  "icon-bat.png", "icon-broom.png", "icon-bone.png", "icon-owl.png",
  "icon-witch.png", "icon-cauldron.png", "icon-candles.png", "icon-flowerskull.png",
  "icon-spiderweb.png", "icon-tombstonecrow.png", "icon-riptombstone.png", "icon-crystalball.png",
  "icon-lollipop.png", "icon-coffinghosts.png", "icon-woodencoffin.png", "icon-bow.png",
  "icon-jar.png", "icon-spellbook.png", "icon-pinkspider.png", "icon-frankensteinbucket.png",
  "icon-potion.png", "icon-vampire.png", "icon-gingerbread.png", "icon-skullcandle.png",
  "icon-eyeball.png", "icon-orangecoffin.png", "icon-dragon.png", "icon-zombiehand.png"
];
var PRECACHE_URLS = [
  self.registration.scope,
  new URL("index.html", self.registration.scope).href,
  "https://warrenwoodhouse.github.io/games/plugins/header/plugin.js",
  "https://raw.githubusercontent.com/warrenwoodhouse/favicons/main/halloweenpuzzle.ico"
].concat(ICON_FILES.map(function (file) {
  return new URL(file, self.registration.scope).href;
}));

self.addEventListener("install", function (event) {
  event.waitUntil(
    caches.open(CACHE_NAME).then(function (cache) {
      // Save each file on its own so one unreachable extra cannot
      // stop the page and icons themselves being saved.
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

  // Network-first with saved-copy fallback, as on the maps.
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
        // A page visit with nothing saved for that exact address
        // still gets the saved generator page.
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
