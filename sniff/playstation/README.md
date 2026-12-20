# Sniff — PlayStation Showcase Pack

**Prepared for:** Warren Woodhouse  
**Game:** *Sniff*  
**Date prepared:** 20 December 2026  
**Status:** Playable browser prototype and Godot 4 project scaffold exist. This pack is a showcase/pitch and production-planning document, not a promise of PlayStation acceptance.

> **Short answer to “Do I have to pay to have it on the PlayStation Store?”**  
> There is no simple “pay a listing fee and you are on the store” route. PlayStation Partners registration itself is generally described as free, age rating for a digital release through IARC is free, and Sony has offered newly registered partners a complimentary PS5 development kit and test kit on loan once a concept is accepted, subject to current terms. The real costs are development time, possible paid porting/support help, business/legal/admin costs, marketing, and Sony’s revenue share on sales. Sony does not publicly publish its standard revenue-share percentage in the material checked for this pack, so budget using an assumed **~30% platform share** until the actual agreement says otherwise. That 30% is an industry-style planning assumption, **not a confirmed Sony quote**.

---

## 1. One-page pitch

### Sniff

**You are Biscuit the dog. The world is full of smells. Follow your nose.**

*Sniff* is a cosy 3D exploration game about seeing the world the way a dog does: not by map markers, but by scent. Coloured scent ribbons drift on the wind, the sniff meter rises and falls, Biscuit’s nose goes down, and every trail leads to a small discovery — a lost tennis ball, a cheese stall, a smelly sock, a golden bone, or somebody who needs help.

There is no combat, no fail state and no timer pressure. Players wander, sniff, follow, find, collect and unlock new places. It is designed to be welcoming to children, families, casual players and anyone who wants a gentle game with a clear goal: **find what the nose knows**.

### Why it fits PlayStation

- **Instantly readable hook:** “a game about sniffing the world as a dog” can be understood from one screenshot or five seconds of trailer.
- **Family-friendly and distinctive:** cosy exploration without violence; suitable for a PEGI 3 / ESRB Everyone style positioning, subject to formal rating.
- **DualSense-friendly:** adaptive triggers and haptics can make sniffing feel physical — short pulses as scent strengthens, a soft thump on discovery, gentle resistance when Biscuit pulls toward a trail.
- **No VR required:** the main game is a normal TV/controller experience. Optional PS VR2 support could be explored later, but the pitch does not depend on it.
- **Expandable:** each level is a new place with new scents, weather and small stories. The structure supports DLC areas or seasonal events without changing the core loop.
- **Already prototyped:** a browser version demonstrates the menu, Play/Options flow, dog movement, scent trails, sniff mode, scent meter, discoveries, sound and optional WebXR/Cardboard/Quest routes. A Godot 4 project scaffold exists for the production build.

### The ask

Feedback and guidance through PlayStation Partners on:

1. Whether the concept is suitable for PS5 concept acceptance.
2. Current development/test kit loan terms for a UK sole trader.
3. The recommended Godot-to-PlayStation technical route for an approved developer.
4. Indie support, showcase, State of Play / indie spotlight and PlayStation Plus discovery routes, if appropriate later.

---

## 2. Concept summary

| Item | Summary |
|---|---|
| Title | *Sniff* |
| Genre | Cosy 3D exploration / collectathon / family adventure |
| Player character | Biscuit the dog |
| Core fantasy | Experience places through a dog’s nose |
| Main verb | Sniff |
| Supporting verbs | Trot, run, follow, dig, bark, collect, help |
| Structure | Hub/menu → level select → explore a place → follow scent trails → complete discoveries → unlock next place/badges |
| Session length | 5–20 minutes per level; pick-up-and-play |
| Difficulty | Gentle; optional hints, no fail state |
| Violence/content | None planned |
| Monetisation | Premium paid game recommended; no loot boxes, no pay-to-win |
| Platforms in plan | PS5 first for console pitch; browser prototype exists; Godot project also prepared for web/Quest routes |
| VR | Not required. Optional PS VR2 investigation after flat-screen PS5 version is stable |

