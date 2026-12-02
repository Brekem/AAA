# The thirteen pillars and their anchors

Score 0-5. 0 = missing or broken, 1 = prototype, 2 = indie default, 3 = solid AA, 4 = near-AAA, 5 = benchmark level.
Anchors describe 2 and 4 for a 3D action game; interpolate, and translate them for other genres (a 2D platformer's
"animation" is frame timing and squash, not IK). N/A when a pillar doesn't exist in the genre. Numbers in the anchors
are common targets, not standards. Each pillar names the skill that fixes it.

## 1. Game feel and controls (`game-feel`)
- 2: input works; movement uses engine defaults; jump and turn feel floaty; camera clips; no hit feedback.
- 4: under ~100 ms input-to-photon at 60 fps; acceleration curves tuned per state; coyote time and input buffering;
  camera has lag, collision, framing per context; every hit has reaction, sound, hit-stop or camera response.

## 2. Character animation (`animation`)
- 2: idle/walk/run blend space; foot sliding; instant snaps between states; no turning animation.
- 4: motion matching or a dense state machine with start/stop/pivot; foot IK on slopes and stairs; additive layers
  (breathing, aim, injury); physics hit reactions; interactions with props line up (hands on doors, ladders).

## 3. Enemy and NPC AI (`enemy-ai`)
- 2: enemies chase and shoot; no perception model; they get stuck; all die the same way.
- 4: readable perception (sight, sound, alert states shown to the player); telegraphed attacks; roles in a group;
  they use cover and terrain; unique silhouette and sound per type; failures look like choices, not bugs.

## 4. Living world (`living-world`)
- 2: static props; NPCs stand in place or walk loops; nothing reacts to the player.
- 4: NPC schedules and ambient activities; reactions to player actions (weapon drawn, crash, weather); systemic
  interactions (water ripples, footprints, destructible props); environmental stories in most spaces.

## 5. Visual fidelity and art direction (`visual-fidelity`)
- 2: default sky and post-process; mixed asset styles; flat lighting; texture repetition; pop-in.
- 4: one art direction everywhere; physically based materials with wear; lighting designed per space and time of day;
  color grading with intent; LOD and streaming with no visible pop; no mismatched assets.

## 6. Audio (`audio`)
- 2: single-layer stock sounds; music loop; no occlusion; flat mix.
- 4: layered SFX (transient, body, tail, mechanics) with variations; distance and occlusion; sound that informs play
  (enemy position, state); dynamic music; a mix with clear priority for gameplay-critical sounds.

## 7. Cinematics and narrative presentation (`cinematics`)
- 2: talking heads; no lip sync; one camera angle; text dumps.
- 4: shot composition and cutting with intent; performance (body + face) that sells emotion; seamless transitions
  in and out of gameplay; ambient dialogue that reacts to context.

## 8. UI and UX (`ux-accessibility`)
- 2: template menus; tooltips explain everything; inconsistent icons; settings in one long list.
- 4: diegetic or world-consistent UI; minimal HUD that appears when needed; clear onboarding; fast menus; consistent
  iconography and type.

## 9. Accessibility and options (`ux-accessibility`)
- 2: volume sliders and resolution only.
- 4: remapping, hold/toggle, subtitles with size and background, colorblind modes, camera shake and motion blur
  toggles, difficulty options, presets for vision, hearing and motor needs.

## 10. Performance (`performance`)
- 2: average FPS fine on the dev machine; shader stutter on first sight; traversal hitches.
- 4: stable frame pacing at the target on min spec; 1% lows at the target and within 20% of the average (same rule
  as `performance` and handcrafted's `perf-pass`: even first, visuals only with what's left); precompiled shaders with a
  progress bar; streaming without hitches; settings that apply immediately.

## 11. Stability and polish (`polish`)
- 2: crashes in long sessions; collision holes; floating props; typos; lost saves.
- 4: hours of play without a crash; no visible seams; robust saves; every interaction has an animation, a sound and a
  UI response; a fixed bug backlog with severity.

## 12. Online and multiplayer (`multiplayer`) - N/A for single-player
- 2: peer-hosted or naive replication; rubber-banding; hits that don't register; desyncs; long matchmaking.
- 4: server-authoritative with client prediction and lag compensation; stable tick rate; graceful handling of packet
  loss and disconnects; reasonable matchmaking times; anti-cheat basics; servers that hold up at launch load.

## 13. Cohesion, core loop and scope (`production-bar`)
- 2: features at very different quality levels; the core loop isn't fun without the art; scope larger than the team.
- 4: a core loop that works in greybox; every applicable pillar within one point of the others; scope cut to what can
  reach the bar; a vertical slice that proves it.
