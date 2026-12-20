# Sniff — Steam Release Pack

**Game:** Sniff  
**Developer:** Warren Woodhouse & Cirrus  
**Chosen route:** Free on Steam (Windows + Linux), instead of PlayStation for now  
**Engine:** Godot 4  
**Prepared:** 20 December 2026

> The short, honest version: players can download Sniff for free on Steam, and Valve takes no cut of a free download. But putting it on Steam is **not** free for Warren. Steam Direct costs **US$100 per app**, and that fee is only paid back after the game earns **US$1,000 in adjusted gross revenue**. A fully free game with no in-app purchases or paid DLC will almost certainly never reach that threshold, so plan on the $100 being a real, sunk cost of being on Steam. If zero cost matters more than being on Steam, itch.io is the genuinely free alternative.

---

## 1. Honest costs

| Item | Cost | Notes |
| --- | ---: | --- |
| Steam Direct fee | **US$100 per app** (or local equivalent, plus any applicable VAT/GST) | Paid once per game, not per developer account. Cannot be paid with Steam Wallet funds. Non-refundable. |
| Fee recoupment | Only after **US$1,000 adjusted gross revenue** | From Steam Store sales and/or in-app purchases. Paid back in the payment after crossing the threshold, as a separate line in the monthly report. **A fully free game with nothing to buy earns $0, so expect never to recoup it.** |
| Valve revenue share | **US$0 on a free game** | There is no sale to take a percentage of. If paid DLC or in-app purchases are added later, Valve's standard share applies to those sales (publicly reported tiers start at 30%; confirm in the Steam Distribution Agreement). |
| Godot engine | **Free, no royalty** | Godot is MIT-licensed. No royalties, no per-sale fee, no revenue share to the Godot Foundation. Keep the licence notices Godot generates. |
| GodotSteam (optional) | Free | Community Steamworks integration. Only needed for achievements/stats/Cloud API etc. Not required to ship. |
| Steamworks SDK / SteamPipe | Free | Included once a Steamworks partner account exists. |
| Age rating | Usually free via Steam's content survey | Steam uses its own content survey for most regions; some regions may require separate ratings. Answer honestly and check region requirements in Steamworks. |
| Capsule art / trailer | £0 if made in-house | Optional cost only if commissioning art or editing help. |
| Code signing (Windows) | Optional | Unsigned Godot executables can trigger SmartScreen warnings. A certificate costs money and is optional for Steam distribution; Steam itself is the trusted delivery channel. Decide later. |
| Your time | The real cost | Store page, builds, testing on Windows/Linux/Steam Deck, reviews, support. |

### The free-game maths, plainly