### Design pillars

1. **The nose leads.** Scent is the navigation system, not a minimap.
2. **Undiscovered first.** New, faint and hidden scents are celebrated more than obvious ones.
3. **Cosy, not empty.** Every level has small stories, characters and jokes.
4. **Readable for everyone.** Colour, sound, animation, meter and haptics all say the same thing in different ways.
5. **Short loops, warm rewards.** A discovery every few minutes; a level can be finished in one sitting.

---

## 3. Target audience

### Primary

- Families playing together on PS5.
- Children roughly 6+ with an adult nearby, subject to rating and reading level.
- Casual and cosy-game players who like exploration, collecting and gentle humour.
- Dog lovers.

### Secondary

- Players who enjoy short-session games between larger titles.
- Accessibility-conscious players who prefer no combat, no jump scares and adjustable difficulty/hints.
- Trophy hunters who like clear checklists and completion percentages.
- VR-curious players, if optional PS VR2 support is added later, without excluding flat-screen players.

### Comparable feelings, not direct clones

The pitch should avoid claiming *Sniff* is “the next” anything. Safer language: “a cosy exploration collectathon with a dog’s-eye — and dog’s-nose — view of everyday places.”

---

## 4. Core loop

1. **Arrive somewhere new.** A park, beach, market, village or rooftop garden.
2. **Catch a scent.** A coloured ribbon, particles, sound cue and sniff-meter change tell the player something is near.
3. **Sniff.** Hold/tap the sniff control. Biscuit lowers his nose; short dog-like sniff bursts play; scent strength becomes clearer.
4. **Follow the trail.** Wind, distance and obstacles affect strength. Trails can split, fade, cross water, go under fences or be masked by stronger smells.
5. **Discover.** Find the object, animal, person or hidden place. Short animation, sound, collectible/story card and points/badges.
6. **Complete the place.** Find all main scents, optional golden scents and secrets.
7. **Unlock.** New level, collar/accessory, photo-mode frame, badge or scent journal page.

### Progression

- **Scent journal:** each discovery adds a page with name, place, smell description and a fun fact.
- **Badges:** First Sniff, Trail Blazer, Cheese Chaser, Golden Nose, Helpful Hound, Every Corner Sniffed.
- **Collars/accessories:** cosmetic rewards only.
- **Level completion:** main scents, optional scents, secrets and “clean sweep” star.
- **No grind:** points celebrate discovery; they should not block progress behind repetition.

---

## 5. Levels roadmap

### Current prototype level: Sunny Park

Already demonstrated in prototype form:

- Five scent trails: sausage, lost ball, cheese, smelly sock, golden bone.
- Nose-down SNIFF mode.
- Hot/cold scent meter.
- Dog-like sniff sounds that quicken as scent strengthens.
- Main menu with centred *Sniff* logo, Play and Options.
- Options for sound, trail visibility, camera sensitivity and quality.
- Playable without VR; optional WebXR/Cardboard/Quest routes in the prototype/Godot scaffold.

Production version should polish the park into Level 1: tutorial signs, a friendly park keeper, ducks by the pond, picnic blankets, a lost lead, and a golden scent finale.

### Proposed launch levels

