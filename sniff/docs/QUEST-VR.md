# Sniff on Meta Quest (optional VR)

**No headset is required to play Sniff.** Flat-screen play
(keyboard/mouse, gamepad, touch) is the default everywhere. Quest VR
is an optional extra, alongside WebXR / Google Cardboard in the browser.

There are two ways onto a Quest:

| Route | How | Best for |
|---|---|---|
| **Quest Browser (WebXR)** | Open the hosted web build in the Quest browser, tap **Enter VR** | Zero install, instant testing, sharing a link |
| **Native app (OpenXR)** | Android APK built from Godot, sideloaded or from the Horizon Store | Best performance, controllers, store release |

## Route A: Quest Browser via WebXR (works today, no install)

1. Export the **Web** preset and host it over HTTPS (GitHub Pages,
   itch.io - see GITHUB-SETUP.md).
2. On the Quest, open that URL in **Meta Quest Browser**.
3. Press Play, then tap **Enter VR (optional)** - it appears only when
   the browser reports `immersive-vr` support
   (`scripts/webxr_entry.gd`).
4. Movement is the same dog controller; look around with your head.
   Note: browser WebXR controller support depends on the browser -
   if thumbsticks do not respond, use Route B for full controllers.

The same WebXR route is what Google Cardboard uses on a phone.

## Route B: Native Quest app via OpenXR

### 1. Install the plugins in Godot

- **Godot OpenXR Vendors plugin** (required for Quest): AssetLib in
  the editor, search "Godot OpenXR Vendors", install, then enable it
  in Project Settings > Plugins. In Project Settings > XR > OpenXR,
  enable the **Meta Quest** extension. This adds the Quest Android
  export options (the `xr_features/*` keys in export_presets.cfg).
- **Godot XR Tools** (optional, recommended later): AssetLib,
  "Godot XR Tools" - ready-made movement, pointer/laser menus,
  grab/poke interactions and controller models. Sniff does not depend
  on it yet; the built-in rig (`XROrigin3D` + `XRCamera3D` +
  `XRController3D` left/right under DogPlayer in scenes/main.tscn)
  plus `scripts/openxr_entry.gd` cover movement/sniff/sprint/snap-turn.
  Add XR Tools when you want laser-pointer menus in VR (the flat 2D
  HUD/menu does not render as a VR panel yet - see Caveats).
- First OpenXR setup makes the editor generate
  `openxr_action_map.tres`. Keep the default action names
  **`primary`** (thumbstick), **`trigger`**, **`grip`** -
  `openxr_entry.gd` reads exactly those. Mirror InputMap actions
  (`xr_sniff`, `xr_sprint`, `xr_snap_turn_left/right`) exist in
  project.godot for gamepad fallback/visibility; real XR controllers
  are read via the action map, not InputMap.

### 2. Android export setup (one-time)

1. Install Android Studio / SDK + JDK 17, and Godot export templates
   (Editor > Manage Export Templates).
2. Editor Settings > Export > Android: set SDK/JDK paths; create a
   debug keystore (Godot can generate one) for sideloading, and a
   release keystore you keep safe for store builds.
3. Use the included **"Meta Quest (Android OpenXR)"** preset in
   export_presets.cfg: **arm64-v8a only**, gradle build, package name
   placeholder `com.warrenwoodhouse.sniff` - **change it to your own
   reverse-domain ID before publishing; it can never change afterwards
   on the Horizon Store.**
4. Verify the preset's XR options in the editor for your Godot/plugin
   version (XR mode = OpenXR, Meta plugin enabled). Plugin versions
   rename options occasionally; the editor UI is the source of truth.
5. Export `build/quest/sniff-quest.apk`.

`openxr_entry.gd` auto-starts OpenXR only on Android/Quest builds
(or desktop with a `--xr` launch flag for testing). Everywhere else
it does nothing and flat play runs. If OpenXR is missing/fails, it
logs a warning and the game continues flat - no crash, no headset
required. Controls in VR: **left thumbstick move, either trigger
sniff, left grip sprint, right thumbstick snap-turn 30 degrees**,
head look. Controller paw spheres mark your hands until real
controller models are added (XR Tools).

