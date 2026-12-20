# Sniff — ID@Xbox Release Pack

**Game:** Sniff — you are Biscuit the dog, following scent trails to hidden discoveries
**Developer:** Warren Woodhouse (with Cirrus)
**Engine:** Godot 4 · **Price plan:** Free · **VR:** Optional, never required
**Pack prepared:** 20 December 2026 · Research checked December 2026

> **The short version:** ID@Xbox is free to register for and free to apply to.
> Since **2 December 2026** there is **no up-front concept approval step**, and
> ID@Xbox partners can turn a **shop-bought retail Xbox into a devkit (XRAD)**.
> The catch for Sniff is not fees — it's the engine: **Godot has no official
> public Xbox export**, so the console build needs either a third-party port or
> the Godot Foundation's donated console tools, planned to roll out **free to
> licensed developers sometime in 2027**. Sensible plan: register now, ship
> free on PC (Microsoft Store self-service + itch.io) as a stepping stone,
> and be licensed and ready when the Godot Xbox tools land.

---

## 1. What ID@Xbox is, and what changed on 2 December 2026

ID@Xbox is Microsoft's programme for independent developers to publish on
Xbox consoles (Xbox Series X|S, Xbox One) and Xbox on PC. It is the gateway
to the confidential console Game Development Kit (GDKX), console
certification, and the Xbox store.

December 2026 changes (announced 2 December 2026, widely reported):

- **Concept approval removed.** You no longer pitch the game and wait for
  up-front approval before submitting. Microsoft says this saves up to
  **14 business days** and submission forms are much shorter. Identity,
  legal, safety/policy and final **release certification** checks all remain;
  flagged applications can reportedly still face manual policy review.
- **XRAD — retail Xbox as devkit.** ID@Xbox partners can activate an ordinary
  shop-bought Xbox as a development kit instead of requesting dedicated
  hardware. Requirements: ID@Xbox membership, a fully registered Partner
  Center account, a retail console, and builds made with **GDKX** (the
  console-extended GDK — the public GDK is PC-only and cannot deploy to a
  console). An XRAD console has **fewer capabilities than a dedicated
  devkit**; Microsoft has not publicly listed exactly which.
- **Playtest.** Private builds can be shared with **up to 10,000 players** on
  PC and Xbox with no certification and no full Store page needed;
  single-use review codes for press/creators started 4 December 2026.
  Playtest is private and revocable, is **not** a commercial release, and
  you still need IARC age ratings.
- **PlayFab Foundation Mode** — core PlayFab services at no extra cost for
  games shipping on Xbox (probably more than Sniff needs; noted for
  completeness).

## 2. Eligibility and the honest costs

### Who can join

- **18 or over** (or a parent/guardian signs up), living in a country
  Microsoft can trade with — the UK qualifies.
- Solo developers are explicitly welcome; no studio size requirement.
- You must sign a **mutual NDA** and provide **business details**. Reports
  note the forms ask for a legal business name (with a suffix such as LLC)
  and a registered business number — as a UK sole trader, use your legal
  trading name and be ready to explain your status; confirm exactly what
  Partner Center accepts for UK sole traders during signup, because this
  is the step most likely to need a support ticket.
- A **dedicated personal Microsoft account** just for Xbox development —
  Microsoft says not to use a company Microsoft account, and warns changing
  the primary account later is very hard. Create a fresh one and keep it.

### Costs — no fees, but not zero spend

| Item | Cost |
|---|---|
| Register as Xbox partner / apply to ID@Xbox | **Free** — Microsoft: "There are no fees to register as an XBOX partner or to apply to ID@XBOX" |
| Microsoft Store developer registration (PC) | **Free** for individuals via storedeveloper.microsoft.com (the old $19 fee is waived in the new flow) |
| Certification submission | No fee reported |
| Retail Xbox Series S/X for XRAD testing | **Your purchase** if you don't already own one — this is the main hardware cost |
| Dedicated devkit | Not needed thanks to XRAD; historically loaned/allocated to qualifying partners |
| Godot console middleware | **Free from 2027** for licensed devs (donated W4 tech, see §5); before that, paid professional-services access via W4 Games, or a porting studio |
| Third-party port (alternative) | Market rates — small ports commonly quoted in the thousands of USD per platform, or revenue-share deals with porting publishers |
| IARC age rating | Free for digital storefronts |
| Microsoft's share | Sniff is free, so no sales cut applies; if it ever charges, Xbox console games are understood to be on a 70/30 split — confirm in your agreements |