| # | Level | Setting | Example scents/discoveries | New mechanic |
|---|---|---|---|---|
| 1 | Sunny Park | Green park, pond, café kiosk | Sausage, lost ball, cheese, sock, golden bone | Tutorial: sniff, follow, discover |
| 2 | Seaside Promenade | Beach, pier, ice-cream stalls | Chips, crab, sunscreen, lost bucket, message in a bottle | Wind gusts bend trails; tide pools hide scents |
| 3 | Autumn Woods | Orange trees, stream, campsite | Mushrooms, campfire, hedgehog, wet leaves, lost scarf | Leaf piles to dig; scent fades in rain |
| 4 | Snowy Village | Cottages, bakery, frozen pond | Gingerbread, pine, hot chocolate, mittens, reindeer bell | Footprints/pawprints; slippery ice patches |
| 5 | Night Market | Lanterns, food stalls, alleyways | Noodles, spices, lantern oil, cat, festival drum | Strong smells mask weak ones; follow the right colour |
| 6 | Farmyard Morning | Barn, fields, orchard | Hay, apples, eggs, sheepdog whistle, tractor oil | Animals move and carry scents; gates open shortcuts |
| 7 | City Rooftops | Gardens, pigeon lofts, laundry lines | Pizza, rain on concrete, pigeons, rooftop honey, lost kite | Vertical trails; lifts/ramps; updrafts carry scent upward |
| 8 | Lighthouse Cove | Cliffs, harbour, lighthouse | Seaweed, fish market, lighthouse lamp, ship’s cat, treasure map | Finale: combine wind, digging, masking and vertical scent |

### Post-launch / DLC ideas

- **Spring Fair** seasonal level.
- **Halloween Pumpkin Patch** with friendly spooky scents, still family-safe.
- **Winter Lights** village revisit.
- **Biscuit’s Birthday** mini-level.
- Photo mode frames and collar packs as cosmetic DLC only, if monetisation beyond premium price is wanted.

### Level production template

Each level should ship with:

- 5 main scents.
- 3 optional scents.
- 1 golden scent.
- 1 helpful-hound story moment.
- 1 new mechanic or twist.
- 10–20 minutes first completion; 5 minutes for a confident replay.
- Clear completion checklist.
- Accessibility pass: colourblind-safe trail options, subtitle/caption cues, hint strength setting.

---

## 6. Controls

### DualSense — flat-screen PS5, no VR required

| Control | Action |
|---|---|
| Left stick | Move Biscuit |
| Right stick | Camera |
| R2 hold / tap | Sniff — adaptive trigger pulse strengthens with scent |
| L2 | Gentle pull / focus on strongest nearby scent |
| Cross | Interact / dig / confirm |
| Circle | Back / cancel |
| Square | Bark |
| Triangle | Scent journal |
| L1/R1 | Cycle tracked scent colour |
| Touch pad | Map-free “where am I?” place card / objectives |
| Options | Pause / settings |
| Create | Photo mode shortcut, if implemented |

### DualSense features to showcase

- **Haptics:** soft sniff pulses, paw-step texture changes on grass/sand/snow/wood, discovery thump.
- **Adaptive triggers:** slight resistance when Biscuit strains toward a strong scent; release on discovery.
- **Built-in speaker:** optional close-up sniff sounds, with volume control and off switch.
- **Light bar:** scent colour glow, optional and not relied on for gameplay information.

### Optional PS VR2 note

PS VR2 is **not required** and should not be promised in the first pitch as a launch feature unless Sony feedback and budget support it. A later optional mode could place the player at dog height or as a companion following Biscuit, but comfort, performance, certification and menu design would need separate work. The safe showcase line is:

> “*Sniff* is designed first as a flat-screen DualSense game. PS VR2 is a possible future enhancement, not a requirement.”

---

## 7. Accessibility

Target accessibility features for showcase-ready build:

- Remappable controls.
- Hold/toggle options for sniff and sprint.
- Camera sensitivity, invert Y, camera shake off/reduced.
- Subtitles and captions for barks, sniff cues, discovery sounds and important audio.
- Scent strength shown by meter, colour, particles, animation, sound and haptics — never by colour alone.
- Colourblind-friendly scent palette options and icons/shapes per scent type.
- Trail visibility settings: full, faint, meter-only, hints on demand.
- Hint system: gentle, standard, strong; no penalty for using hints.
- No fail state, no timed sections required for completion.
- Text size options; high-contrast menu option.
- Motion comfort: reduce head bob, reduce FOV changes, snap/soft camera options if VR is ever added.
- Audio sliders: master, music, effects, sniff sounds, controller speaker.
- Difficulty is about guidance, not punishment.

