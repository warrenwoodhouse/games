# Sniff on itch.io (free release)

Sniff's first public home: **itch.io**, free, playable in the browser
plus Windows/Linux downloads. No VR headset required; Quest/WebXR/
Cardboard optional. Full pack with page copy, devlog draft and
checklists: `Sniff-itch-io-Release-Pack.md` (delivered alongside this
project). Account creation and uploading are Warren's steps — never
share the itch.io password or API key.

## Project settings

- Title **Sniff**, URL slug `sniff`, Classification **Games**,
  Kind of project **HTML** (browser play; downloads attach to the
  same page).
- Pricing: **No payments** for launch (completely free, no payment
  setup). Later option: **$0 or donate** (needs seller/payment setup;
  HTML projects take donations only). Revenue share is chosen by you,
  0-100%, default 10% - irrelevant while payments are off.
- Genre **Adventure**; tags: dog, animals, exploration, relaxing,
  cozy, 3d, casual, family-friendly, godot, short, cute.
- Comments on. Draft until tested, then Public.

## Web build

The included **Web** preset already has thread support OFF
(`variant/thread_support=false`), so no SharedArrayBuffer / COOP-COEP
headers are needed.

1. Godot 4.3+ with matching export templates; Compatibility renderer.
2. Export **Web** preset to an empty folder as `index.html`.
3. Smoke-test locally (audio/mouse capture need a click - normal).
4. Zip the folder **contents** - `index.html` at the ZIP root.
5. Upload; tick **This file will be played in the browser**.
6. Embed: in page, viewport **1280x720**, **Fullscreen button on**,
   **Mobile friendly on**, **SharedArrayBuffer support OFF**
   (only threaded exports need it; it is experimental and can break
   embeds).
7. Play the draft preview end-to-end before going public.

## Desktop downloads

Export the Windows/Linux presets, zip each folder
(`sniff-windows-vX.Y.Z.zip`, `sniff-linux-vX.Y.Z.zip` - keep the
platform word in the filename), upload to the same page, check the
platform icons. Linux: preserve the executable bit or note
`chmod +x Sniff.x86_64`.

## Butler (updates)

```bash
butler login   # once, on your own machine
butler push build/web     yourname/sniff:html5   --userversion 0.1.0
butler push build/windows yourname/sniff:windows --userversion 0.1.0
butler push build/linux   yourname/sniff:linux   --userversion 0.1.0
butler status yourname/sniff
```

First push only: tick "played in the browser" + embed settings on the
Edit page once; they stick per channel. Bump `--userversion` every
release and post a short devlog.

## Assets

Cover **630x500** (logo readable at thumbnail size), 3-5 gameplay
screenshots, one short looping GIF of sniffing a trail for the
description. Controls + "no VR headset required" near the top of the
description.

## Also free

GitHub Pages (same web build), Game Jolt, Newgrounds. Steam later if
wanted (US$100 fee - see docs/STEAM-RELEASE.md).
