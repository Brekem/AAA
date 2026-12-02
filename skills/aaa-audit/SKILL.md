---
name: aaa-audit
description: Score a game against the AAA quality bar across thirteen pillars (feel, animation, AI, world, visuals, audio, cinematics, UX, accessibility, performance, stability, online, cohesion), find the gaps that make it read as "indie" or "unfinished", and rank them by what players notice first. Use when asked "how do I make this AAA", "why does this feel cheap", "is this ready", before a vertical slice review, or as the first step of any AAA pass. Engine- and genre-agnostic.
---

# AAA audit

AAA is not an official rating. It is the word players and press use for games with a high, *consistent* level of
production quality: everything you touch reacts, nothing breaks the illusion, and no area is visibly weaker than the
rest. Budget buys scale (600,000 animations, a whole state); it does not buy quality by itself. A small game can feel
AAA inside a small scope. This skill measures that.

## Working assumption
This plugin assumes **players judge a game by the weakest thing they meet early**: a gorgeous world with a floaty
jump reads as cheap. That is a heuristic, not a measured law, but it decides the method: raise the floor before
raising the ceiling, and cut scope before shipping something at half quality.

## Method

1. **Collect evidence Claude can read.** Claude can't play the game. Use `references/evidence.md`: screenshots from
   fixed spots, clips exported as frames, profiler logs, AI debug logs, the owner's playtest notes, and the code and
   config. Cover the first 10 minutes, one core loop, one quiet moment, and the menus. Note engine, genre, target
   hardware and team size.
2. **Pick the pillars that apply.** Score the thirteen pillars in `templates/scorecard.md` with the anchors in
   `references/pillars.md`. Mark a pillar **N/A** when the genre doesn't have it (no cinematics in a puzzle game, no
   online in a single-player game, a 2D game's "visual fidelity" is art execution, not ray tracing). Adapt anchors to
   the genre; say how.
3. **Score only with evidence.** 0 to 5; no evidence means "not checked" plus the capture that would settle it.
   Never round up. Never score a see-or-feel pillar from code alone.
4. **Find the floor.** The lowest-scoring pillar a player meets in the first 10 minutes is priority one, even if
   another pillar scores lower but shows up late.
5. **Compare to the benchmarks** in `references/case-studies.md`. Borrow techniques and standards, never content: no
   copied characters, maps, names, music, UI or recognizable look.
6. **Write the plan**: top five gaps, each with the skill that fixes it, the concrete change, how it will be measured,
   and the cost. Then start on item one without waiting (things that cost money, downloads or accounts still need
   the owner's OK).

## Report

```
# AAA audit: <game>, <date>
Scope and evidence: <captures, logs, notes, code read; platform; build>
Verdict: <prototype / indie / AA / near-AAA, and the one reason>

| Pillar | Score | Evidence (where) | Fix with |
|--------|-------|------------------|----------|

## The floor (first 10 minutes)
## Top 5 gaps, in order  (change, metric, cost, skill)
## Already at the bar (protect it)
## Scope to cut (things that can't reach the bar in time)
## Not checked (and the capture that would settle it)
```

## Rules
- Be specific: "the jump has 9 frames of startup and no landing squash (frames 0412-0421)", not "movement feels off".
- Consistency beats peaks. Lift the weakest pillar before polishing the strongest.
- Recommend cutting a feature over shipping it at half quality. That is about half-done features, not new ones: the
  audit never freezes features or tells the owner to stop adding them.
- If a `slop-audit` (handcrafted) ran too, use its findings as evidence for the matching pillars (visuals, audio, UX,
  cohesion). Keep both scales as they are; don't convert one into the other.
- Do not promise "AAA" from a single pass. Say where the game is, what moves it up one level, and what is out of reach
  for the team's size.
- Fix skills: `production-bar`, `game-feel`, `animation`, `enemy-ai`, `living-world`, `visual-fidelity`, `audio`,
  `cinematics`, `ux-accessibility`, `performance`, `polish`, `multiplayer`. To grow the game after a version is done: `features-researcher`.