PlayStation accessibility expectations should be checked inside PlayStation Partners/DevNet once registered; do not claim compliance with unpublished requirements.

---

## 8. Technical plan

### Current state

- Browser prototype: playable 3D park, menu/Options, scent trails, sniff meter, discoveries, sound, keyboard/mouse/touch, optional WebXR/Cardboard/Quest browser routes.
- Godot project scaffold: Godot 4, main menu, Options, settings persistence, dog controller, scent system, HUD, WebXR entry, native Quest/OpenXR scaffolding, GitHub/Quest/PlayStation notes.
- Honest caveat: Godot scaffold has not yet been tested in the Godot editor or on Quest/PS5 hardware in this workspace. First editor open and first hardware build may surface import, UID, preset and platform-service fixes.

### Production engine route

**Godot 4** remains the intended production engine because:

- Free and open source.
- Good fit for stylised 3D, small levels and fast iteration.
- Existing prototype/scaffold work can be carried forward.
- Web and Quest routes are already explored.

Important PlayStation reality:

- Godot does **not** ship a public official PlayStation export in the open-source engine, because console SDKs are confidential and licensed.
- The route is through **approved/licensed PlayStation development** plus authorised console export technology or a porting partner.
- Recent reporting checked for this pack says W4 Games donated its commercial Godot console-porting technology to the Godot Foundation on 4 December 2026, with free availability to authorised developers planned during 2027, PS5/Xbox first. Treat dates and eligibility as **to confirm** with Godot Foundation/W4 and Sony. Earlier paid access/support may still exist through professional services.
- Alternative: hire a Godot console porting/publishing partner. Godot documentation/community lists porting companies; quotes are per project.

### PS5 performance targets

These are planning targets, not measured results:

| Area | Target |
|---|---|
| Resolution | Dynamic resolution up to 4K output; internal render tuned for stable frame rate |
| Frame rate | 60 fps performance mode target; optional 30 fps quality mode only if it clearly improves visuals |
| Loading | Fast level loads using PS5 SSD; target under 5 seconds from menu to control where feasible |
| Install size | Small footprint; stylised assets, compressed audio/textures |
| Input latency | Responsive sniff trigger and camera; no heavy post-processing that harms control feel |
| Save | Autosave, multiple profiles handled correctly, suspend/resume safe |
| Trophies | Bronze/silver/gold set tied to discoveries, levels and completion |
| Activities/cards | Optional PS5 activity cards for “continue level” / “find remaining scents”, if supported by the port route |

### Platform services checklist

- PlayStation Network sign-in handling as required.
- Trophies.
- Save data, cloud save behaviour and corrupted-save handling.
- Suspend/resume, rest mode, controller disconnect/reconnect.
- DualSense haptics/adaptive triggers/speaker/light bar.
- Accessibility settings persistence.
- Age rating through IARC for digital release.
- Store metadata, screenshots, trailer, key art, legal lines.
- Certification/TRC pass, including error messages, network-off behaviour and parental-control behaviour.
- Patch process and post-launch support plan.

---

## 9. Development timeline

A realistic solo/small-team timeline, assuming Warren continues with AI-assisted development and buys in porting help only where needed:

### Phase 0 — Showcase-ready prototype, 2–4 weeks

- Polish Sunny Park.
- Add level select mock with locked future levels.
- Capture screenshots and a 60–90 second trailer.
- Finalise this pack, one-page pitch PDF and store copy.
- Prepare PlayStation Partners project plan answers.

### Phase 1 — Partners application and concept feedback, 4–10 weeks, overlapping

