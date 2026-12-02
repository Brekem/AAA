# Benchmarks: what the reference games do, and what to borrow

Borrow techniques and standards. Never copy content: characters, maps, names, story, music, UI layout or a game's
recognizable look. Claims below come from developer talks and press coverage; the sources are at the end. Treat
press analysis of unreleased footage as secondary.

## Arc Raiders (Embark Studios, 2025)
What makes it read as AAA:
- **Enemies that move physically.** The large robots walk, climb and recover with physics-based locomotion trained
  offline with reinforcement learning, not canned animation clips (GDC 2026, "Learning to Move"). A Japanese report
  of the talk (read in translation, so approximate) says motion capture was ruled out for a giant multi-legged
  machine. They do not learn from players live; designers tune them between updates.
- **Sound as gameplay.** Field recordings treated naturalistically; every machine type has its own sound pattern;
  even the backpack sounds different when full. Players read danger by ear, and making noise has a cost. Several
  reviews singled out the sound design as a highlight.
- **Performance discipline.** Epic's developer interview highlights the team's use of profiling tools to keep
  performance budgets in check.
- **Online at scale.** It is a multiplayer extraction game; server stability and netcode are part of its quality
  (see `multiplayer`).
- **The weak spot reviewers named:** AI-generated raider voice lines that sounded robotic. One weak element was
  called out in an otherwise praised game: the floor matters.
Borrow: give each enemy type a distinct silhouette, movement and sound signature; make audio carry information;
let physics drive at least part of enemy motion; profile every week.

## Red Dead Redemption 2 (Rockstar, 2018)
What makes it read as AAA:
- **Physics-driven reactions.** Rockstar's evolved Euphoria system blends animation with physics so hits, falls and
  collisions look different every time (a rider grabbing the saddle while falling).
- **NPCs with routines.** Schedules, ambient chores, varied reactions to the player; the world "exists without the
  player" (art director Joshua Bass).
- **Environmental storytelling.** Almost every location tells its own small story; interiors are detailed; snow and
  mud deform.
- **Deliberate pacing.** Slow, weighty animation for realism. Critics note the cost: rigid mission design and slow
  controls. AAA is a set of choices, not a checklist.
- **Lesson from development:** in a GamesBeat interview, Rockstar's Rob Nelson described an early procedural,
  emergent design for a Red Dead game that was dropped because "it just didn't work" (the article doesn't make clear
  which Red Dead). Authored content plus systems beat systems alone.
Borrow: active ragdoll / physical hit reactions, NPC schedules, a story in every space, weather and ground that
respond to the player.

## Grand Theft Auto VI (Rockstar, released November 19, 2026 on PS5 and Xbox Series; PC later)
Launch reviews were near-unanimous in praise of the open world and characters. The technical points below come from
Digital Foundry and press analysis of the pre-release trailers; check them against launch-build analysis before
quoting them as facts about the shipped game.
What analysts pointed at:
- **Lighting and materials.** Ray-traced lighting and reflections, believable glass, skin and hair; small details such
  as sunlit water droplets (Digital Foundry).
- **Density.** Crowds with individual paths and short conversations; a dedicated NPC team and, per reports, over
  600,000 animations, about twice Red Dead Redemption 2.
- **Systemic physics.** Water that ripples around NPCs, suspension reacting to dirt and puddles, cloth and body
  deformation.
- **Honest tradeoff.** Before launch Rockstar said it targets 30 fps on consoles: fidelity over frame rate. Decide
  your own tradeoff on purpose and say it.
Borrow: lighting quality first, reactive crowds, small physical details that sell the world.

## What all three share
1. Consistency: no area far below the rest.
2. Reaction: the world, enemies and sound respond to what the player does.
3. Specific identity: every enemy, place and sound is designed, not default.
4. Iteration on feel for years; a vertical slice that proves the bar before content scales.

## Sources
- GDC 2026, "Learning to Move: Physics-Based Enemy Locomotion in ARC Raiders": https://schedule.gdconf.com/session/learning-to-move-physics-based-enemy-locomotion-in-arc-raiders/917319
- PC Gamer, Arc Raiders machines aren't learning from players: https://www.pcgamer.com/games/third-person-shooter/congrats-you-played-yourself-arc-raiders-machines-arent-actually-learning-thats-just-the-way-we-author-them/
- Embark, "The Soundscapes of ARC Raiders": https://arcraiders.com/news/soundscapes-blog
- Unreal Engine, Embark developer interview: https://www.unrealengine.com/en-US/developer-interviews/embark-studios-build-the-award-winning-arc-raiders-with-unreal-engine
- ESPN Arc Raiders review: https://africa.espn.com/gaming/story/_/id/46883945/arc-raiders-review
- Wccftech, Rockstar on Euphoria in RDR2: https://wccftech.com/rockstar-euphoria-evolved-rdr2/
- GamesBeat, RDR2 design interview: https://gamesbeat.com/red-dead-redemption-a-deep-dive-into-rockstars-game-design/2
- Tampere PlayLab, RDR2 open world: https://blogs.tuni.fi/playlab/features/an-open-world-is-not-merely-a-setting-it-needs-to-engage-just-like-in-red-dead-redemption-2/
- Kotaku, RDR2 NPC critique: https://kotaku.com/red-dead-redemption-2s-puppet-like-npcs-make-its-world-1830081078
- TechRadar, GTA VI NPC team and 600,000 animations: https://techradar.com/gaming/rockstar-reveals-it-built-a-gta-6-team-that-focused-solely-on-creating-more-realistic-npcs-with-over-600-000-animations-twice-as-many-as-red-dead-redemption-2-had
- Al Jazeera, GTA VI launch and reviews: https://www.aljazeera.com/news/2026/11/19/grand-theft-auto-vi-launches-to-rave-reviews-after-13-year-wait
- VGC, Rockstar confirms GTA VI runs at 30 fps on consoles: https://www.videogameschronicle.com/news/gta-6-is-confirmed-to-be-30-frames-per-second-at-launch-no-performance-mode-at-launch/
- Digital Foundry analysis via Notebookcheck: https://www.notebookcheck.net/GTA-6-launch-trailer-analysis-praises-performance-boost-denying-PS5-resolution-downgrade.1426190.0.html
- Unity glossary, AAA games: https://unity.com/glossary/aaa-games
- Derek Mattson, "A Second Shot", GDC 2024 notes: https://media.gdcvault.com/gdc2024/Slides/GDC+slide+presentations/Mattson_Derek_ASecondShot_Notes.pdf
- Lin et al., "What Features Influence Impact Feel?", arXiv 2208.06155: https://arxiv.org/abs/2208.06155
- PlayStation, The Last of Us Part II accessibility: https://www.playstation.com/en-us/games/the-last-of-us-part-ii/accessibility/
- Unreal Engine, third-person camera: https://www.unrealengine.com/tech-blog/six-ingredients-for-a-dynamic-third-person-camera
