# PlayStation Store route

Honest summary: shipping on PlayStation is possible, but it is a
licensed-developer process, not an upload button. Nobody can submit
for you without going through Sony's programme.

## Steps

1. **Register at PlayStation Partners** (partners.playstation.net).
   You apply as a legal entity - a company, or in Europe a registered
   sole trader. A private individual with no business registration
   generally cannot join.
2. **Concept acceptance.** Submit a short project plan / pitch. A
   playable browser prototype, trailer and store-page mock-up make a
   much stronger pitch than an idea alone - which is why we build the
   web version first.
3. **Sign the GDPA** (Global Developer & Publisher Agreement) once
   approved. This unlocks DevNet, documentation and the PS5 SDK
   under NDA.
4. **Development hardware.** Sony has offered newly registered
   partners one PS5 development kit and one test kit free on loan
   (return within two years). Terms/availability change - confirm
   current terms inside the partner portal after registering. Budget
   as if you may need to buy kits if the loan offer has ended.
5. **Engine reality check.** Godot has **no official PlayStation
   export**. Console ports of Godot games go through approved
   third-party porting companies / licensed middleware under NDA.
   That is typically the biggest cost (often five figures per
   platform) and the main reason small teams launch on PC/web first.
   Unity/Unreal have official console support but still need Sony
   approval plus paid tiers for console modules.
6. **Build & certification (TRC).** Your build must pass Sony's
   Technical Requirements Checklist: controller behaviour, save data,
   trophies, network/error handling, performance, etc. Expect several
   submission rounds; each failure costs days/weeks, not fees.
7. **Age rating.** Digital releases use IARC (free, questionnaire
   based) for PEGI/ESRB etc.
8. **Store setup.** Store page assets, pricing, release date, patches
   and support are yours to run. Revenue share/terms are shown inside
   the partner programme, not published publicly.

## Suggested path for Sniff

1. Finish a polished browser/itch.io version (this scaffold -> game).
2. Build an audience (your GitHub community, City Hotspots players).
3. Register as a sole trader if needed, then PlayStation Partners
   with the playable build as the pitch.
4. Get quotes from approved Godot console porting houses before
   committing; compare with an Xbox ID@Xbox route (often friendlier
   for first console release).

Sources checked Dec 2026: PlayStation Partners programme summaries,
Sony development-hardware loan announcement (2022, terms to confirm),
Godot console-support documentation. Always re-check current terms
before signing or paying anything.