- Confirm UK legal-entity route: sole trader vs limited company.
- Register at PlayStation Partners.
- Submit concept/project plan.
- Ask about dev/test kit loan terms, Godot route and indie support.
- Do not buy hardware or porting services until Sony confirms the route.

### Phase 2 — Vertical slice, 6–10 weeks

- Production-quality Sunny Park plus one contrasting level, ideally Seaside or Autumn Woods.
- Final dog animation set: idle, trot, run, sniff, dig, bark, discovery celebration.
- Scent system v2: wind, masking, fading, vertical trails.
- Menus, settings, accessibility, save, journal, badges.
- DualSense design prototype on PC if possible; PS5 implementation after hardware/SDK access.

### Phase 3 — Full game production, 4–8 months

- Remaining launch levels.
- Music, sound design, voice/text barks, localisation plan.
- Trophy list, completion structure, photo mode if scope allows.
- Regular playtests with family/casual players.
- Performance optimisation for PS5 target.

### Phase 4 — Port, certification and store, 2–4 months, overlapping

- Authorised Godot console export route or porting partner integration.
- Dev/test kit testing.
- TRC/certification fixes.
- IARC rating questionnaire.
- Store page, trailer, screenshots, pricing, release date planning.
- Review-code / press / creator outreach plan.

### Phase 5 — Launch and support

- Launch patch readiness.
- Community feedback, bug fixes, accessibility improvements.
- Seasonal/DLC level if sales and energy justify it.

**Total planning range:** roughly **9–15 months** from showcase prototype to PS5 launch for a polished small game, faster if scope is cut to fewer levels, slower if PS VR2, localisation or major art upgrades are added.

---

## 10. Budget and costs — honest breakdown

### The headline

Warren should not budget for a PlayStation “listing fee” as the main cost. Budget for **time, help and business setup**. Some parts are free, some are loaned, some are revenue share, and the expensive unknown is porting/certification help if he does not do it all himself.

| Item | Expected cost | Notes |
|---|---:|---|
| PlayStation Partners registration | £0 expected | Registration is generally described as free; confirm inside the portal. Approval is not guaranteed. |
| Concept submission/project plan | £0 | Warren’s time; this pack helps. |
| PS5 dev kit + test kit | £0 if complimentary loan applies | Sony has offered one dev kit and one test kit to newly registered partners after concept acceptance, loaned and returnable within two years, subject to standard terms/stock. Confirm current UK terms before relying on it. If loan is unavailable, hardware costs are confidential/quote-only in public sources; some third-party guides estimate €1,000–€3,000 per kit, but do not treat that as an official price. |
| Godot engine | £0 | Open source. |
| Godot console export technology | £0 planned from 2027 route; paid help optional | W4 donation reporting says free to authorised developers during 2027 rollout, PS5 first. Earlier/professional support may cost money. Confirm eligibility and dates. |
| Porting partner / contractor help | £0 if DIY; roughly £5,000–£30,000+ if bought in | Very rough planning range for a small stylised game. Quotes vary by scope, certification responsibility, trophies/platform services, performance work and support. Get fixed quotes. A full-service publisher/porting deal may instead take revenue share. |
| Age rating, digital | £0 via IARC | One free questionnaire generates regional ratings for participating stores including PlayStation. Physical release would be different and costly; not planned. |
| Legal/business setup | £0–£1,000+ | Sole trader registration with HMRC is generally low/no direct fee, but tax advice, accounting, contracts and trademark checks cost money if bought. Limited company formation has a Companies House fee and ongoing filing/accounts. Get advice before signing GDPA or porting contracts. |
| Trademark search/registration | £0 DIY search; hundreds+ if filed/professional | Check “Sniff” game trademark risk before store submission. This pack is not legal advice. |
| Art/audio/music | £0–£5,000+ | Depends on how much is made in-house/AI-assisted vs commissioned. Ensure licences allow commercial console use. |
| Localisation | £0 English-only; £1,000s for multiple languages | Text-light design helps. Start English, add languages if sales/support justify. |
| Marketing | £0–£2,000+ starter | Trailer capture, key art, social posts, festivals/showcases, creator outreach. Sony indie support is earned/pitched, not bought as a guaranteed slot. |
| Certification resubmission risk | Time, possibly contractor cost | Budget contingency for fixes. Do not assume first-pass certification. |
| Revenue share | Assume ~30% to platform for planning | Sony’s standard split was not publicly confirmed in sources checked. Actual GDPA/store terms control. Also allow for VAT/tax, refunds, chargebacks and currency effects in forecasts. |
| Price point suggestion | £9.99–£16.99 | Cosy family game range to test. Final price depends on level count, polish and comparable titles. |

