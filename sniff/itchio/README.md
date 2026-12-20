# Sniff — itch.io Release Pack

**Game:** Sniff — you are Biscuit the dog, following scent trails to discover hidden places.
**Maker:** Warren Woodhouse, with Cirrus.
**Plan:** Free release on itch.io — playable in the browser, plus downloadable Windows and Linux builds. No VR headset required; Quest / WebXR / Cardboard optional.
**Prepared:** 20 December 2026. Platform details checked that day; re-check in itch.io's dashboard before publishing, as settings and policies change.

> **Honest boundary:** Cirrus cannot create your itch.io account or upload for you without your login, and you should never share your password. Everything in this pack is prepared so your part is: create the account, create the project, paste the copy, upload the files, tick the boxes, press Publish. If you later want help with uploads, itch.io API keys / butler login are yours to authorise on your own machine — never paste passwords or API keys into chat.

---

## 1. Why itch.io first

- **Free to publish.** Hosting pages and files costs nothing; a free game with payments off costs exactly zero.
- **Browser play on the page** — one click and someone is Biscuit. Perfect for sharing a link.
- **Downloads too** — Windows and Linux builds sit on the same page.
- **You keep ownership**, no DRM is added, and itch.io doesn't run ads on your page.
- **Open revenue sharing:** if you ever charge or accept donations, you choose itch.io's cut from 0% to 100% (default 10%). Payment processors (PayPal/Stripe) still take roughly $0.30 + 2.9% per transaction — which is why tiny donations mostly evaporate.
- Great place to gather feedback before deciding whether Steam's US$100 is worth it later.

## 2. Account setup (Warren's steps, ~10 minutes)

1. Go to itch.io and **Register**. Pick a username you'll keep — it becomes your address: `yourname.itch.io`. Something like `warrenwoodhouse` keeps your projects together.
2. Verify your email.
3. Optional but recommended: add a profile picture, a short bio ("I make small games and maps…"), and links (GitHub, City Hotspots).
4. In **Settings**, check:
   - **Display name / profile** — how you appear.
   - **Seller settings** — only needed if you take money (see §4). For a purely free release with **No payments**, you can skip payment setup entirely.
   - **API keys** — only needed for butler uploads from your computer (§8). Generate one when ready; treat it like a password.

## 3. Create the project

Dashboard → **Create new project**, then fill in:

| Field | Sniff setting |
|---|---|
| Title | **Sniff** |
| Project URL | `sniff` (so `yourname.itch.io/sniff`) — grab it early, URLs are first-come |
| Short description / tagline | See §10 (one line, shown in search results) |
| Classification | **Games** |
| Kind of project | **HTML** — this is what makes the browser build playable on the page. Downloadable Windows/Linux files can still be attached to the same project. |
| Release status | **Released** when ready (or *In development* if you want to signal more levels coming — honest either way; "In development" invites feedback) |
| Pricing | See §4 |
| Uploads | Web ZIP (played in browser) + Windows ZIP + Linux ZIP (§6–§7) |
| Cover image | 630×500 (§11) |
| Screenshots | 3–5 (§11) |
| Genre | **Adventure** (primary). |
| Tags | See §5 |
| Community | **Comments** on (§12) |
| Visibility | **Draft** while setting up → **Public** at launch. Use the secret URL to preview/share with testers first. |

Also answer any **content / AI-disclosure** questions honestly if the form asks — itch.io has tightened disclosure and indexing rules; accurate answers keep the page indexable in search/browse.

## 4. Pricing: free, donations, and the revenue-share choice

Three pricing modes exist. For Sniff, recommended order:

