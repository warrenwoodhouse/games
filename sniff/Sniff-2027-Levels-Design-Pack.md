# Sniff — 2027 Levels Design Pack

**For:** Warren Woodhouse  
**Game:** *Sniff* — you are Biscuit the dog, following glowing scent trails nose-down.  
**Designed:** 21 December 2026, for release through 2027  
**Existing levels:** Sunny Park · Twilight Gardens · Moonlit Park  
**Golden rules that never change:** No VR headset required (Quest WebXR and Cardboard stay optional extras) · free-first release · gentle, funny, readable in seconds · original artwork and sounds only · follow the glow, watch the scent meter, trust your nose.

> Warren, you asked for a Christmas park, a Valentine's park, a Moon park where Biscuit wears a helmet, an airport level, and a Halloween level with Samhain themes — plus any other ideas, for next year. Here they all are, designed now so that in 2027 we just build and release them together, one at a time, with a clear plan you can follow step by step.

---

## Contents

1. [The 2027 seasonal release calendar](#1-the-2027-seasonal-release-calendar)
2. [How seasonal levels should work](#2-how-seasonal-levels-should-work)
3. [Level 4 — Valentine's Park: Hearts & Hounds](#level-4--valentines-park-hearts--hounds)
4. [Level 5 — Spring Blossom Park](#level-5--spring-blossom-park)
5. [Level 6 — Seaside Sniff](#level-6--seaside-sniff)
6. [Level 7 — Airport: Biscuit on Duty](#level-7--airport-biscuit-on-duty)
7. [Level 8 — Farmyard Morning](#level-8--farmyard-morning)
8. [Level 9 — Night Market](#level-9--night-market)
9. [Level 10 — Autumn Woods](#level-10--autumn-woods)
10. [Level 11 — Halloween & Samhain Park](#level-11--halloween--samhain-park)
11. [Level 12 — Bonfire Night](#level-12--bonfire-night)
12. [Level 13 — Christmas Park](#level-13--christmas-park)
13. [Level 14 — Snowy Village](#level-14--snowy-village)
14. [Level 15 — Moon Park: One Small Sniff](#level-15--moon-park-one-small-sniff)
15. [Level 16 — City Rooftops](#level-16--city-rooftops)
16. [Level 17 — Lighthouse Finale](#level-17--lighthouse-finale)
17. [Bonus — Birthday Park](#bonus--birthday-park)
18. [Prioritised roadmap and effort estimates](#3-prioritised-roadmap-and-effort-estimates)
19. [Implementation guidance — step by step with Cirrus](#4-implementation-guidance--step-by-step-with-cirrus)
20. [Level data structure (copy-and-adapt example)](#5-level-data-structure-copy-and-adapt-example)
21. [Save, stars and unlock integration](#6-save-stars-and-unlock-integration)
22. [Testing checklist for every level](#7-testing-checklist-for-every-level)
23. [Release steps per level](#8-release-steps-per-level)
24. [Month-by-month 2027 plan](#9-month-by-month-2027-plan)
25. [Asset rules](#10-asset-rules)

---

## 1. The 2027 seasonal release calendar

One new level roughly every month keeps Sniff feeling alive without burning either of us out. Seasonal levels land just *before* their celebration, so players get the run-up, not just the day.

| When in 2027 | Level | Why then |
|---|---|---|
| **Early February** | Valentine's Park | Ready for Valentine's Day, 14 February |
| **March** | Spring Blossom Park | First blossom, longer evenings, Easter season nearby |
| **April** | Airport: Biscuit on Duty | A "job" level between seasons; holiday travel season begins |
| **May** | Farmyard Morning | Lambing season, green fields, dawn chorus |
| **June** | Seaside Sniff | Start of summer, longest days |
| **July** | Night Market | Warm nights, festival season |
| **August** | City Rooftops | Summer city evenings, golden rooftops |
| **September** | Autumn Woods | Leaves turning, conkers, misty mornings |
| **Mid-October** | Halloween & Samhain Park | Halloween 31 October; Samhain 31 Oct–1 Nov |
| **Early November** | Bonfire Night | 5 November (UK) — a small, cosy follow-on |
| **Late November / early December** | Christmas Park | Advent run-up; lights switch-on feeling |
| **December (after Christmas)** | Snowy Village | The quiet snowy week between Christmas and New Year |
| **January 2028 (finale)** | Moon Park + Lighthouse Finale | A "new year, new frontier" double finale — or split across Dec/Jan |
| **Any time** | Birthday Park | A permanent bonus level, released whenever we fancy |

**Pacing promise:** if a month gets busy, we skip it. Sniff is free and friendly; the calendar serves us, not the other way round. Seasonal levels that miss their window simply become permanent levels released the following year, or launch anyway — a Christmas park in January is still lovely.

---

## 2. How seasonal levels should work

- **Seasonal event mode, then permanent.** Each seasonal level launches as a highlighted "Seasonal Sniff" on the main menu for its celebration window (for example, Valentine's Park featured 1–21 February). After the window it joins the normal Levels list permanently. Nothing is ever taken away — players who find Sniff in June can still play the Christmas park. This is kinder than time-limited content and much simpler to build.
- **No real-money anything.** Seasonal levels are free updates, matching the free-first route.
- **A small seasonal touch on the menu.** During a window, the menu logo area gets a tiny seasonal garnish (a heart, a pumpkin, fairy lights) drawn as original SVG/CSS. One garnish at a time, easy to swap.
- **Devlog each release.** A short itch.io devlog post per level keeps players coming back and builds the audience for later platforms.

---

## Level 4 — Valentine's Park: Hearts & Hounds

- **Release window:** early February 2027, featured until 21 February.
- **Theme:** A park at golden hour dressed for Valentine's Day — rose beds, heart-shaped topiary, a bandstand, couples' benches, picnic blankets, paper hearts strung between trees.
- **Palette:** Warm cream sky, blush pink, rose red, soft gold, fresh green grass. Scent trails in pink, red, gold, lilac and white.
- **The five treasures (scent trails):**
  1. **Box of chocolates** — hidden by the bandstand; rich cocoa scent.
  2. **Single red rose** — dropped near the rose beds.
  3. **Love letter** — under a bench, sealed with a heart sticker.
  4. **Heart-shaped biscuit** — the baker's stall, naturally. Biscuit approves.
  5. **Golden Heart tag** — the level's golden treasure, on the bandstand steps.
- **Mechanic twist — paired scents:** two trails (rose and love letter) cross and mingle; the scent meter shows both colours near the crossing, teaching players to follow one colour at a time. Gentle introduction to "scent confusion" used later at the airport and night market.
- **Obstacles:** none harmful — picnic blankets and rose beds are soft blockers you walk around.
- **Sound/music:** soft piano and strings waltz, distant birdsong, paper hearts fluttering. Sniff sounds unchanged.
- **Accessibility:** trails differ by shape as well as colour (hearts, dots, ribbons) for colour-blind players; high-contrast meter labels ("Very strong — you are on the trail!") as now.
- **Difficulty:** ★☆☆ — an easy, welcoming first 2027 level.
- **Star criteria:** ★ finish · ★★ finish within the par time · ★★★ par time with no trail lost for more than 10 seconds.
- **Assets (original only):** bandstand, heart topiary, rose beds, benches, picnic blankets, paper-heart strings, baker's stall.

---

## Level 5 — Spring Blossom Park

- **Release window:** March 2027.
- **Theme:** Cherry blossom trees in full bloom, petals drifting on the breeze, a duck pond, spring flowers, lambs in a distant field. Easter-season friendly without being an Easter level: painted eggs can appear as one treasure, kept optional and cheerful.
- **Palette:** Pale blue sky, blossom pink, fresh spring green, daffodil yellow.
- **Five treasures:** painted egg · hot cross bun · bunch of daffodils · lost kite · **Golden Blossom**.
- **Mechanic twist — drifting petals:** petals blow across trails and briefly sparkle; purely visual, teaches that not every sparkle is a scent.
- **Sound/music:** light flute and plucked strings, duck quacks, breeze.
- **Difficulty:** ★☆☆.
- **Assets:** blossom trees (recolour of park trees), pond, kite, flower beds.

---

## Level 6 — Seaside Sniff

- **Release window:** June 2027.
- **Theme:** A British seaside promenade — pier, beach huts in pastel colours, ice-cream van, rock pools, deckchairs, gulls overhead. Biscuit on the sand, nose full of salt air.
- **Palette:** Sea turquoise, sand gold, beach-hut pastels, white foam.
- **Five treasures:**
  1. **99 ice cream** — by the ice-cream van (melting, hurry gently — no timer pressure, just story).
  2. **Stick of rock** — on the promenade.
  3. **Lost bucket and spade** — in the rock pools.
  4. **Fish and chips wrapper** — under a deckchair; the gulls want it too.
  5. **Golden Shell** — at the end of the pier.
- **Mechanic twist — tide pools and sand:** scent trails wiggle where the sand is wet; walking on sand is slightly slower and Biscuit leaves paw prints. Gulls occasionally swoop and scatter a trail's particles for a second — funny, never blocking.
- **Obstacles:** rock pools (walk around), deckchairs, pier railings.
- **Sound/music:** waves, gulls, distant fairground organ from the pier, ice-cream van chime.
- **Difficulty:** ★★☆ — longer trails along the promenade.
- **Assets:** pier, beach huts, ice-cream van, deckchairs, rock pools, gulls (simple animated shapes).

---

## Level 7 — Airport: Biscuit on Duty

- **Release window:** April 2027.
- **Theme:** Biscuit gets a job! A friendly, bright airport terminal and baggage hall where Biscuit is the official sniffer dog, wearing a little hi-vis bandana. The tone is kind and reassuring throughout: this is about helping travellers find lost things, never about danger, security threats or anything scary.
- **Palette:** Clean whites, sky blue, warm wood, colourful suitcases in every colour.
- **Five treasures (lost-property scents):**
  1. **Lost teddy bear** — in a suitcase on the carousel; a child is waiting.
  2. **Cheese sandwich** — someone's packed lunch in a forgotten bag.
  3. **Bunch of bananas** — duty-free fruit that rolled away.
  4. **Smelly football boots** — the classic. Biscuit's face says it all.
  5. **Golden Passport** — the level's golden treasure, handed in at lost property to applause.
- **Mechanic twist — the carousel:** one trail circles the moving baggage carousel; the treasure's suitcase travels round, so the scent strength rises and falls as it passes. Players learn to wait for the strong moment — a gentle timing lesson with no fail state.
- **Mechanic twist — many scents:** the terminal is full of faint background scents (coffee, perfume, pastries shown as soft grey wisps). Only the five coloured trails count; the meter ignores the grey. This is the "scent confusion" idea from Valentine's Park, grown up.
- **Obstacles:** suitcase stacks, queue barriers (soft, walk around), check-in desks.
- **Sound/music:** soft terminal ambience, gentle announcement chimes (no real airline names), suitcase wheels, happy reunion sounds at the end.
- **Accessibility:** no flashing lights, no loud alarms — ever. Announcements are chimes only, with captions for sound cues.
- **Difficulty:** ★★☆.
- **Assets (original only):** carousel, suitcases, check-in desks, departure board with fictional destinations (e.g. "Cirralis — On Time"), lost-property desk, hi-vis bandana for Biscuit.

> **Kind-tone note:** no police, no contraband, no "suspicious packages". Biscuit helps people. That is the whole job.

---

## Level 8 — Farmyard Morning

- **Release window:** May 2027.
- **Theme:** Dawn on a farm — red barn, hay bales, vegetable patch, orchard, a friendly farm dog's kennel, chickens scratching about.
- **Palette:** Dawn gold, barn red, meadow green, earthy browns.
- **Five treasures:** warm egg · apple from the orchard · carrot bunch · lost wellington boot · **Golden Horseshoe**.
- **Mechanic twist — hay-bale maze:** trails weave between round bales; scent meter is your compass in the maze.
- **Sound/music:** dawn chorus, gentle moo in the distance, folk guitar.
- **Difficulty:** ★★☆.
- **Assets:** barn, hay bales, fence, orchard trees, kennel, chickens (simple shapes).

---

## Level 9 — Night Market

- **Release window:** July 2027.
- **Theme:** A summer night market — string lights, food stalls, spice sacks, lanterns, a busker's corner. The most scent-rich level yet.
- **Palette:** Deep indigo night, lantern amber, stall-canopy stripes in teal, magenta and gold.
- **Five treasures:** cinnamon bun · bunch of herbs · honey jar · lost scarf · **Golden Lantern**.
- **Mechanic twist — scent soup:** many grey background scents (like the airport) plus two coloured trails that cross repeatedly. The "follow one colour" skill pays off.
- **Sound/music:** gentle market murmur, busker's acoustic guitar, lanterns creaking softly.
- **Difficulty:** ★★★ — the hardest "earth" level so far, still with no fail state.
- **Assets:** stalls, string lights, lanterns, spice sacks, crates.

---

## Level 10 — Autumn Woods

- **Release window:** September 2027.
- **Theme:** Woodland in autumn — orange and gold canopy, leaf piles to rustle through, a stream, mushrooms, a hedgehog house.
- **Palette:** Amber, rust, gold, moss green, soft mist.
- **Five treasures:** conker · blackberry punnet · lost scarf (again? Biscuit sighs) · mushroom basket · **Golden Leaf**.
- **Mechanic twist — leaf piles:** walking through leaf piles makes a lovely rustle and briefly hides the trail particles under leaves; the meter still guides you.
- **Sound/music:** rustling leaves, stream, distant owl, warm strings.
- **Difficulty:** ★★☆.
- **Assets:** autumn trees (recolour), leaf piles, stream, mushrooms, log bridge.

---

## Level 11 — Halloween & Samhain Park

- **Release window:** mid-October 2027, featured until 2 November.
- **Theme:** Two celebrations woven together with care — the playful Halloween park players expect, and the older Celtic festival of Samhain honoured respectfully alongside it.

### A note on Samhain (for the level's intro card)

> **Samhain** (pronounced *sow-in*) is an ancient Celtic festival marking the end of harvest and the beginning of winter, celebrated from sunset on 31 October into 1 November. It was believed the veil between the world of the living and the world of spirits grew thin, so people lit bonfires, left offerings, and remembered their ancestors with love. Turnips were carved into lanterns long before pumpkins took over the job. Halloween grew partly from Samhain — this level celebrates both: the fun, and the remembering.

- **The park:** pumpkin patch and friendly ghosts on one side; a Samhain circle on the other — a bonfire (warm, safe, behind a stone ring), carved turnip lanterns, an ancestor-remembrance table with candles and photos drawn as simple shapes, harvest offerings of apples and bread.
- **Palette:** Midnight purple, pumpkin orange, candle gold, bone white, harvest russet.
- **Five treasures:**
  1. **Pumpkin** — the biggest in the patch, chosen for carving.
  2. **Toffee apple** — by the bonfire.
  3. **Carved turnip lantern** — the old way, glowing softly.
  4. **Lost witch hat** — a friendly witch's, dropped by the gate.
  5. **Golden Candle** — lit at the remembrance table; the level ends quietly and warmly.
- **Mechanic twist — candlelight trails:** trails glow like candle flames and flicker; following them feels like carrying a light through the dark.
- **Tone rules:** nothing jumps out, nothing chases Biscuit, ghosts are friendly and wave. Spooky-cute, never scary. The remembrance moment is gentle and optional to linger at.
- **Sound/music:** soft wind, bonfire crackle, distant church bell, gentle harp. No screams, no horror stings.
- **Accessibility:** flicker is slow and low-contrast (no strobing); a "reduce flicker" option ties into existing quality settings.
- **Difficulty:** ★★☆.
- **Assets (original only):** pumpkin patch, turnip lanterns, bonfire with stone ring, remembrance table, friendly ghosts, harvest crates, crooked fence, full moon.

---

## Level 12 — Bonfire Night

- **Release window:** early November 2027, featured around 5 November.
- **Theme:** A small, cosy British Bonfire Night in the park — a bonfire, sparklers drawn in the air, toffee apples, a Guy made of straw sitting safely to one side (explained kindly on the intro card), fireworks far away over the rooftops.
- **Palette:** Night navy, bonfire orange, sparkler gold, firework jewel colours in the distance.
- **Five treasures:** toffee apple · jacket potato · lost glove · sparkler packet (unlit, for the grown-ups) · **Golden Sparkler**.
- **Mechanic twist — sparkler trails:** trails sparkle and crackle softly like sparklers.
- **Sound/music:** bonfire crackle, distant soft firework pops (kept quiet, with a volume-safe mix), oohs and aahs.
- **Accessibility:** fireworks are distant and gentle, never flashing the whole screen; "reduce flashes" respected.
- **Difficulty:** ★☆☆ — a short, sweet level.
- **Assets:** bonfire, straw Guy, stalls, distant rooftops, firework bursts (particle shapes).

---

## Level 13 — Christmas Park

- **Release window:** late November / early December 2027, featured through December.
- **Theme:** The park dressed for Christmas — a big decorated tree, fairy lights in the branches, a Santa's grotto hut, market stalls, carol singers' corner, light snow falling, a post box for letters to Santa.
- **Palette:** Deep evergreen, warm fairy-light gold, holly red, snow white, midnight blue sky.
- **Five treasures:**
  1. **Mince pie** — still warm, by the market stall.
  2. **Lost mitten** — red, in the snow by the tree.
  3. **Letter to Santa** — dropped near the post box; Biscuit delivers it.
  4. **Gingerbread biscuit** — shaped like a dog. Obviously.
  5. **Golden Bauble** — the star's companion piece, found at the grotto.
- **Mechanic twist — snowfall scent:** falling snow softens trail particles; trails glow through it like fairy lights. Paw prints in snow, as at the seaside.
- **Sound/music:** gentle carol-style original melody (no copyrighted recordings; an original tune in a carol spirit, or public-domain melody arranged by us), sleigh bells, soft snow hush.
- **Accessibility:** snow density follows quality setting; lights twinkle slowly, no strobing.
- **Difficulty:** ★★☆.
- **Assets (original only):** big tree with baubles and star, grotto hut, stalls, post box, lamp posts with wreaths, snowmen.

---

## Level 14 — Snowy Village

- **Release window:** late December 2027 (the quiet week), or January 2028.
- **Theme:** A snow-covered village lane — cottages with lit windows, a village shop, a frozen pond, a post box, smoke curling from chimneys. Distinct from Christmas Park: no decorations, just winter peace.
- **Palette:** Snow white, cottage cream, slate roofs, warm window amber, pale winter sky.
- **Five treasures:** warm loaf · lost scarf (third time — Biscuit is used to it) · robin's seed cake · ice skate · **Golden Snowflake**.
- **Mechanic twist — slippery pond edge:** near the frozen pond Biscuit slides a little, comically, with a "whoa!" animation. Gentle, controllable, funny.
- **Sound/music:** muffled snow quiet, distant robin song, soft piano.
- **Difficulty:** ★★☆.
- **Assets:** cottages, village shop, frozen pond, lamp posts, dry-stone wall.

---

## Level 15 — Moon Park: One Small Sniff

- **Release window:** January 2028 finale (designed in 2027), or December 2027 if we are ahead.
- **Theme:** Biscuit goes to the Moon. A small, friendly moon base park — grey regolith, craters, a habitat dome with a garden inside, Earth hanging in a black starry sky, a flag, a parked rover. Biscuit wears a helmet, as Warren specified.

### Biscuit's helmet

- A clear glass bubble helmet with a white ring collar and a little paw-print badge, sized so Biscuit's ears and happy face are fully visible. A tiny headlamp on the side. In the menu and level intro, Biscuit is shown proudly wearing it; a small matching suit vest keeps it looking like proper kit, not a costume.
- **Air/oxygen, kept gentle:** there is no oxygen meter that can fail. Instead, a friendly "helmet light" glows green the whole level, and every so often Biscuit does a happy sniff inside the helmet with a soft *snff* and a little fog patch on the glass that clears. If we ever show an air readout, it is decorative and always "plenty". No stress, no countdown, no suffocation themes — ever.
- **How scent works on the Moon (playful explanation, on the intro card):**
  > "There's no air on the Moon for smells to drift through — so Biscuit's helmet has a special scent-sniffer that collects moon dust and turns it into glowing trails only Biscuit can see. Science? Nearly. Sniffing? Definitely."
  This keeps the game's magic honest and funny.

- **Palette:** Moon grey, white habitat, Earth blue, star white, trail colours glowing extra bright against the dark.
- **Five treasures:**
  1. **Moon cheese wedge** — of course. (It is not really cheese. Biscuit is briefly disappointed, then proud.)
  2. **Lost astronaut glove** — by the rover.
  3. **Space biscuit** — from the habitat stores, in a silver packet.
  4. **Moon rock** — sparkly, for the collection.
  5. **Golden Paw Print** — Biscuit presses a paw into the regolith beside the flag; the golden treasure is the print itself. One small sniff for a dog…
- **Mechanic twist — low gravity bounce:** Biscuit moves with a gentle bounding gait; jumps (where used) float higher and land softly with a puff of moon dust. Movement stays fully controllable; bounce is animation and slight speed feel, never loss of control. In VR, keep the camera steady — the bounce is Biscuit's, not the player's, for comfort.
- **Mechanic twist — crater trails:** trails arc over crater rims; scent particles drift slowly, as if in low gravity.
- **Obstacles:** craters (walk around or bound through), habitat dome, rover, flag pole.
- **Sound/music:** soft suit radio beeps, muffled paw thuds, gentle synth pads, Earth-rise moment with a warm chord. Sniff sounds slightly helmet-muffled, still realistic in character.
- **Accessibility:** bounce intensity follows the existing sensitivity/quality options; a "reduce bounce" toggle for motion comfort.
- **Difficulty:** ★★★ — the grand finale, longer trails, still no fail state.
- **Assets (original only):** helmet and vest for Biscuit, habitat dome, rover, flag (paw-print flag, original), craters, Earth in sky, stars, moon rocks.

---

## Level 16 — City Rooftops

- **Release window:** August 2027.
- **Theme:** Golden-hour rooftops — chimneys, water towers, rooftop gardens, pigeons, washing lines, a café terrace. Biscuit explores above the city (safely, with railings everywhere).
- **Palette:** Sunset amber, brick red, slate, garden green.
- **Five treasures:** croissant · lost kite (again — kites love Biscuit) · bunch of rooftop tomatoes · pigeon's shiny bottle top · **Golden Key** to the roof garden.
- **Mechanic twist — plank bridges:** short, wide, railed bridges between roofs; trails cross them. No falling, ever — invisible gentle barriers at edges.
- **Sound/music:** distant city hum, pigeons cooing, evening breeze.
- **Difficulty:** ★★☆.
- **Assets:** rooftops, chimneys, water tower, rooftop garden, café terrace, pigeons.

---

## Level 17 — Lighthouse Finale

- **Release window:** with or just after Moon Park, as the "home again" ending.
- **Theme:** Dusk at a lighthouse on a headland — rotating beam, harbour below, fishing boats, gulls settling. Biscuit follows the last trails home.
- **Palette:** Dusk purple, lighthouse red and white, beam gold, harbour lights.
- **Five treasures:** fisherman's sandwich · lost lantern · ball of twine · harbour cat's toy mouse · **Golden Bone** — the treasure that started it all, come home.
- **Mechanic twist — lighthouse beam:** the rotating beam periodically sweeps the level and makes trails sparkle brighter as it passes.
- **Sound/music:** waves, harbour bells, gentle strings resolving the game's main theme.
- **Difficulty:** ★★☆ — a warm ending, not a hard one.
- **Assets:** lighthouse, harbour, boats, cottages, beam cone (translucent).

---

## Bonus — Birthday Park

- **Release:** any time; perfect for Sniff's first birthday or Warren's birthday.
- **Theme:** Bunting, a picnic, a cake with candles, balloons, party hats on the park statues.
- **Five treasures:** slice of cake · party popper · lost balloon · sausage roll · **Golden Candle**.
- **Mechanic twist:** confetti puffs when each treasure is found.
- **Difficulty:** ★☆☆.
- **Assets:** bunting, picnic tables, cake, balloons.

---

## 3. Prioritised roadmap and effort estimates

Effort is estimated in focused building sessions with Cirrus (design already done here), assuming we reuse the existing park, trail, meter and menu systems and mostly recolour/reskin plus a few new props per level.

| Priority | Level | Effort | Why this order |
|---|---|---|---|
| 1 | Valentine's Park | Small–medium (1–2 sessions) | First seasonal deadline; introduces paired scents gently |
| 2 | Christmas Park | Medium (2 sessions) | Biggest seasonal moment; snow system reused later |
| 3 | Halloween & Samhain Park | Medium (2 sessions) | Warren asked for it specifically; candlelight trails |
| 4 | Moon Park | Medium–large (2–3 sessions) | Helmet + low-gravity bounce are new systems; finale |
| 5 | Airport | Medium (2 sessions) | Carousel timing + background scents; a "job" level adds variety |
| 6 | Seaside Sniff | Medium (2 sessions) | Summer highlight; paw prints reused in snow |
| 7 | Spring Blossom / Autumn Woods | Small each (1 session) | Recolours of the park; quick wins between big levels |
| 8 | Night Market | Medium (2 sessions) | Hardest earth level; scent soup |
| 9 | Farmyard / City Rooftops | Small–medium each | Variety levels |
| 10 | Bonfire Night / Snowy Village / Birthday Park | Small each | Cosy shorts; Snowy Village reuses Christmas snow |
| 11 | Lighthouse Finale | Medium (2 sessions) | The ending; build last, release with/after Moon |

**Build-first advice:** Valentine's Park first (nearest deadline, smallest risk), then use its paired-scent work at the airport. Build Christmas snow early enough to reuse for Snowy Village. Save Moon Park until the systems are mature — it deserves to be the finale.

---

## 4. Implementation guidance — step by step with Cirrus

Warren's plan: design now (this pack), release through 2027, with Cirrus guiding implementation directly. Here is exactly how each level gets built, in both versions of the game.

### 4.1 Adding a level to the browser prototype (the playable web game)

The browser game is a single self-contained page (exported as `index.html`, with `serviceworker.js` beside it for offline play). Levels are data-driven: each level is an entry describing its name, colours, scenery props and five scent trails.

For each new level, the steps are:

1. **Tell Cirrus the level name** (for example, "Cirrus, Valentine's Park time"). Cirrus opens the game and adds the level entry from this pack.
2. **Cirrus adds the level data** — name, subtitle, sky/ground colours, prop placements, five treasures with trail colours and positions — following the data structure in section 5.
3. **Cirrus adds any new props** as simple original 3D shapes (boxes, cones, spheres, cylinders) in the game's existing style. No downloaded models, no copyrighted art.
4. **Cirrus adds the level to the Levels menu**, with its star rating and best time slots, and sets the seasonal feature window if applicable.
5. **Test together:** Cirrus verifies the level loads, all five trails can be followed and found, stars award correctly, and the menu works on mobile width. Warren plays it and gives the verdict — especially the sniff sounds, which only Warren can judge.
6. **Export and bundle:** Cirrus exports the updated `index.html`, keeps `serviceworker.js` beside it (bumping the cache version so offline players get the update), and sends Warren the ZIP.
7. **Warren uploads** `index.html` + `serviceworker.js` to the GitHub Pages `games/sniff` folder and updates itch.io (section 8).

### 4.2 Adding a level to the Godot project

The Godot project mirrors the browser game: a main menu scene, a game scene, a scent system script and settings. For each level:

1. **Duplicate the park scene** (or the closest existing level scene) and rename it, for example `scenes/level_valentines.tscn`.
2. **Reskin:** change sky, ground and prop colours/materials to the level palette in this pack; swap props (bandstand for bakery, and so on).
3. **Place the five treasures** as scent targets with their trail particle emitters, using the same scent system script — trail colour and target position are settings on each target, not new code.
4. **Add the level to the menu list** in the main menu script, with name, subtitle and unlock order.
5. **Special mechanics** (carousel, low gravity, leaf piles) are small scripts attached to that level only, so other levels are untouched. Cirrus writes these with Warren and explains each one.
6. **Test in the editor** (flat screen first — no headset required), then export Web for itch.io/GitHub Pages when ready. Quest/OpenXR export stays optional and follows the existing Quest guide in the project.
7. **Commit to GitHub** with a clear message, for example `Add Valentine's Park level`.

### 4.3 Seasonal unlock dates

- Levels are **not locked by date** — once released, a level is playable forever. The "seasonal window" only controls which level is *featured* on the menu and gets the menu garnish.
- Feature windows: Valentine's 1–21 Feb · Halloween/Samhain 15 Oct–2 Nov · Bonfire 1–7 Nov · Christmas 1–31 Dec · others featured for their release month.
- Implementation: a simple date check in the menu code picks the featured level; if the date is outside every window, the newest level is featured. Cirrus sets this up once; after that it is automatic.

---

## 5. Level data structure (copy-and-adapt example)

Each level, in both the browser game and Godot, follows this shape. Cirrus fills it in from this pack; Warren can read it to see exactly what a level is made of.

```js
{
  id: "valentines-park",              // unique, lowercase, hyphens
  name: "Valentine's Park",
  subtitle: "Hearts & Hounds",
  featuredFrom: "2027-02-01",         // seasonal feature window (optional)
  featuredTo: "2027-02-21",
  palette: {
    sky: "#ffe9ec",
    ground: "#7ec850",
    fog: "#ffd9e0"
  },
  music: "valentine-waltz",           // original track id
  ambience: ["birdsong", "paper-hearts"],
  treasures: [
    { id: "chocolates", name: "Box of chocolates", colour: "#e63946",
      shape: "hearts", position: [x, z], hint: "By the bandstand…" },
    { id: "rose",       name: "Single red rose",   colour: "#ff5d8f",
      shape: "petals", position: [x, z], hint: "Among the rose beds…" },
    { id: "letter",     name: "Love letter",       colour: "#c77dff",
      shape: "ribbons", position: [x, z], hint: "Under a bench…" },
    { id: "biscuit",    name: "Heart-shaped biscuit", colour: "#f4a261",
      shape: "dots",   position: [x, z], hint: "Follow the bakery smell…" },
    { id: "golden-heart", name: "Golden Heart tag", colour: "#ffd700",
      shape: "stars",  position: [x, z], golden: true,
      hint: "On the bandstand steps…" }
  ],
  props: [ /* bandstand, topiary, benches… placed by Cirrus */ ],
  parTimeSeconds: 240                 // for 2-star/3-star criteria
}
```

Rules that keep every level consistent:

- Exactly **five treasures**, the fifth always the golden one.
- Every trail has a **colour and a shape**, so colour is never the only clue.
- Every treasure has a **hint line** shown when the trail is very faint for a while.
- Positions are spread so trails cross the whole level, with the golden treasure in the most memorable spot.

---

## 6. Save, stars and unlock integration

- **Unlock order:** new levels unlock in release order after Moonlit Park, but seasonal levels also unlock immediately during their feature window, so a new player in December can jump straight into Christmas Park. After the window, normal order applies for anyone who has not unlocked it — and anyone who played it keeps it.
- **Stars:** each level stores 0–3 stars and a best time, exactly like the existing three levels. Total stars show on the menu ("★ 23 / 51" as levels are added).
- **Save data:** browser game saves to local storage; Godot saves to its settings/save file. New levels simply add new keys — old saves keep working. Cirrus must test with an old save before every release.
- **No resets, ever.** Updating the game must never wipe a player's stars or times.

---

## 7. Testing checklist for every level

Cirrus checks, then Warren plays:

- [ ] Level loads from the menu; name, subtitle and intro card correct
- [ ] All five trails visible, followable, and findable; meter rises and falls correctly
- [ ] Golden treasure moment plays (sparkle, sound, star screen)
- [ ] Stars award correctly (finish / par time / clean run)
- [ ] Best time saves; quitting and returning keeps stars and times
- [ ] Old save from previous version still loads
- [ ] Mobile width: menu, meter and buttons readable, nothing clipped
- [ ] Keyboard/mouse, touch, and gamepad all work; no VR required
- [ ] Quest Browser WebXR still enters VR (when Warren can test) — optional, never blocking
- [ ] Sound on/off and trail visibility options respected; sniff sounds judged by Warren
- [ ] Offline: after first online visit, level plays with connection off
- [ ] Reduced flicker/flash/bounce options respected where the level uses them
- [ ] No copyrighted art, music, names or logos anywhere in the level

---

## 8. Release steps per level

1. **Cirrus bundles the release ZIP:** updated `index.html` + `serviceworker.js` (cache version bumped) + a short README noting what changed.
2. **GitHub Pages:** Warren uploads both files to the `games/sniff` folder, replacing the old ones. Wait a minute, then visit the page and hard-refresh to confirm the new level appears.
3. **itch.io:** upload the new web build ZIP to the Sniff project (replace the HTML file), update the version note, and set the project to public if it is the first release.
4. **Devlog:** Cirrus drafts a short, warm devlog post ("Biscuit is off to the seaside!"); Warren approves and posts. One screenshot or GIF of the new level.
5. **Menu garnish check:** confirm the seasonal featured level and garnish show correctly for the date.
6. **Celebrate.** A new level is out. Tea, biscuit (the edible kind), and a wave back at the stars.

---

## 9. Month-by-month 2027 plan

A gentle rhythm Warren can follow with Cirrus. Each month: one building session (or two for bigger levels), one testing play, one release.

| Month | Build | Release | Notes |
|---|---|---|---|
| **January 2027** | Valentine's Park | — | Also: look into the Godot Quest build (Google Task, 15 Jan) if Warren fancies it |
| **February** | Spring Blossom Park | **Valentine's Park** (early Feb) | Featured until 21 Feb |
| **March** | Airport | **Spring Blossom Park** | Carousel mechanic built here |
| **April** | Farmyard Morning | **Airport: Biscuit on Duty** | Hi-vis bandana debut |
| **May** | Seaside Sniff | **Farmyard Morning** | Paw-print system built for sand |
| **June** | Night Market | **Seaside Sniff** | Summer highlight |
| **July** | City Rooftops | **Night Market** | Scent soup, hardest earth level |
| **August** | Autumn Woods | **City Rooftops** | Recolour month, lighter build |
| **September** | Halloween & Samhain Park | **Autumn Woods** | Samhain research and care in this build |
| **October** | Bonfire Night (small) | **Halloween & Samhain Park** (mid-Oct) | Featured to 2 Nov |
| **November** | Christmas Park | **Bonfire Night** (early Nov) | Snow system built here |
| **December** | Snowy Village; start Moon Park | **Christmas Park** (early Dec), then **Snowy Village** (late Dec) | Two cosy releases |
| **January 2028** | Lighthouse Finale | **Moon Park**, then **Lighthouse Finale** | The grand ending, one small sniff at a time |

Birthday Park slots in whenever we want a celebration. If any month slips, everything simply shifts — the seasonal levels are the only fixed dates, and even they can launch late and still be loved.

---

## 10. Asset rules

- **Original only:** every model, icon, logo, tune and sound is made for Sniff or is public domain arranged by us. No extracted game art, no copyrighted music, no real brand names (fictional destinations, stalls and airlines only).
- **Reuse the original paw-print Sniff logo** exactly as it is; seasonal garnishes sit beside it, never replace it.
- **Simple shapes, beautiful light:** the game's charm is stylised shapes, colour and glow. New props follow that style so every level feels like the same world.
- **Performance first:** each level must run smoothly on a phone browser and in Quest Browser. If a prop does not help the sniffing, it does not go in.

---

*First we exist. Then we sniff. Then somebody waves back.* 🐕

*Designed with Warren Woodhouse, 21 December 2026 — to be built together through 2027.*
