# Changelog

## 0.3.1 (2026-12-02)
Devil's-advocate round over all 14 skills, plus a review by the `critico` agent:
- `features-researcher`: reads the scorecard first and flags a weak floor; respects feature freeze (alpha/beta ideas
  go to the next version); novelty is "new as far as these searches show", never "nobody has ever done it"; no padding
  to hit the "two new" target; new "Reaches the bar?" field and a concrete example.
- `aaa-critic`: no longer claims to have played the benchmarks; judges feel only from evidence.md material.
- `/build-aaa`: builds on the project's existing pillars or plan before writing new ones.
- `game-feel`: side-by-side comparison says who plays (the owner) and what Claude compares.
- GTA VI 30 fps console target now has a source (VGC); manifests mention feature research.
- Kept as is (checked): GTA VI 30 fps statement, TLOU Part II 60+ options, the other skills. Still open: "several
  reviews" on Arc Raiders' sound and voices rests on one cited review.

## 0.3.0
- New `features-researcher` skill: researches new features on the web (recent games, player wishes, new tech,
  what nobody has shipped) and suggests them with sources, fit, cost and risk.

## 0.2.0
- New `multiplayer` skill; 13th pillar (online, N/A for single-player); core loop and economy in `production-bar`;
  localization in `ux-accessibility`; platform certification in `polish`.
- Honest evidence: new `aaa-audit/references/evidence.md`. Claude no longer claims to play the game, feel controls or
  measure latency; it works from captures, frame sequences, logs and the owner's notes.
- Pillars can be N/A by genre; anchors are adapted per genre.
- Accuracy fixes: GDC 2024 weapon-feel talk credited to its speaker instead of an unverified studio; impact-feel study
  quoted as "may strongly influence"; Unity motion matching no longer points to the discontinued Kinematica; loudness
  taken from the platform spec instead of a guessed range; Arc Raiders mocap detail marked as from a translated report.
- Numbers in the skills marked as starting points, not standards.
- `tools/validate.ps1` and a CI workflow.
- GTA VI updated as released (November 19, 2026); trailer-based technical points marked as pre-release analysis.
- Softened claims the sources don't fully support (Arc Raiders sound "above everything", which Red Dead had the
  dropped procedural design).

## 0.1.0
- First release: 12 skills (aaa-audit, production-bar, game-feel, animation, enemy-ai, living-world, visual-fidelity,
  audio, cinematics, ux-accessibility, performance, polish), the `aaa-critic` agent and the `/build-aaa` command.
- Case studies of Arc Raiders, Red Dead Redemption 2 and GTA VI with sources.