**Bottom line:** you can be a registered, licensed ID@Xbox developer for
£0. Money only appears if you buy a retail Xbox to test on, or pay someone
to port before the free Godot tools arrive.

## 3. The route, step by step

### Phase A — Register (Warren does this himself; ~1 sitting + waiting)

1. Create a **fresh personal Microsoft account** dedicated to Xbox
   development. Do not reuse a gaming/company account.
2. Go to the Xbox developer sign-up (developer.microsoft.com/games),
   choose **ID@Xbox → Apply Now**.
3. Fill in contact details and studio/business information; submit the
   introduction.
4. Sign the **mutual NDA** sent by e-signature (reported to arrive within
   ~20 minutes, up to 3 business days).
5. Accept the App Developer Agreement, enrol in **Partner Center**, and
   complete account verification (identity; tax/banking profiles if/when
   you set up paid or free-with-purchases products — needed for payout
   even if the base game is free and you later add anything paid).
6. Select **Apply to ID@XBOX** and submit business details plus the game
   information form (draft answers in §7). No concept pitch gate since
   2 Dec 2026.
7. Sign the **Title Licensing Agreement** and **GDK License Agreement**
   when presented. This is what makes you a *licensed* developer — the
   status the Godot Foundation tools will require.
8. Download GDKX from Xbox Secure Downloads once access is granted.

> ⚠️ **NDA discipline:** GDKX headers, docs and console material are
> confidential. Do not paste them into chats, public repos, or AI tools —
> including Cirrus — unless your agreement clearly allows it. Cirrus can
> help with everything *around* the confidential material (game code,
> store copy, checklists) without ever seeing it.

### Phase B — Stepping stone: Microsoft Store PC (free, self-service, now)

While the Godot Xbox export matures, ship Sniff free on Windows:

- Microsoft Store developer registration is **free for individuals**
  (identity check with government ID + selfie; start at
  storedeveloper.microsoft.com — other entry points show the legacy flow).
- **Win32 PC games can self-publish** to the Microsoft Store using the
  public GDK, **without ID@Xbox and without concept approval**.
- Package as MSIXVC, configure in Partner Center (properties, age rating,
  store listing, pricing = Free), pass Store certification, publish.
- This gives Sniff a real store page, real players, controller-first
  polish, and a Partner Center track record before the console submission.
- Pair it with the itch.io release (see the itch.io pack) for feedback.

### Phase C — Console build (2027 tools, or paid port sooner)

1. Get the Godot Foundation console export templates for Xbox Series X|S
   when the 2027 rollout opens (licensed devs only), **or** commission a
   porting studio / W4 professional-services engagement if you want it
   sooner (see §5).
2. Add the Xbox export preset, wire platform services (achievements,
   cloud saves, user sign-in handling) per GDKX requirements.
3. Activate your retail Xbox via **XRAD** (Xbox Dev Mode app is the
   starting point; the step-by-step guide sits behind ID@Xbox sign-in on
   Microsoft Learn).
4. Deploy, test on real hardware: performance on Series S is the bar to
   clear — Sniff's stylised low-poly world should be comfortable, but it
   must be *measured*, not assumed.

### Phase D — Playtest

- Share private builds with up to **10,000 players** on PC and Xbox, no
  certification or public Store page required; single-use codes for
  press/creators.
- Get IARC age rating done before Playtest.
- Use it for: controller feel, scent-trail readability from sofa distance,
  difficulty of each level, accessibility checks with real players.

### Phase E — Certification and release

- Submit the final build for **release certification** against the Xbox
  Requirements (XRs) — see §6.
- Store listing: copy in §8, key art, screenshots, trailer.
- Set price **Free**, choose markets, pick a release date, publish.
- Post-launch: patches go through certification too; plan updates in
  batches rather than daily.

## 4. Timeline (realistic)

