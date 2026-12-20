# Sniff on Steam — release guide

Sniff's chosen store route is **free on Steam** (Windows + Linux /
Steam Deck), instead of PlayStation for now. Full pack with store
copy, capsule sizes and checklists: `Sniff-Steam-Release-Pack.md`
(delivered alongside this project).

## Honest costs

- **Steam Direct fee: US$100 per app**, paid once, non-refundable,
  cannot be paid with Steam Wallet funds.
- The fee is only recouped after the game earns **US$1,000 in
  adjusted gross revenue** (store sales / in-app purchases).
  Sniff is fully free with nothing to buy, so **expect never to
  recoup it** — budget it as the cost of a Steam presence.
- Valve takes **no cut of a free download**. Paid DLC later would
  be subject to Valve's standard revenue share.
- **Godot is MIT-licensed: free, no royalty.** GodotSteam and the
  Steamworks SDK are also free.
- **itch.io is the free alternative/companion**: no fee, no review
  queue, live same day; less discoverability. Good for playtesting
  before paying Valve.

## Steamworks signup (even for a free game)

1. Create a Steamworks partner account (dedicated Steam account,
   Steam Guard on) and sign the Steam Distribution Agreement.
2. Complete **bank, tax and identity paperwork** — required even
   though the game is free. Bank account holder name must match the
   legal name exactly. Keep tax/bank details out of Git and chat.
3. Verification takes roughly **15–30 days** (sources vary; tax
   checks alone are quoted from days up to 30 days). Start early.
4. Pay the $100 Steam Direct fee from the account that will own the
   app credit, then create the app and record the **App ID** and
   **Depot IDs**.
5. During app creation select **"This is a free product"** — free
   games use a free licence and need no pricing entry.

## Timeline gates

- Waiting period between paying the fee and release: **21 days**
  documented (some pages say 30 for first titles — plan longer).
- Public **Coming Soon** page for **at least two weeks**.
- Store page review: usually **3–5 business days** (submit 7+ days
  ahead). Build review: usually **3–5 business days**, can run
  longer. Plan **4–6 weeks** signup → release.

## Export (presets included)

`export_presets.cfg` now contains:

- **Windows Desktop (Steam)** → `build/steam/windows/Sniff.exe`
- **Linux (Steam)** → `build/steam/linux/Sniff.x86_64`

x86_64, embedded PCK, desktop texture compression. Install matching
Godot export templates first (Editor → Manage Export Templates).
Export release builds (no debug), test outside the editor on
Windows, Linux and Steam Deck (1280×800, controller-first).
No VR headset required on Steam; Quest/WebXR/Cardboard stay
optional extras. Never ship `steam_appid.txt` in a depot.

Settings save to `user://sniff_settings.cfg`
(Windows: `%APPDATA%\Godot\app_userdata\Sniff\`;
Linux: `~/.local/share/godot/app_userdata/Sniff\`) — use these
paths for Steam Auto-Cloud.

## Optional: GodotSteam

Not required to ship. Overlay works automatically; Auto-Cloud
syncs saves with no code. Add GodotSteam (version matched to your
Godot + Steamworks SDK) only for achievements/stats/Cloud API.
Guard Steam calls so non-Steam builds still run. Recommendation:
v1.0 without it, achievements in an update.

## SteamPipe upload

1. Steamworks → Depots: default depot = **Sniff Windows** (Windows);
   add depot **Sniff Linux** (Linux + SteamOS, covers Steam Deck).
2. Launch options: `Sniff.exe` (Windows), `Sniff.x86_64`
   (Linux + SteamOS). Publish changes; add depots to the free
   package and Developer Comp package.
3. Create a minimal-permission build account for uploads.
4. Download the Steamworks SDK; put exports in
   `tools/ContentBuilder/content/windows` and `.../content/linux`;
   write `scripts/app_build_<AppID>.vdf` mapping each folder to its
   depot, excluding `*.pdb` and `steam_appid.txt`.
5. Upload with steamcmd:
   `steamcmd +login <build_account> +run_app_build ../scripts/app_build_<AppID>.vdf +quit`
   Upload the Linux depot from Linux so the executable bit survives.
6. Set the build live on a **beta branch**, install via Steam and
   test on Windows/Linux/Deck, then set live on **default**.
7. Updates: export → replace depot contents → upload → beta →
   test → default → patch notes.

## Store assets (confirm sizes in Steamworks at submission)

- Header capsule 920×430; small 462×174; main 1232×706;
  vertical 748×896.
- Library capsule 600×900; library header 920×430;
  library hero 3840×1240 PNG (no text, 860×380 centre safe area);
  library logo transparent PNG 1280 wide and/or 720 tall.
- At least 5 real gameplay screenshots, 1920×1080 or larger.
- Trailer recommended: gameplay in first 5 seconds.
- Capsules: artwork + title/logo only — no scores, badges or
  platform logos.
- Complete the content survey and AI disclosure honestly.

Full store copy draft, tags, system-requirements draft and release
checklist are in the Steam Release Pack.