### Example forecast, illustrative only

If *Sniff* sells at £12.99 and the platform share were 30% before tax/fees, the developer share before VAT/tax/refunds would be about £9.09 per sale. At that illustrative rate:

- 1,000 sales ≈ £9,090 developer share before tax/fees.
- 5,000 sales ≈ £45,450.
- 10,000 sales ≈ £90,900.

This is **not a sales prediction**. Discoverability is the hard part. A good trailer, store page, reviews, creator coverage and Sony indie support matter more than the arithmetic.

### UK sole trader note

Public guidance checked for this pack says PlayStation requires a legal entity; in Europe, sole traders are accepted. Warren is in the UK, so the practical question for Sony is whether a UK sole trader registration is accepted for PlayStation Partners and what evidence they need. If not, a UK limited company may be required. Do not form a company or sign agreements until Sony confirms the acceptable entity route and Warren has taken basic tax/legal advice.

Questions to ask Sony:

1. Is a UK sole trader acceptable, or is a limited company required?
2. What documents prove the entity?
3. Are complimentary dev/test kit loans currently available in the UK, and what are return/insurance terms?
4. What is the current recommended Godot PS5 route for an approved partner?
5. Are there indie grants, marketing support or showcase routes suitable for a family cosy game?

---

## 11. Risks and mitigations

| Risk | Impact | Mitigation |
|---|---|---|
| Concept not accepted | No SDK/dev kit/store route | Strong prototype, trailer, clear audience, ask for feedback, keep web/Quest/PC routes alive |
| Godot console route timing unclear | Delay or paid support needed | Apply early, confirm W4/Foundation rollout, get porting quotes, keep game engine features portable |
| Scope creep: too many levels/VR | Never finishes | Launch with 6–8 polished levels; PS VR2 optional later; cut photo mode before cutting core polish |
| Certification failures | Delay, cost | Build platform requirements in early; test suspend/resume, controller disconnect, save corruption, offline behaviour |
| Discoverability | Low sales despite good game | Trailer hook in first 5 seconds, demo/festival route, creator outreach, store page SEO, wishlist/community building |
| Trademark/name conflict | Rename late | Search early; keep logo/title flexible until legal check |
| Asset licence problems | Removal/rework | Keep licence log for every model, texture, font, sound and music track; avoid non-commercial assets |
| Accessibility gaps | Poor reviews, excluded players | Accessibility checklist from vertical slice, playtest with diverse players |
| Motion sickness if VR added | Bad VR reviews | Flat-screen first; VR comfort options, teleport/snap options, separate QA |
| Business/tax mistakes | Personal liability, tax bills | Sole trader vs limited company advice before revenue; separate business bank/accounting records |

---

## 12. Checklist to showcase-ready

### Gameplay

- [ ] Sunny Park polished start-to-finish.
- [ ] Main menu: centred logo, Play, Options, level select.
- [ ] Options: sound, trail visibility, sensitivity, quality, accessibility basics.
- [ ] Five main scents plus golden scent.
- [ ] Scent meter, trail colours/icons, sniff animation and dog-like sniff audio.
- [ ] Discovery celebrations and scent journal page.
- [ ] Completion screen with badges and replay prompt.
- [ ] No placeholder text, no debug UI, no broken buttons.