- Players pay: **£0**
- Valve takes from each download: **£0**
- Warren pays Valve up front: **US$100**
- Warren gets that back: **only if Sniff later earns US$1,000+** through paid DLC/in-app purchases (or if a future paid edition is created under the same app, subject to Valve's rules)
- Therefore budget the $100 as the price of a Steam store page, Steam library presence, auto-updates, Steam Deck visibility and discoverability — not as a deposit you expect back.

### itch.io — the free alternative (or companion)

- Publishing on itch.io is free: free account, create project, upload builds, set price to free / pay-what-you-want with a $0 minimum.
- Open revenue sharing: you choose itch.io's cut (10% default, adjustable 0–100%) — irrelevant if the game is free, except for optional donations.
- No $100 fee, no Coming Soon waiting period, no build review queue. You can be live the same day.
- Trade-off: far less discoverability than Steam, no Steam library/Deck presence, players must find the page themselves.
- Sensible sequence: **itch.io first** to playtest publicly for free, then Steam when Sniff has more levels and the $100 feels worth it. Both can coexist; a free game on itch.io does not block a free Steam release.

---

## 2. Steamworks partner signup — step by step

You need these handy before starting:

- A Steam account (use a dedicated developer account, with Steam Guard enabled).
- Legal name exactly as on official ID — Warren Woodhouse, or a registered business/sole-trader name if publishing under one.
- Bank account in **exactly the same name** as the legal entity signing up. Valve checks that the account holder name matches.
- Tax information for the questionnaire (for a UK individual/sole trader, expect W-8BEN-style questions about tax residency and treaty status; have your tax ID / National Insurance details to hand — never share these in chat or commit them to Git).
- Government identity verification documents if requested.

Steps:

1. **Create the Steamworks partner account** at partner.steamgames.com and sign the digital paperwork, including the Steam Distribution Agreement. Read it — it is a real contract.
2. **Complete bank, tax and identity paperwork.** This applies **even though the game is free** — Valve still needs to know who it is doing business with, and it is how any future revenue (or fee recoupment) would be paid.
3. **Wait for verification.** Sources vary: Valve's onboarding pages say the paperwork process takes roughly **15–30 days**; tax-information verification alone is quoted anywhere from a few business days up to 30 days, and extra documents may be requested. Plan on **about a month** and do not leave signup until launch week. You cannot change tax information while verification is pending, so enter it carefully first time.
4. **Pay the Steam Direct fee (US$100)** for Sniff using a normal payment method (not Steam Wallet). Only the account that paid can activate the app credit, so pay from the right account.
5. **Create the app** in Steamworks. This generates Sniff's **App ID** and at least one **Depot ID** (usually App ID + 1). Record both in the project docs (they are not secrets, but do not publish internal notes unnecessarily).
6. **Select free pricing during app creation** (see section 3).
7. **Build the store page** (section 8), upload capsule art and screenshots, complete the content survey, and mark the page ready for review.
8. **Store page review:** usually **3–5 business days**; Valve advises submitting at least **7 business days** before you want the page live, to allow for requested changes.
9. **Publish the Coming Soon page** and keep it public for **at least two weeks** before release. Longer is better for wishlists, even for a free game — wishlists still drive launch visibility.
10. **Upload a build with SteamPipe** (section 6), configure depots and launch options, set the build live on a beta branch, and test through Steam itself.
11. **Build review:** Valve runs the game and checks configuration. Usually **3–5 business days** (Valve's pages variously say 1–5 days; queues can run longer). Submit a near-final build well ahead of the target date.
12. **Respect the waiting period:** Valve requires a waiting period between paying the app fee and releasing — currently documented as **21 days** on the onboarding page (some Valve pages and guides say 30 days for first titles; plan for the longer figure to be safe). The Coming Soon fortnight runs inside this window if you start promptly.
13. **Release manually** in Steamworks once: paperwork verified, waiting period over, Coming Soon page public ≥2 weeks, store review approved, build review approved, release build set live on the default branch.

### Realistic timeline

| Week | Milestone |
| --- | --- |
| Week 0 | Steamworks signup, sign agreements, submit bank/tax/identity paperwork, pay $100 fee, create app as free product |
| Weeks 0–4 | Verification runs in background (15–30 days). Meanwhile: finish levels, capsule art, screenshots, trailer, store copy |
| Week 1–2 | Store page submitted for review (3–5 business days; allow 7+) |
| Week 2 | Coming Soon page goes public — two-week minimum clock starts |
| Week 2–3 | SteamPipe upload, beta-branch testing on Windows/Linux/Deck, fix issues |
| Week 3–4 | Build submitted for review (3–5 business days, allow more) |
| Week 4–5 | Earliest sensible release: waiting period satisfied, Coming Soon ≥2 weeks, both reviews approved |
| Release day | Set build live on default branch, press release in Steamworks, post announcement, monitor discussions/crash reports |

**Plan on roughly 4–6 weeks from signup to release for a first title.** Anyone promising faster is ignoring Valve's own waiting periods.

---

## 3. Free-to-play pricing setup

1. During app creation in Steamworks, under Options select **“This is a free product.”**
2. Free-to-play games use a free licence — **you do not enter pricing** for the base game. The store page will show the game as free to download/play.
3. A special free package is created behind the scenes; it never becomes visible, but it is how Steam recognises the game as free. Do not delete it.
4. No discounts, no regional pricing, no sale participation for the base game — there is no price to discount. Free-to-play titles are generally not eligible for deal spotlights.
5. Optional future monetisation (only if Warren ever wants it):
   - **Paid DLC** (e.g. a supporter pack / extra level pack) sold through the Steam Store.
   - **In-app purchases** via Steam microtransactions (requires backend work — not recommended for Sniff).
   - Either route is the only way the $100 fee could ever be recouped, since recoupment needs $1,000 adjusted gross revenue.
6. If a game starts paid and later goes free, that is a separate Valve process — irrelevant here, since Sniff starts free. Choose free at creation and keep it simple.

---

## 4. Godot export — Windows + Linux (Steam-ready)

The Godot ZIP now includes two desktop export presets alongside Web and Meta Quest:

- **Windows Desktop (Steam)** → `build/steam/windows/Sniff.exe`
- **Linux (Steam)** → `build/steam/linux/Sniff.x86_64`

Both are x86_64, embedded PCK, S3TC/BPTC texture compression for desktop.

Before exporting:

1. Install Godot 4.3+ and matching export templates (Editor → Manage Export Templates → Download and Install). Template version must match the editor version.
2. Open the project, let it import, press F5 and confirm the main menu → Play → Options flow works.
3. Project → Export → select preset → Export Project. Export a **release** build for Steam (untick “Export With Debug”).
4. Keep each platform's output in its own clean folder. The folder contents are exactly what goes into that platform's Steam depot.
5. Test the exported build outside the editor:
   - Windows: run `Sniff.exe` on a clean-ish Windows machine/VM. Check SmartScreen behaviour, fullscreen/windowed, gamepad, audio, save/settings location.
   - Linux: `chmod +x Sniff.x86_64` then run it. Check executable bit survives copying — SteamPipe preserves it only if uploaded from Linux with the bit set (see section 6).
   - Steam Deck: the Linux build is the Deck build. Test at 1280×800, controller-first navigation, readable text size, suspend/resume.
6. Version discipline: bump the version in project settings / export preset for each public build and keep a changelog. Steam build descriptions should carry the version number.

Notes:

- **No VR required on Steam either.** Desktop play is the default; Quest/WebXR/Cardboard remain separate optional routes in the same project.
- Do not ship `steam_appid.txt` in the depot. It is for local Steamworks testing only (see section 5).
- Do not ship debug symbols, `.pdb` files, editor files, or source assets that are not needed at runtime.
- Settings currently save to `user://sniff_settings.cfg`. On Windows that resolves under `%APPDATA%\Godot\app_userdata\Sniff\`; on Linux under `~/.local/share/godot/app_userdata/Sniff\`. Remember these paths for Steam Cloud Auto-Cloud (section 5).

---

## 5. Optional Steamworks features via GodotSteam

Godot has no built-in Steamworks integration. **You do not need it to release on Steam** — the overlay hooks into games launched from Steam, and Steam Auto-Cloud can sync save folders with no code at all.

Add **GodotSteam** (GDExtension build matching your Godot version) only if/when you want:

- **Achievements** — e.g. *First Sniff* (discover any scent), *Good Dog* (find all five scents in Sunny Park), *Golden Nose* (find the golden bone), per-level completion achievements as levels are added. Define each achievement in Steamworks (API name, display name, description, locked/unlocked icons), publish the configuration, then unlock from GDScript and store stats.
- **Stats** — scents discovered, levels completed, time sniffing.
- **Steam Cloud API** — or simpler, **Auto-Cloud**: configure roots in Steamworks pointing at the Godot `user://` folders above, sync `sniff_settings.cfg` (and future save files), set a small quota (e.g. 1 MB / 10 files), publish, and test with Steam's cloud path testing. Consider whether settings should sync between desktop and Deck — resolution/input settings often should not.
- **Rich presence / overlay invites** — unnecessary for a single-player dog game; skip.

GodotSteam practicalities:

- Match GodotSteam release ↔ Godot version ↔ Steamworks SDK version. Mismatches fail quietly.
- Initialise with Sniff's real App ID; use Valve's test App ID 480 (Spacewar) only for early experiments before the fee is paid.
- `steam_appid.txt` beside the executable is for running outside Steam during development — **never ship it in the public depot**.
- The depot then also contains the Steam API library (`steam_api64.dll` on Windows, `libsteam_api.so` on Linux) beside the executable.
- Run Steam callbacks regularly (or use embedded callbacks if your GodotSteam version supports them reliably), or achievements will silently never unlock.
- Guard all Steam calls so the game still runs perfectly without Steam (itch.io build, direct download, editor).

Recommendation for Sniff v1.0 on Steam: **ship without GodotSteam**, enable Auto-Cloud for settings/saves, and add achievements in a later update once levels multiply. Fewer moving parts, fewer review surprises.

---

## 6. SteamPipe upload, depots and launch options

### One-time Steamworks configuration

1. **Depots** (Steamworks → App Admin → Installation → Depots):
   - Default depot (App ID + 1): rename **Sniff Windows**, operating system **Windows**.
   - Add new depot: **Sniff Linux**, operating system **Linux + SteamOS** (this is also the Steam Deck depot).
   - Leave language as All unless localised depots are ever needed.
2. **Launch options** (Installation → General Installation):
   - Windows: executable `Sniff.exe`, OS Windows.
   - Linux: executable `Sniff.x86_64`, OS Linux + SteamOS.
   - No arguments needed. Paths are relative to the install folder, no leading slash or dot.
3. **Publish** these changes from the Publish page.
4. **Associated Packages & DLC:** ensure both depots are in the free package (and the Developer Comp package) — otherwise even Warren cannot install the game through Steam to test it.
5. **Build account:** create a separate Steam account for uploads with only *Edit App Metadata* and *Publish App Changes To Steam* permissions. Enable Steam Guard. Never use the main account password in scripts.

### Upload with SteamPipe

1. Download the Steamworks SDK from Steamworks (Downloads) and extract it. You need `tools/ContentBuilder/`.
2. Lay out the content:

   ```text
   ContentBuilder/
     builder/            steamcmd.exe (Windows)
     builder_linux/      steamcmd.sh (Linux)
     content/
       windows/          Sniff.exe + runtime files
       linux/            Sniff.x86_64 + runtime files
     scripts/
       app_build_<AppID>.vdf
     output/             SteamPipe logs/cache
   ```

3. Write the app build script (replace IDs with Sniff's real ones):

   ```text
   "AppBuild"
   {
       "AppID" "1234560"
       "Desc" "Sniff 1.0.0 - Windows + Linux"
       "ContentRoot" "..\content\"
       "BuildOutput" "..\output\"
       "Depots"
       {
           "1234561"
           {
               "FileMapping"
               {
                   "LocalPath" "windows\*"
                   "DepotPath" "."
                   "recursive" "1"
               }
               "FileExclusion" "*.pdb"
               "FileExclusion" "steam_appid.txt"
           }
           "1234562"
           {
               "FileMapping"
               {
                   "LocalPath" "linux\*"
                   "DepotPath" "."
                   "recursive" "1"
               }
               "FileExclusion" "steam_appid.txt"
           }
       }
   }
   ```

4. Upload (Windows example; use `builder_linux/steamcmd.sh` on Linux):

   ```bat
   tools\ContentBuilder\builder\steamcmd.exe +login <build_account> +run_app_build ..\scripts\app_build_1234560.vdf +quit
   ```

   Steam Guard will prompt on first login. SteamPipe chunks files (~1 MB) and uploads only changed chunks, so updates are fast.
5. **Upload the Linux depot from Linux** (or ensure executable bits are set) so `Sniff.x86_64` keeps its executable permission in the depot. A Linux build that will not launch on Deck is very often just a lost `+x` bit.
6. In Steamworks → SteamPipe → Builds, the upload appears with a BuildID and your description.
7. **Set live on a beta branch first** (create e.g. `beta`, optionally password-protected), install through Steam on Windows, Linux and Deck, and playtest the exact depot players will get.
8. When satisfied, set the same build live on the **default** branch (Preview Change → Set Build Live). Default-branch changes are set by hand in Steamworks, not from the script.
9. The Windows SDK also includes a SteamPipe GUI that generates scripts for you — fine to use, but learning the VDF takes ten minutes and is more repeatable.

### Update routine (every patch)

Export → replace depot folder contents → bump version + build Desc → SteamPipe upload → beta branch → test → set default live → post patch notes in Steam News.

---

## 7. Capsule art and store asset checklist

Current Steam sizes (Valve raised most dimensions in August 2024; older templates will be rejected — always confirm against Steamworks graphical asset docs at submission time):

### Store capsules (required)

- [ ] Header capsule — **920 × 430**
- [ ] Small capsule — **462 × 174** (Steam derives 184 × 69 and 120 × 45; logo must stay legible tiny)
- [ ] Main capsule — **1232 × 706**
- [ ] Vertical capsule — **748 × 896**

### Library assets (required)

- [ ] Library capsule — **600 × 900** (key art + logo)
- [ ] Library header — **920 × 430** (falls back to header capsule if omitted)
- [ ] Library hero — **3840 × 1240 PNG**, **no text at all**, keep Biscuit/key art inside the centred **860 × 380** safe area
- [ ] Library logo — transparent PNG, **1280 wide and/or 720 tall**, logotype only (the existing transparent Sniff logo is the starting point)

### Screenshots and trailer

- [ ] At least **5 screenshots, 1920 × 1080 or larger**, real gameplay, no mock-ups, no UI that is not in the game
- [ ] Suggested shots: main menu with logo; Biscuit nose-down in SNIFF mode with scent trail visible; bakery discovery moment; pond/campfire/lavender variety; wide park shot showing scale
- [ ] Trailer (strongly recommended): 30–60 seconds, gameplay in the first 5 seconds, sniffing audio up front, end card with logo + “Free on Steam”
- [ ] Capsule rules: artwork + game name/logo (+ official subtitle) only. No review scores, no “free!” badges, no discount text, no platform logos on base capsules

Art direction for Sniff: Biscuit mid-sniff, golden scent ribbons curling toward a hidden discovery, teal/orange palette matching the logo, logo large and readable at 120 × 45.

---

## 8. Store page copy draft

### Short description (≤300 characters)

> You are Biscuit, a very good dog with a very good nose. Follow drifting scent trails through Sunny Park, sniff out hidden places and lost treasures, and discover everything the wind carries to you. A cosy 3D sniffing adventure — free to play, no VR headset required.

### About this game

> **Nose down. Tail up. Follow the scent.**
>
> In **Sniff**, you are Biscuit the dog, and the world is a library of smells waiting to be read. Golden scent trails drift on the wind — follow them, hold SNIFF to read the air like a real dog, and watch your scent meter climb as you close in.
>
> Hidden around Sunny Park are five discoveries: a bakery still warm from the oven, a quiet pond, a crackling campfire, a lavender garden, and one very lost tennis ball. Find them all. Good dog.
>
> **Features**
>
> - 🐕 Play as Biscuit in a cosy 3D park built for wandering
> - 👃 A real sniffing mechanic — scent strength follows distance and wind, with dog-true sniffing audio that quickens as the trail gets hot
> - ✨ Five hidden scent discoveries to track down (more levels on the way)
> - 🎮 Keyboard & mouse, gamepad and touch-friendly controls; Steam Deck friendly
> - 🥽 No VR headset required — optional VR extras live in the web/Quest versions
> - 💚 Completely free. No ads, no microtransactions, no nonsense. Just a dog and his nose.

> Adjust feature claims to match the shipped build exactly before submitting for review — Valve checks that the page matches the game. Only list levels/features that are actually in the release build.

### Tags (apply the most relevant; order matters)

Casual, Exploration, Relaxing, Cute, Dog, Animals, 3D, Third Person, Family Friendly, Indie, Singleplayer, Free to Play, Wholesome, Nature, Adventure

### Categories / features to declare (only if true in build)

Single-player; Steam Cloud (if Auto-Cloud configured); Full controller support (verify gamepad menus end-to-end first); Steam Achievements (only after GodotSteam integration ships).

### System requirements draft

**Windows — Minimum**

- OS: Windows 10 64-bit
- Processor: Dual-core 2.0 GHz or equivalent
- Memory: 4 GB RAM
- Graphics: Integrated graphics with Vulkan/OpenGL 3.3 support (Intel UHD 620 or better)
- Storage: 500 MB available space
- Additional notes: Gamepad optional. No VR headset required.

**Windows — Recommended**

- OS: Windows 11 64-bit
- Processor: Quad-core 3.0 GHz
- Memory: 8 GB RAM
- Graphics: GTX 1050 / RX 560 or better
- Storage: 500 MB available space

**Linux / Steam Deck — Minimum**

- OS: Ubuntu 22.04 LTS 64-bit or SteamOS 3.x
- Processor: Dual-core 2.0 GHz or equivalent
- Memory: 4 GB RAM
- Graphics: Vulkan-capable integrated graphics
- Storage: 500 MB available space

> These are drafts based on a lightweight Godot Compatibility-renderer game. Replace with measured figures after testing on real hardware — do not publish requirements you have not verified. Confirm actual install size from the export and round up.

### Age / content survey

Complete Steam's content survey honestly in Steamworks. For Sniff as designed, expect to declare:

- No violence, no blood, no sexual content, no nudity
- No gambling, no loot boxes, no in-game purchases (base game)
- No user-generated content, no online interaction (single-player)
- No mature themes; family-friendly throughout
- AI disclosure: answer Valve's generative-AI questions truthfully for any AI-generated art/audio/code assistance used, per current Steamworks policy

The survey result drives age ratings in most regions. If any answer changes as levels are added, update the survey before release.

---

## 9. Release checklist

### Account and paperwork

- [ ] Dedicated Steam developer account, Steam Guard on
- [ ] Steamworks partner signup complete; Distribution Agreement signed
- [ ] Bank details entered, account holder name matches legal ID exactly
- [ ] Tax questionnaire submitted; verification complete (allow 15–30 days)
- [ ] Identity verification complete
- [ ] Steam Direct $100 paid from the correct account; app credit activated
- [ ] App created with **“This is a free product”**; App ID + Depot IDs recorded

### Game build

- [ ] Levels/content frozen for v1.0; feature claims match store copy
- [ ] Windows export tested outside editor; Linux export tested with executable bit; Steam Deck tested at 1280×800 with controller
- [ ] Main menu → Play → Options → Back flow verified with keyboard, mouse and gamepad
- [ ] Settings save/load verified; Auto-Cloud paths configured and tested (if enabled)
- [ ] No `steam_appid.txt`, debug files or editor leftovers in depot folders
- [ ] Version number bumped; changelog written

### Store page

- [ ] Short + long description final and accurate
- [ ] All capsule/library art at current sizes; logo legible at smallest size
- [ ] ≥5 real gameplay screenshots at 1920×1080+
- [ ] Trailer uploaded (gameplay first 5 seconds)
- [ ] Tags applied; categories/features declared truthfully
- [ ] System requirements measured, not guessed
- [ ] Content survey + AI disclosure completed honestly
- [ ] Store page review submitted ≥7 business days before target Coming Soon date; approved

### SteamPipe and review

- [ ] Depots created (Windows; Linux + SteamOS), launch options set, changes published
- [ ] Depots added to free package + Developer Comp package
- [ ] Build account created with minimal permissions
- [ ] Build uploaded via SteamPipe; set live on beta branch; installed and playtested via Steam on all platforms
- [ ] Build review submitted with buffer (3–5 business days, allow more); approved
- [ ] Coming Soon page public ≥2 weeks
- [ ] Waiting period since fee payment satisfied (plan 21–30 days)

### Release day and after

- [ ] Release build set live on default branch
- [ ] Release pressed in Steamworks at a sensible hour (weekday, not Friday night)
- [ ] Announcement post + socials; itch.io page updated with Steam link
- [ ] Monitor Steam discussions, reviews and crash reports for the first 72 hours
- [ ] Patch routine ready: export → SteamPipe → beta → default → patch notes

---

## 10. Decisions for Warren

1. **Pay the $100 now, or itch.io first?** Recommendation: itch.io free today for playtesting; Steam when more levels land and the store page will convert wishlists. The $100 is unlikely ever to come back on a fully free game.
2. **Achievements at launch?** Recommendation: no — Auto-Cloud only for v1.0, GodotSteam achievements in an update.
3. **Linux/Deck at launch?** The preset is ready; shipping Linux from day one is cheap and Deck players love cosy free games. Recommendation: yes, if Deck testing passes.
4. **Future paid DLC?** Only route to recouping the fee. A supporter pack keeps the base game free and honest. Decide later; do not promise it on the store page.

---

## Sources

- Steamworks Documentation — Onboarding: https://partner.steamgames.com/doc/gettingstarted/onboarding
- Steamworks — Steam Direct: https://partner.steamgames.com/steamdirect
- Steamworks Documentation — Free To Play Games: https://partner.steamgames.com/doc/store/freetoplay
- Steam Direct fee summaries checked Dec 2026: https://steamstats.io/glossary/steam-direct-fee ; https://playtested.guide/make-games/guides/publish-on-steam/
- SteamPipe upload guides checked Dec 2026: https://flockbay.com/blog/steampipe-upload-build/ ; https://manalens.dev/blog/steampipe-upload-build
- Capsule sizes checked Dec 2026: https://manalens.dev/tools/steam-capsule-sizes ; https://playtested.guide/make-games/guides/steam-store-page-and-capsules/
- GodotSteam notes checked Dec 2026: https://flockbay.com/blog/godotsteam/ ; https://jumbojelly.com/godot-4-game-steam-release-checklist/
- itch.io free publishing / open revenue sharing checked Dec 2026: https://playtested.guide/make-games/guides/publish-on-itch-io/

Valve's Steamworks documentation always wins over this pack if figures or rules have changed. Re-check fee, waiting periods, review times and asset sizes at signup.
