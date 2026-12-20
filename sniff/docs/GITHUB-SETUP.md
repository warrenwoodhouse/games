# GitHub setup & hosting

## Push the project to GitHub

```sh
cd sniff
git init
git add .
git commit -m "Sniff Godot scaffold"
git branch -M main
git remote add origin https://github.com/warrenwoodhouse/sniff.git
git push -u origin main
```

(Create the empty `sniff` repository on GitHub first, or use
`gh repo create warrenwoodhouse/sniff --public --source=. --push`.)

## Hosting the web build

Export the Web preset (build/web/index.html + .wasm/.pck), then host
that folder. Options:

- **GitHub Pages** (free, HTTPS - required for WebXR): push the export
  to a `gh-pages` branch or a `docs/` folder and enable Pages.
  Caveat: GitHub Pages cannot set custom HTTP headers. Godot 4 web
  builds historically needed Cross-Origin-Opener-Policy (COOP) and
  Cross-Origin-Embedder-Policy (COEP) headers for SharedArrayBuffer /
  threads. This scaffold sets `variant/thread_support=false` in the
  Web preset, which avoids needing those headers on GitHub Pages.
  If you enable threads later, host somewhere that can set COOP/COEP
  (e.g. Cloudflare Pages, Netlify, itch.io) or use a service-worker
  COI shim.
- **itch.io** (free): upload the exported folder as a zip, tick
  "This file will be played in the browser". Headers handled for you.
  Good first public test home.
- **Cloudflare Pages / Netlify** (free tiers): can set COOP/COEP
  headers in config if ever needed.

## WebXR notes

- WebXR only works over **HTTPS** (GitHub Pages/itch.io qualify).
- The Enter VR button only shows when the browser reports
  `immersive-vr` support. No headset = no button = normal play.
- Google Cardboard: open the page in Chrome on Android, tap Enter VR,
  slot the phone into the viewer. Gaze/movement still uses the same
  controller logic; there are no hand controllers in Cardboard.