### Presentation

- [ ] Key art with Biscuit, logo and scent ribbons.
- [ ] 6–10 screenshots, no HUD clutter in at least half.
- [ ] 60–90 second trailer; hook in first 5 seconds.
- [ ] 30-second cut for social/showcase forms.
- [ ] One-page pitch PDF exported from this pack.
- [ ] Store copy draft below reviewed for claims accuracy.

### Business/legal

- [ ] Decide sole trader vs limited company after Sony guidance.
- [ ] Trademark search for *Sniff* in games/software classes.
- [ ] Asset licence log complete.
- [ ] Privacy policy if any online features/analytics are added; ideally none at launch.
- [ ] Budget and contingency agreed.
- [ ] Porting partner shortlist and quote questions ready.

### PlayStation route

- [ ] Register at PlayStation Partners.
- [ ] Submit concept/project plan.
- [ ] Ask dev/test kit loan terms.
- [ ] Ask Godot PS5 export route and authorised developer access.
- [ ] Ask indie support/showcase route.
- [ ] Plan trophies, activities, DualSense features and accessibility.
- [ ] IARC questionnaire ready for submission stage.

---

## 13. Store page copy draft

### Short description

Follow your nose. You are Biscuit the dog, exploring cosy places through scent. Sniff out lost treasures, tasty treats and hidden stories in a gentle 3D adventure for the whole family.

### Long description

**The world smells wonderful. Go and find out why.**

In *Sniff*, you are Biscuit, a cheerful dog with an extraordinary nose. Wander through a sunny park, a seaside promenade, autumn woods, a snowy village and a lantern-lit night market. Catch a scent on the wind, lower your nose, and follow the coloured trail to whatever is waiting at the end.

Maybe it is a lost tennis ball. Maybe it is cheese. Maybe it is a smelly sock that somebody really should have washed.

There are no enemies to fight and no timers to beat. Just places to explore, scents to follow, friends to help and secrets to discover. Use your sniff meter, listen for Biscuit’s keen little sniffs, feel the trail strengthen through your controller, and fill your scent journal one discovery at a time.

**Features**

- A cosy 3D exploration adventure starring Biscuit the dog.
- Follow scent trails instead of map markers.
- Explore hand-crafted places full of small stories and secrets.
- Gentle gameplay with no combat and no fail state.
- Scent journal, badges and collectible collars.
- DualSense haptics and adaptive trigger sniffing.
- Accessibility options including trail visibility, hint strength, captions and remappable controls.
- Family-friendly fun in short, satisfying sessions.

**No VR headset required.** *Sniff* is designed for TV and controller play.

### Store tags / keywords

Cosy, family, dog, exploration, collectathon, adventure, casual, cute, relaxing, hidden objects, scent trails, Biscuit.

### Trophy ideas

- **First Sniff** — Discover your first scent.
- **Good Boy** — Help someone in every level.
- **Golden Nose** — Find a golden scent.
- **Trail Blazer** — Complete Sunny Park.
- **Every Corner Sniffed** — Find all scents in one level.
- **Master of Smells** — Complete the scent journal.
- **Platinum: Top Dog** — Earn all trophies.

---

## 14. Screenshot and trailer shot list

### Screenshots

1. **Hero shot:** Biscuit nose-down in Sunny Park, rainbow scent ribbons curling toward a golden bone, logo-safe negative space at top.
2. **Menu shot:** centred *Sniff* logo, Play and Options, park softly blurred behind.
3. **Sniff close-up:** Biscuit’s face/nose, scent particles, meter nearly full.
4. **Discovery moment:** lost ball found, celebration animation, journal card popping in.
5. **Seaside:** pier, ice-cream stall, chip scent trail bending in sea wind.
6. **Autumn Woods:** orange leaves, campfire smoke and mushroom scent icons.
7. **Snowy Village:** bakery window glow, gingerbread trail over snow, pawprints.
8. **Night Market:** lanterns, spice stalls, multiple crossing scent colours.
9. **City Rooftops:** pigeons, laundry lines, vertical scent updraft.
10. **Completion screen:** badges, scent journal, “Every Corner Sniffed” star.

