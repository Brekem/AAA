---
description: Run the full AAA pass on this game - audit, plan, then fix the biggest gap first and verify it.
argument-hint: "[focus, e.g. combat, first 10 minutes, vertical slice; empty = whole game]"
---

Take this game toward AAA quality. Focus: $ARGUMENTS (the whole game if empty).

1. If there is no `docs/quality-bar.md`, look for pillars and a plan the project already has (design docs, a plan,
   CLAUDE.md) and build on them; only if none exist, use the `production-bar` skill to write the pillars, scope line and budgets
   with the owner first.
2. Run the `aaa-audit` skill on the focus area and save the scorecard to `docs/quality-bar.md`.
3. Show the top five gaps and the plan. Start on gap one with the skill that fixes it; change one thing at a time and
   keep evidence before and after (captures, frame sequences, profiler logs, the owner's playtest notes; see
   `aaa-audit/references/evidence.md`). When a change can only be judged by playing, ask the owner to play and report.
4. When a gap is fixed, ask the `aaa-critic` agent for a fresh-eyes pass on the new evidence.
5. Update the scorecard. Report what moved, what didn't, and what is out of reach for the team's scope.

Never claim the game "is AAA". Say which pillars moved and where the game sits now.