### 3. Developer mode + sideloading (test on your own Quest)

1. Create a Meta developer account/organisation at
   developers.meta.com, verify it (may ask for ID/payment method).
2. Meta Horizon phone app > your headset > Settings > **Developer
   Mode: on**. Restart the headset.
3. Connect Quest to PC by USB, accept "Allow USB debugging" in-headset.
4. Install the APK either way:
   - **SideQuest** (sidequestvr.com, free desktop app): drag the APK
     onto it, or
   - **ADB**: `adb install -r build/quest/sniff-quest.apk`
     (`adb devices` should list the headset first).
5. In-headset: Library > filter **Unknown Sources** > Sniff.

Sideloading is for your own testing. It is not how players get the
game from the store.

### 4. Performance guidance (Quest 2/3/3S)

- **Refresh rate:** target a locked **72 Hz** first (90 Hz on
  Quest 3 if headroom allows; 120 Hz is experimental on Quest 3).
  `openxr_entry.gd` sets physics ticks to the reported display rate.
  Dropped frames in VR feel awful - a stable 72 beats a wobbly 90.
- **Renderer:** this project uses the **Compatibility
  (OpenGL ES) renderer**, which Godot recommends for Quest-class
  mobile GPUs and which the web/Cardboard build needs. Limits: no
  SDFGI/volumetric fog/screen-space reflections, simpler lighting -
  Sniff's stylised primitives suit it. Do not switch to Forward+
  for Quest without testing; it is much heavier on mobile.
- **Foveation:** enable fixed foveated rendering in the OpenXR
  Vendors/Meta settings (medium is a good start) - renders edges at
  lower resolution where you cannot see detail. Eye-tracked
  foveation needs Quest Pro hardware; fixed works everywhere.
- Keep draw calls low (merge/reuse meshes), textures modest
  (ETC2/ASTC import is already on), particles cheap, one directional
  light with shadows only if frame time allows, and test on the
  weakest headset you support (Quest 2) early.
- Comfort: snap turn is implemented; avoid forced camera motion,
  keep the dog's speed gentle, and never move the camera for the
  player.

### 5. Meta Horizon Store route (summary)

1. Developer account + organisation (above), accept the developer
   agreement, set up payout/tax if charging money.
2. Create the app in the Meta Horizon developer dashboard; reserve
   the package name (must match the APK).
3. Upload builds to a release channel (Alpha/Beta first - invite
   testers by email/Oculus username), complete store listing,
   age rating questionnaire, privacy policy URL, and data-use
   declarations.
4. Submit for **review**: Meta checks technical requirements
   (performance, comfort, controllers, guardian handling), content
   policy and store assets. Expect feedback rounds; fix and resubmit.
5. Release to production, or use **App Lab**-style unlisted
   distribution if you want a shareable link without full store
   featuring (availability/naming of this route changes - check the
   dashboard).
6. Fees/revenue share and review criteria change over time - confirm
   current terms in the dashboard before committing. Nothing here is
   a guarantee of acceptance.

## Caveats (honest status)

- This scaffold was assembled **without a Godot editor or a Quest
  headset available to test on**. Scene references and scripts were
  checked by inspection only. First editor open will generate the
  OpenXR action map and may surface small import/UID/preset fixes;
  first headset run may need controller-model, menu-panel and
  guardian tweaks.
- The 2D main menu/HUD are flat-screen UI. In native VR you start in
  the game scene; a VR menu panel (XR Tools viewport-in-3D) is the
  next step if you want Play/Options inside the headset. Flat menu
  still works before/without VR.
- Preset `xr_features/*` keys follow the OpenXR Vendors plugin's
  documented shape at time of writing; verify in your editor version.