### Trailer, 60–90 seconds

| Time | Shot | Audio/text |
|---|---|---|
| 0–5s | Black, one loud dog sniff, logo ribbons swirl in | “Follow your nose.” |
| 5–12s | Biscuit wakes in Sunny Park, catches sausage scent | Music starts, birdsong |
| 12–25s | Follow trail, meter rises, sniff sounds quicken, sausage found | “You are Biscuit.” |
| 25–40s | Quick cuts: beach chips, woods campfire, snowy bakery, night market spices | “Every place has a smell.” |
| 40–55s | Helpful moments: lost ball returned, cat found, scarf recovered | “Every scent has a story.” |
| 55–70s | Golden bone trail, rooftops, lighthouse finale tease | Music lifts |
| 70–85s | Logo, platforms, “No VR required” if appropriate | “*Sniff* — coming to PlayStation 5.” Only use once approved/confirmed |

### Capture rules

- Capture at highest quality, no debug HUD.
- Show gameplay within 5 seconds.
- Include one clear sniff-meter moment so viewers understand the mechanic.
- Do not show unapproved PlayStation logos or claim PS5 release before Sony approval.
- Keep a version without platform logos for general pitching.

---

## 15. Sources and further reading

Checked 20 December 2026. Platform terms change; confirm inside PlayStation Partners and in signed agreements.

- PlayStation Partners entry point mentioned in sources: https://partners.playstation.net
- PlayStation developer route, concept acceptance, GDPA, complimentary dev/test kit loan summaries:
  - https://generalistprogrammer.com/tutorials/playstation-game-development-ps5-sdk-guide
  - https://www.trapster.gg/blog/publish-indie-game-on-consoles
  - https://playtested.guide/make-games/guides/console-dev-programs/
  - https://makingport.com/how-to-port-your-game-to-consoles/
  - https://www.gamedostudio.com/blog/how-to-port-indie-game-consoles-2026
  - https://www.thegamebusiness.com/p/playstation-we-have-a-responsibility
- Godot console porting / W4 Games donation reporting:
  - http://publishers.bitbite.games/guides/godot-console-porting-free-w4-donation/
  - https://gamingindustryreviews.com/reviews/w4-games/
  - https://indietooling.com/posts/godot-console-exports-w4-donation
  - https://nibkes.com/money-console-fee-went-to-zero/
  - https://vinish.dev/godot-foundation-free-console-porting-w4-games-donation
- IARC age rating for digital releases:
  - https://playtested.guide/make-games/guides/age-ratings/
  - https://www.trapster.gg/blog/game-age-ratings
  - https://gummywormgames.com/blog/dont-let-age-ratings-delay-your-launch/
  - https://blog.promise.legal/age-ratings-coppa-indie-game-studios/
  - https://www.gamedostudio.com/blog/how-to-port-indie-game-consoles-2026

---

## 16. Final recommendation

Do not start by asking “how much to list it?” Start by making *Sniff* undeniable in 30 seconds: Biscuit, a scent ribbon, a sniff, a discovery, a smile. Then register, pitch the concept, confirm entity/dev-kit/Godot route with Sony, and only spend serious money once the route is real.

The cheapest credible path is:

1. Polish the park.
2. Make the trailer/screenshots.
3. Register and pitch.
4. Confirm sole-trader and kit-loan terms.
5. Build the vertical slice.
6. Use authorised Godot console tools when available, buying porting help only for gaps.
7. Certify, rate through IARC, launch premium, support well.

That is how a dog with a good nose gets to PlayStation: one scent at a time.
