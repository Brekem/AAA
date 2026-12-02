# AAA

A Claude Code plugin that makes Claude build games at **AAA quality, or as close as your team can get**. It turns
what makes games like Arc Raiders, Red Dead Redemption 2 and GTA VI feel premium into skills Claude follows while it
designs, codes and reviews your game.

AAA is not an official rating: it means a high, **consistent** quality bar. Budget buys scale; it doesn't buy quality.
A small team can feel AAA inside a small scope. This plugin measures the bar, finds the weakest pillar, and raises it.

> Learns from techniques, never copies content. The plugin will not recreate another game's characters, maps, story,
> music or look.

[Leer en español](README.es.md)

## What's inside

| Skill | What it does |
|-------|--------------|
| `aaa-audit` | Scores 13 pillars 0-5 (N/A where the genre doesn't apply), finds the floor in the first 10 minutes, ranks the gaps |
| `production-bar` | Pillars, core loop and economy, bibles, budgets, greybox, vertical slice, milestones, scope cuts |
| `multiplayer` | Server authority, prediction, lag compensation, relevancy, matchmaking, anti-cheat, load tests |
| `game-feel` | Input latency, movement curves, coyote time, camera, hit reactions, hit-stop, recoil |
| `animation` | Motion matching, IK, additive layers, physics hit reactions, learned creature locomotion |
| `enemy-ai` | Perception, readable states, telegraphs, group roles, unstuck logic |
| `living-world` | NPC schedules, reactions to the player, systemic physics, environmental storytelling |
| `visual-fidelity` | Art bible, lighting and GI, materials, grading, consistency, LOD and streaming |
| `audio` | Layered SFX, sound as information, occlusion, dynamic music, mix, voice |
| `cinematics` | Shot language, performance, seamless transitions, reactive dialogue |
| `ux-accessibility` | World-consistent UI, onboarding, 60+-option accessibility baseline with presets |
| `performance` | Frame budgets, 1% lows, shader and traversal stutter, upscalers, benchmarks |
| `features-researcher` | Searches the web for new features, what players ask for and what nobody has done; suggests as many as are worth it (no fixed number) with sources, fit, cost and risk |
| `polish` | Interaction completeness, seams, save robustness, bug triage, playtests |

Agent: `aaa-critic`, a demanding fresh-eyes reviewer.
Command: `/build-aaa [focus]` runs the whole loop: audit, plan, fix the biggest gap, verify, update the scorecard.
Each skill can be called directly, e.g. `/aaa:game-feel` or `/aaa:performance 60 fps 1440p`.

## Install (Claude Code)

```
/plugin marketplace add Brekem/AAA
/plugin install aaa@aaa
```

## How it works
1. `production-bar` writes the pillars, scope and budgets into `docs/`.
2. `aaa-audit` scores the build and saves `docs/quality-bar.md`.
3. Claude fixes the lowest pillar first with the matching skill, measuring before and after.
4. `aaa-critic` reviews the result; the scorecard is updated.

## Honest limits
- Claude can write the systems (controllers, cameras, AI, animation graphs, physics, lighting, audio logic, netcode,
  UI, optimization) and drive engine tools.
- Claude **cannot play your game, feel the controls, hear the mix or watch video live.** It judges from screenshots,
  clips exported as frames, profiler logs and your playtest notes (`skills/aaa-audit/references/evidence.md`). You
  are part of the loop.
- It cannot motion-capture actors, record voice performances or paint hero art. The skills say where human or licensed
  work is needed, and that shipped AI-generated content must be disclosed under store rules.
- Numbers in the skills (latency, hit-stop frames, coyote time) are common starting points, not standards.
- The plugin itself is new: it has passed structural checks, not yet a full production.

## Testing the plugin
`pwsh tools/validate.ps1` (or Windows PowerShell) checks manifests, frontmatter, names and referenced files. GitHub
Actions runs it on every push.

## Sources
See `skills/aaa-audit/references/case-studies.md`.

## License
MIT