| When | Milestone |
|---|---|
| Week 1 | Dedicated Microsoft account; ID@Xbox registration; NDA signed; Partner Center enrolment + verification |
| Weeks 2–4 | Microsoft Store PC submission (self-service) + itch.io launch; gather feedback |
| Ongoing 2027 | Watch for Godot Foundation console-tools rollout; register interest early (Foundation invited studios to make contact) |
| Tools available + 2–6 weeks | Xbox export integrated; XRAD testing on retail console; achievements/cloud saves wired |
| + 2–4 weeks | Playtest with community; fix sofa-distance readability, controller, performance |
| + 2–4 weeks | Certification submission, fixes for any XR failures, store listing finalised |
| Release | Free on Xbox Series X\|S (and Xbox One only if performance testing supports it) |

No concept-approval wait anymore — the long pole is purely the Godot
Xbox toolchain availability, which is outside both our control. That is
exactly why registering **now** is smart: approval/licensing is the slow
part, and it can be done while waiting.

## 5. The Godot-on-Xbox problem, honestly

- **Godot has no official public Xbox export.** Console SDKs are
  NDA-gated for every engine; Godot's MIT licence cannot include them.
- **4 December 2026:** W4 Games **donated its entire commercial console
  porting technology** (source, tooling, infrastructure — five years /
  millions of dollars of work) to the **Godot Foundation**.
- The Foundation will make the tools **free of charge to authorized
  (licensed) developers**, export-template source under MIT (except
  third-party-licensed parts), access restricted to developers licensed
  by the console manufacturer.
