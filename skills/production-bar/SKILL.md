---
name: production-bar
description: Set up a game project the way AAA studios do before content scales - pillars, quality bar, art bible, budgets, greybox, a vertical slice that proves the bar, then milestones and scope cuts. Use when starting a new game, when asked to "make a AAA game" from scratch, when scope is out of control, or when features sit at very different quality levels.
---

# Production bar

AAA quality comes from a process: prove the bar on a small slice, then scale only what already meets it. Building the
whole game at prototype quality and "polishing later" is how games ship feeling cheap.

## 1. Pillars (one page, before any code)
- **Fantasy:** one sentence the player feels ("a hunted scavenger in a world taken by machines").
- **Three pillars** every feature must serve (e.g. "tension by sound", "physical combat", "a world that lives without
  you"). Write what each pillar rules out.
- **Reference board:** techniques from shipped games (see `aaa-audit/references/case-studies.md`), plus film,
  photography and real places. References are for standards and technique, never content to copy.
- **The scope honest line:** team size, time, engine, target hardware, frame rate. A one-person game can be AAA in
  feel inside one district, one boss, one hour. It cannot be AAA across a whole state.

## 2. Bibles and budgets
- **Art bible:** palette, shape language, materials, lighting moods, what is forbidden. See `visual-fidelity`.
- **Audio bible:** sonic identity, reference recordings, mix priorities. See `audio`.
- **Technical budget:** frame time split (game thread, render, GPU) for the target, memory, draw calls, streaming,
  triangle and texture budgets per asset class. See `performance`.
- **Feel targets:** input latency, movement speeds, jump height, camera distances, written as numbers. See
  `game-feel`.

## 3. Core loop and design
Presentation can't save a weak loop. Before art:
- Write the loop at three scales: the 30-second loop (fight, loot, move), the session loop (a raid, a mission, a
  match), and the long loop (progression, story, mastery). Say what the player wants and risks at each.
- Progression and economy on paper: what is earned, how fast, what it unlocks, where it can break (inflation,
  grinding, a dominant strategy). Simulate it in a spreadsheet or script.
- Mission and encounter variety: list the verbs and situations; no long stretch of the same thing.
- Difficulty curve and checkpoints; where the player learns, is tested, and rests.

## 4. Greybox, then first playable
- Block out spaces with simple shapes. Tune scale, sightlines, cover, traversal and pacing before art.
- First playable: the core loop works end to end with placeholder assets. Playtest it with people who aren't on the
  team: is it fun in grey? If not, art will not save it.

## 5. Vertical slice: the proof
A short section (5-15 minutes) at **final quality on every pillar**: feel, animation, AI, lighting, audio, UI,
performance on target hardware. It answers two questions: can we hit the bar, and how long does one minute of
content cost? Run `aaa-audit` on it; the spread between pillars should be at most 1 point.

## 6. Production
- Build content only with the pipeline the slice proved. Track cost per minute of content.
- Milestones: alpha (core features in), beta (content complete, bug fixing), release candidate. New features can
  still come in at any stage if they reach the bar before the build they ship in.
- **Cut, don't thin.** If a feature can't reach the bar in time, remove it. Thin features lower the whole game. This
  is about not shipping half-done features, never about not proposing new ones.
- Weekly playtest of a full build; weekly performance capture on min spec.

## 7. What Claude does on each step
- Writes the pillars doc, bibles and budgets as files in the project (`docs/`), then asks the owner to confirm.
- Builds greybox levels and the core loop with engine tools; uses placeholder assets named clearly (`PH_`).
- Keeps a `docs/quality-bar.md` with the scorecard of the latest slice and the gap list.
- Never marks a pillar done without evidence (capture, numbers, playtest notes); see
  `aaa-audit/references/evidence.md`.
- Says when the fun of the loop is unproven: only playtests with real people prove it.