1. **No payments (recommended for launch).** Completely free, no checkout, no donation prompt, no payment account, no tax interview. Players just click Play / Download. Zero cost, zero admin.
2. **$0 or donate.** Free to download/play, with a suggested donation. Requires seller/payment setup (PayPal or Stripe, payout mode, tax details). Note: for HTML/browser projects, payments are donations only — you can't sell access to the browser build. Also, card fees (~$0.30 + 2.9%) eat small tips, so a suggested donation under ~$2 mostly goes to the processor.
3. **Paid.** Minimum price to own/download. Not the plan for Sniff; listed for completeness. (Browser build still can't be paywalled this way — paid access needs a Downloadable project.)

**Revenue share:** in Seller Settings you set itch.io's percentage anywhere from **0% to 100%**; default is **10%**. If you ever enable donations, leaving the default 10% (or a bit more) is a kind way to support the platform that hosts you free; 0% is allowed and not frowned upon. This choice is irrelevant while pricing is **No payments** — there's nothing to share.

**Recommendation:** launch **No payments**. If players ask how to support you later, switch to **$0 or donate** then — it takes minutes and doesn't break existing downloads.

## 5. Genre and tags

- **Genre:** Adventure
- **Tags** (pick ~10, honest ones — tags drive discovery):
  `dog`, `animals`, `exploration`, `relaxing`, `cozy`, `3d`, `casual`, `family-friendly`, `vr` (only because VR is supported optionally — if the tag implies VR-required to you, drop it and say "optional VR" in the description instead), `godot`, `short`, `cute`
- **Made with:** Godot (if the form offers an engine field)
- **Average session:** a few minutes / short
- **Languages:** English
- **Inputs:** Keyboard, Mouse, Gamepad, Touchscreen (and VR controllers optionally)

## 6. Web build upload (the important one)

Sniff's Godot project already includes a **Web** export preset (`export_presets.cfg`) with **thread support off** (`variant/thread_support=false`) and extensions off. That single choice avoids most itch.io web headaches.

### Export from Godot

1. Install Godot 4.3+ and the **export templates for your exact version** (Editor → Manage Export Templates → Download and Install).
2. Confirm the renderer is **Compatibility** (Project Settings → Rendering) — web exports don't run Forward+/Mobile.
3. Project → Export → **Web** preset → Export Project into an empty folder, naming the file **`index.html`**.
4. Check the folder contains `index.html` plus the `.js`, `.wasm` and `.pck` files.
5. Smoke-test locally before uploading (e.g. `python3 -m http.server -d build/web 8000`, open it, play 30 seconds). Note: audio starts after a click (browser rule), and mouse capture needs a user gesture — both normal.

### Zip it correctly

- Zip the **contents** of the web folder so **`index.html` is at the root of the ZIP** — not inside a subfolder. This is the number-one cause of "game won't load" on itch.io.
- Name it clearly, e.g. `sniff-web-v0.1.0.zip`.

### Upload and embed settings

On the project's Edit page → Uploads:

1. Upload the web ZIP.
2. Tick **"This file will be played in the browser"**.
3. Embed options:
   - **Embed in page** (not click-to-launch pop-up) so the game is right there.
   - **Viewport dimensions: 1280 × 720** (16:9, matches the game; use 960 × 540 if you prefer a smaller embed — keep 16:9 either way).
   - **Fullscreen button: on.**
   - **Mobile friendly: on** — phones then launch fullscreen on tap, which suits Sniff's touch controls.
   - **SharedArrayBuffer support: OFF.** Only threaded Godot exports need it (they require COOP/COEP cross-origin-isolation headers). Sniff's preset has threads off, so leave this unticked — ticking it is described by itch.io as experimental and can break embeds (e.g. YouTube in comments) and cross-domain requests. If you ever turn thread support on for performance, *then* tick SharedArrayBuffer support — and expect some browsers to still refuse.
4. Save, then use **View page** / the draft preview to actually play it in the browser before going public. Test: menu → Play, sniffing, Options, fullscreen, and on a phone if you can.

**VR note:** WebXR needs HTTPS — itch.io serves over HTTPS, so the optional Enter VR route (Quest Browser / Cardboard) can work from the itch.io page. It remains strictly optional; the page copy says so plainly.

## 7. Downloadable Windows and Linux builds

The Godot project includes desktop presets (**Windows Desktop (Steam)** and **Linux (Steam)** — same builds work for itch.io; rename the outputs for clarity).

1. Export Windows → folder with `Sniff.exe` (PCK embedded). Zip the folder contents as `sniff-windows-v0.1.0.zip`.
2. Export Linux → `Sniff.x86_64`. Make sure the executable bit survives zipping (zip from Linux, or note in the description: `chmod +x Sniff.x86_64`). Zip as `sniff-linux-v0.1.0.zip`.
3. Upload both to the same project page. itch.io detects platforms from filenames — keep `windows` / `linux` in the names, and tick the platform icons manually if it guesses wrong.
4. Optional later: macOS build (needs signing/notarisation to avoid scary warnings — skip for v1), Android APK (the Quest preset is VR-specific; a flat Android build is a separate preset if wanted).

Test each download once from the draft page, ideally on a machine/profile that has never run the game.

## 8. Butler CLI (repeat uploads without the web form)

Butler is itch.io's command-line uploader. It sends only changed files, versions each push, and is the sane way to update.

```bash
# One-time: download butler from itch.io, then log in (opens browser / uses API key)
butler login

# Push the web build folder (unzipped) to the html5 channel
butler push build/web yourname/sniff:html5 --userversion 0.1.0

# Push desktop builds to their channels
butler push build/windows yourname/sniff:windows --userversion 0.1.0
butler push build/linux   yourname/sniff:linux   --userversion 0.1.0

# Check what's live
butler status yourname/sniff
```

- Replace `yourname` with your itch.io username.
- **First push only:** afterwards, open the Edit page once and tick **"This file will be played in the browser"** on the `html5` upload and set viewport/fullscreen/mobile-friendly (§6). The setting sticks for later pushes to that channel.
- Channel names matter: `html5`, `windows`, `linux` are recognised; itch.io infers platform from the channel name.
- Keep `--userversion` honest and increasing (0.1.0, 0.1.1, 0.2.0…). Players always get the latest; old builds remain available to roll back.
- Never share your butler credentials/API key in chat or commit them to GitHub.

## 9. Page design quick wins

- Use the Sniff logo and a warm park screenshot as the page background/header if you customise the theme; keep text readable (dark text on light, or vice versa — check both).
- Put the **controls** and **"no VR headset required"** near the top of the description — that's the first thing players look for.
- Add a **GIF** of Biscuit sniffing a trail near the top of the description (§11) — motion sells a scent game better than words.
- Link your other work (City Hotspots, GitHub) at the bottom, not the top.

## 10. Page copy (copy-paste ready)

### Short description / tagline (search results, one line)

> You are Biscuit the dog. Follow scent trails, sniff out hidden places, good dog. Free, no VR headset required.

### Long description

> **Sniff** is a small, cosy 3D game about seeing the world through a dog's nose.
>
> You are **Biscuit**. The park is full of smells — a bakery, a pond, a campfire, a lavender garden, and one very lost tennis ball. Follow the drifting scent trails, hold your nose down to sniff, and watch the scent meter rise as you close in. Find them all. Good dog.
>
> **No VR headset required.** Sniff is fully playable with keyboard and mouse, gamepad, or touch. If you do have a headset, optional VR is supported: Meta Quest (Quest Browser) and Google Cardboard via WebXR.
>
> **Features**
> - Five hidden scents to discover in a sunny little park (more levels planned)
> - Scent trails that drift on the wind — sniffing is the map
> - A proper dog sniff: bursts of short, keen inhalations that quicken as the trail gets stronger
> - Main menu with Options: sound, scent-trail visibility, camera sensitivity, graphics quality
> - Play in your browser, or download for Windows and Linux
> - Free. No ads, no accounts, no nonsense.
>
> **Controls**
> - **Keyboard/mouse:** WASD move, mouse look (click to capture, Esc to release), hold **E** to sniff, **Shift** to sprint, **M** for main menu
> - **Gamepad:** left stick move, right stick look, X/Square sniff
> - **Touch:** drag to look, on-screen buttons to move and sniff
> - **Optional VR:** Quest thumbstick to move, trigger to sniff
>
> Made with Godot by Warren Woodhouse, with Cirrus. Feedback welcome — tell Biscuit what he should sniff next.

Adjust the feature list to match the exact build you upload (levels count, VR state) — honest copy keeps comments friendly.

## 11. Cover image, screenshots and GIF checklist

- [ ] **Cover image 630 × 500** (315×250 minimum; same 63:50 ratio). Sniff logo big and readable at thumbnail size, Biscuit/park behind it, no tiny text. Static PNG is fine; an animated GIF cover is allowed but must avoid flashing/strobe effects.
- [ ] **3–5 screenshots**, 16:9, actual gameplay: (1) main menu with logo, (2) following a scent trail, (3) nose-down sniffing with meter high, (4) discovering a scent, (5) Options menu or a pretty park view.
- [ ] **One short GIF** (3–6 seconds, looping) of trail-following/sniffing for the description. Keep it under a few MB so the page loads fast.
- [ ] Optional: a simple banner/header image if you theme the page.
- [ ] Check every image at small size — if you can't read "Sniff" in a thumbnail, simplify.

Cirrus can generate/resize the cover from the existing transparent logo (`sniff-logo-transparent.png`) on request.

## 12. Community, comments and analytics

- **Comments: on.** Reply to early commenters personally; pin/favourite helpful feedback. Set comment rules in one friendly line ("Be kind — Biscuit reads these").
- **Devlogs:** post updates as devlogs (§13) — followers get notified, and devlogs are how itch.io players discover growing games.
- **Follow button:** mention "Follow for new levels" in the description/devlog.
- **Analytics:** itch.io gives basic page views/downloads in the dashboard. That's enough; no third-party trackers needed. Watch: views → plays conversion (cover/tagline), plays → comments (engagement), and which download (web vs Windows vs Linux) people choose.
- **Ratings:** players can rate; don't beg for 5 stars — ask for honest feedback and one thing to sniff next.

## 13. Devlog launch post (draft)

**Title:** Sniff is live — you are Biscuit, follow your nose 🐶

> Hello! **Sniff** is my little free game about being a dog.
>
> You play as Biscuit in a sunny park. Five scents are hidden out there — a bakery, a pond, a campfire, a lavender garden and a lost tennis ball — and the only map you get is your nose. Follow the drifting trails, hold E to sniff, and feel the trail get stronger as you close in.
>
> It plays right here in your browser, and there are Windows and Linux downloads too. **No VR headset required** — keyboard, mouse, gamepad and touch all work. (Quest and Cardboard owners: optional VR is in there for you.)
>
> This is the first release, and more levels are planned — seaside, autumn woods, a snowy village… Tell me in the comments what Biscuit should sniff next, and if anything misbehaves on your machine, tell me that too.
>
> Good dog. 🐾
> — Warren (with Cirrus)

## 14. Updating versions

1. Make changes, bump the version (menu/footer + `--userversion`).
2. Re-export web + desktop builds; smoke-test locally.
3. `butler push` each channel (§8) — or replace uploads via the Edit page.
4. Post a short devlog: what changed, what's next. Followers get notified.
5. Keep a `CHANGELOG` in the repo; paste the relevant bit into the devlog.
6. If an update breaks something, roll back by re-pushing the previous build folder with a higher version string, and say so in a devlog. Honesty again — it works.

## 15. Release checklist

**Before publishing**
- [ ] Account created, username chosen, email verified
- [ ] Project created: title, URL `sniff`, classification Games, kind HTML
- [ ] Pricing set to **No payments** (or donations, with seller setup done)
- [ ] Genre Adventure; tags set; inputs/languages/session length set
- [ ] Web build exported (threads off), `index.html` at ZIP root, uploaded, "played in the browser" ticked
- [ ] Embed: 1280×720, fullscreen on, mobile friendly on, SharedArrayBuffer **off**
- [ ] Windows + Linux ZIPs uploaded, platform icons correct
- [ ] Cover 630×500, 3–5 screenshots, GIF in description
- [ ] Short + long description pasted, controls near the top, copy matches the build
- [ ] Comments on; content/AI-disclosure questions answered honestly
- [ ] Draft preview played end-to-end: menu, Play, sniff, discover, Options, fullscreen, phone
- [ ] Downloads tested from the draft page

**Launch day**
- [ ] Visibility: Draft → **Public**
- [ ] Publish the launch devlog (§13)
- [ ] Share the link (your GitHub/community, socials) — one honest post, no spam
- [ ] Reply to first comments

**First week**
- [ ] Watch views/plays/downloads; fix anything players trip on
- [ ] Ship a small 0.1.1 if needed via butler + devlog
- [ ] Decide the next level from feedback

## 16. Cross-posting free alternatives (same builds, more doors)

- **GitHub Pages** — host the web build at your own address (`warrenwoodhouse.github.io/...`). Threads-off export means no COOP/COEP problem. Link itch.io ↔ GitHub both ways.
- **Game Jolt** — free upload, community/devlogs; reuse the same copy, cover and builds.
- **Newgrounds** — free browser/downloadable portal; community voting ("Under Judgment") at first, so launch there when the build is solid.
- **Microsoft Store** — individual registration is free; a later step if you want a Windows-store presence.
- **CrazyGames / Poki** — free to submit, ad-revenue share, but selective and may want web exclusivity. Only after reading terms carefully; not needed for launch.
- **Steam** — later, if Sniff grows: US$100 Steam Direct fee, likely never recouped by a fully free game (see the Steam pack). itch.io first builds the audience that makes that decision easy.

Keep one canonical link (itch.io) in your bios/posts so feedback gathers in one place.

## 17. Sources

Checked 20 December 2026; platform rules change, so confirm in the dashboard.

- itch.io Creator FAQ / pricing / payments docs (via summaries): free hosting, open revenue sharing 0–100% (10% default), processor fees ~$0.30 + 2.9%, pricing modes (No payments / $0 or donate / Paid), HTML projects donations-only, cover 630×500.
  - https://hauntboard.com/guides/how-to-launch-a-game-on-itch-io
  - https://playtested.guide/make-games/guides/publish-on-itch-io/
  - https://www.mutop100.com/guides/how-to-publish-a-game-on-itch-io
- Godot 4 web export for itch.io (Compatibility renderer, thread support off avoids SharedArrayBuffer/COOP-COEP, index.html at ZIP root, embed viewport/fullscreen/mobile-friendly, butler channels):
  - https://atelier10e.github.io/agents-web/agent-a/guides/godot-4-web-export-itch-io/
  - https://mekaigames.com/devlog/godot-4-web-export-itch-io
  - https://vbgnt.com/blog/publish-your-game-on-itch-io/