- **Platform order:** PlayStation 5 and **Xbox Series X|S first** ("near
  future"), Nintendo Switch in progress. **Rollout sometime in 2027**,
  subject to platform approvals. No exact date, no published Godot-version
  list yet — **confirm eligibility, dates and version support when the
  rollout opens**; do not plan a launch date around it.
- W4 no longer sells standalone W4 Consoles licences; earlier access is
  via a **paid professional-services agreement** with W4 (still needs
  platform authorisation), and W4 remains the Foundation's recommended
  enterprise partner for support/consulting.
- Alternatives: established Godot porting houses (e.g. Pineapple Works
  lists Xbox One/Series X|S; mazette! games lists Xbox One/Series X|S) —
  paid, or sometimes revenue-share publishing deals.
- The middleware gets Godot *running* on Xbox; adapting Sniff (controls,
  performance, platform rules, certification) is still development work —
  Cirrus can do most of that with Warren, minus anything NDA-confidential.

## 6. Certification (XRs) — what will actually be tested

Xbox Requirements (XRs) are the policies/technical requirements every
Xbox game must meet, across console, PC and cloud. Certification testing
now runs on **retail hardware** in the CERT sandbox. The ones most likely
to bite a small free game:

- **XR-001 Title Stability** — starts promptly, stays responsive, no
  crashes/hangs.
- **XR-003 Title Quality** — fully functional and testable; clean package
  via Submission Validator, logs included.
- **Controller-only navigation** — on console, *every* menu must be fully
  navigable with a controller; no dead ends. (Sniff's menu already grabs
  focus for Play/Options — keep that discipline everywhere.)
- **Suspend/resume** — game must survive console suspend, sleep and
  quick-resume without corrupting state or saves.
- **User handling** — correct behaviour on sign-out, user switch,
  guest profiles; saves tied to the right user.
- **Save/cloud behaviour** — no data loss; handle storage-full and
  offline cases gracefully.
- **Text legibility / safe areas** — readable from TV distance, nothing
  critical in overscan margins.
- **Age rating (IARC)** and content descriptors accurate; store metadata
  must match the actual game (no promising levels/features that aren't
  in the build).
- **Achievements** must unlock correctly and only when earned; note Xbox
  is ending duplicate achievement lists for the same game across
  platforms.
- **Performance** — stable frame rate on Series S; no long unresponsive
  loads.

Free games are **not** exempt from certification. Budget time for at
least one fix-and-resubmit cycle.

## 7. Application / game information form — draft answers for Sniff

*(Concept approval is gone, but business/game information forms remain.
Drafts below — Warren should adjust anything that isn't accurate before
submitting. Never overstate: metadata must match the shipped game.)*

- **Game title:** Sniff
- **Developer:** Warren Woodhouse (sole developer, UK)
- **Genre:** Family-friendly 3D exploration / collectathon
- **Platforms targeted:** Xbox Series X|S (Xbox One subject to testing),
  Windows PC via Microsoft Store
- **Price:** Free
- **Engine:** Godot 4 (console export via Godot Foundation tools when
  available to licensed developers)
- **Short description:** "You are Biscuit the dog. Follow coloured scent
  trails through cosy 3D places — a sunny park, and more levels in
  development — using a nose-down SNIFF mode and a hot/cold scent meter
  to discover hidden treasures: a sausage, a lost ball, cheese, a smelly
  sock and the golden bone."
- **Core loop:** Pick up a scent → follow the trail, sniffing to read its
  strength → discover the hidden item → unlock the next trail/level.
- **Controls:** Xbox controller first (left stick move, right stick
  camera, hold trigger/button to sniff, sprint); fully playable without
  VR. Optional VR exists on other platforms only.
- **Audience:** All ages; families, casual players, dog lovers. No
  violence, no in-game purchases planned, no online interaction.
- **Content notes:** Mild comic "smelly sock" humour only. Expected IARC
  rating: Everyone / PEGI 3 (to be confirmed via questionnaire).
- **Development status:** Playable browser prototype and Godot project
  exist (main menu, options, five scent trails in the park level, scent
  system, settings). Additional levels in development. Console build
  pending Godot Foundation Xbox tools (2027) or porting partner.
- **Why Xbox:** A gentle, free, sofa-friendly game built for controller
  play and shared-screen family discovery; ID@Xbox's free registration,
  XRAD retail devkits and Playtest make it reachable for a solo developer.
- **Support plan:** Post-launch fixes and level additions via certified
  updates; community feedback through Playtest before release.

## 8. Store copy draft

**Short description (store card):**
> Follow your nose! You are Biscuit the dog, sniffing out hidden treasures
> across cosy 3D places. Free, gentle, and made for the sofa.

**Long description:**
> **Sniff** is a free, family-friendly 3D game about seeing the world the
> way a dog does — by smell.
>
> You are Biscuit. Coloured scent trails drift on the breeze: sausage,
> lost ball, cheese, a truly disgraceful smelly sock… and somewhere, the
> legendary golden bone. Drop your nose, hold to SNIFF, and read the
> hot/cold scent meter as the trail grows stronger or fades. Every
> discovery is hidden from your eyes — only your nose knows the way.
>
> - Five scent trails to track in the sunny park, with more places to
>   explore in development
> - Real dog sniffing sounds that quicken as you close in
> - Simple controller controls anyone can pick up: move, look, sniff
> - No timers, no enemies, no fail state — just exploring
> - Options for sound, scent-trail visibility, camera sensitivity and
>   graphics quality
> - Free, with no in-game purchases
>
> Good dog. Now go and find that bone.

*(Trim the level/feature list to exactly what ships in the Xbox build.)*

**Tags:** family, casual, exploration, animals, dog, relaxing, 3D,
collectathon, kids & family
**Features to declare (only if true at submission):** single player,
Xbox achievements, Xbox cloud saves, 4K/HDR only if actually supported.

## 9. Achievement ideas (Xbox)

Keep the list modest and earnable; total Gamerscore per platform rules.

| Achievement | Unlock |
|---|---|
| First Sniff | Use SNIFF mode for the first time |
| Sausage! | Discover the sausage |
| Good Boy | Discover your first hidden treasure |
| Nose Knows | Follow a trail from faint to found without losing it |
| Sock Drawer | Discover the smelly sock |
| Park Complete | Find all five scents in the park |
| Golden Bone | Discover the golden bone |
| Keen Nose | Discover a scent with the trail-visibility option turned off |
| Zoomies | Sprint for 10 seconds straight |
| Best Friend | Complete every level |

## 10. Accessibility checklist (build it in now, certify easier later)

- [ ] Full controller navigation of every menu, visible focus indicator
- [ ] Remappable controls where platform rules allow; sensible defaults
- [ ] Scent strength shown **visually** (meter + trail) *and* by sound —
      never audio-only or colour-only (add trail shape/pattern differences
      per scent for colour-blind players)
- [ ] Subtitles/captions for any spoken or meaningful audio cues
- [ ] Adjustable camera sensitivity, invert-Y option, reduced camera
      shake/motion option
- [ ] Text size legible at TV distance; high-contrast UI option
- [ ] No timed fail states; difficulty via trail visibility setting
- [ ] Options reachable from pause menu, not only main menu
- [ ] Test with Xbox accessibility features (copilot, button remapping,
      narrator where applicable)

## 11. Who does what

**Warren must do himself** (identity/legal — Cirrus cannot):
- Create the dedicated Microsoft account; keep credentials safe
  (never share passwords or codes in chat).
- Sign the NDA, Title Licensing Agreement and GDK agreement.
- Identity verification (ID + selfie), business/tax/banking details in
  Partner Center.
- Buy/own the retail Xbox for XRAD testing (if not already owned).
- Submit forms and builds in Partner Center; press the release button.
- Keep all GDKX/confidential material out of chat and public repos.

**Cirrus can help with:**
- Game development: levels, controller polish, performance, accessibility.
- Store copy, achievement design, screenshot/trailer shot lists, key-art
  briefs.
- Checklists, timelines, certification pre-flight reviews of the *game*
  (not confidential docs).
- Playtest feedback triage and fix planning.
- Microsoft Store PC + itch.io release prep in the meantime.

## 12. Release checklist

- [ ] Dedicated Microsoft account created
- [ ] ID@Xbox registration submitted; NDA signed
- [ ] Partner Center enrolment + verification complete
- [ ] ID@Xbox application/game info submitted (§7 drafts)
- [ ] Title Licensing + GDK agreements signed → licensed developer
- [ ] Microsoft Store PC version shipped free (stepping stone)
- [ ] itch.io version live; community feedback gathered
- [ ] Godot Foundation Xbox tools obtained (2027) **or** porting partner
      contracted
- [ ] Xbox export builds; XRAD retail console activated; on-hardware test
- [ ] Series S performance measured and stable
- [ ] Achievements + cloud saves wired and tested
- [ ] IARC age rating obtained
- [ ] Playtest run (up to 10,000) and feedback addressed
- [ ] XR pre-flight: stability, suspend/resume, user switch, controller
      navigation, legibility, Submission Validator clean
- [ ] Store listing: copy (§8), key art, screenshots, trailer, tags
- [ ] Certification submitted; fixes resubmitted if needed
- [ ] Price set Free; markets chosen; release date set
- [ ] Launch 🎉 — then certified update batches for new levels

## Sources (checked December 2026)

- ID@Xbox changes, XRAD, Playtest, concept-approval removal (2 Dec 2026):
  https://indietooling.com/posts/xbox-retail-devkits-concept-approval
  https://www.tweaktown.com/news/115063/xbox-officially-turns-retail-consoles-into-devkits-for-indie-developers/index.html
  https://pjfp.com/how-to-vibe-code-xbox-games/
- Registration steps, dedicated account, NDA, agreements:
  https://cdn.bomberfish.ca/gdkx-docs/tutorials/pc-e2e-guide/e2e-register-id-at-xbox.html
- Certification XRs (XR-001, XR-003, retail-hardware testing):
  https://learn.microsoft.com/en-us/gaming/gdk/docs/store/policies/xr/xr046?view=gdk-2510
- Godot/W4 donation, 2027 free rollout for licensed devs:
  https://indietooling.com/posts/godot-console-exports-w4-donation
  https://www.gamingonlinux.com/2026/12/w4-games-donated-console-porting-tech-to-the-godot-engine-foundation-so-its-now-free
- Microsoft Store free individual registration + PC self-service:
  https://learn.microsoft.com/en-us/windows/apps/publish/whats-new-individual-developer
  https://learn.microsoft.com/en-us/windows/apps/publish/whats-new-game-publishing

*Programme terms change — re-check everything in Partner Center and the
ID@Xbox documentation at signup, especially sole-trader business details,
XRAD capabilities, and the Godot Foundation rollout dates/eligibility.*
