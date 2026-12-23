Simplified Caravan Advanced — final files
Game by Warren Woodhouse. Original code (c)2026 Warren Woodhouse.

Contents
--------
index.html            The game page. Upload it with everything below.
serviceworker.js      Offline worker, following the pattern from the
                      other game pages. The page registers this file.
sw.js                 The same offline worker under the shorter name.
                      The page falls back to it if serviceworker.js
                      is ever missing.
caravan-logo.png      The Caravan logo with the transparent background.
caravan-favicon.png   The card fan favicon, also the touch icon.
assets/               The game script, the styles, the header logos,
                      the logo, the favicon. Keep this folder beside
                      index.html with its name unchanged.
  assets/caravan-favicon-akmcce46.png
  assets/caravan-logo-zd9n54jd.png
  assets/gotgames-logo-4a7jys86.png
  assets/index-5q3cj194.css
  assets/index-vj9gyesw.js
  assets/simplified-caravan-logo-v342r82r.png

Uploading
---------
Put every file and the assets folder side by side in one folder on
GitHub Pages, for example games/caravanadvanced/. A first visit
online installs the offline copy. After that the game plays with no
connection: against the computer, against a friend on the same
device, or in the tactic solver. The match record, the saved solver
board, the games menu list are kept on the device, so they survive
offline visits too.

Opening index.html straight from a folder on your own machine also
plays. Browsers only allow service workers over https or localhost,
so the offline copy installs on the uploaded page rather than from
a local file.
