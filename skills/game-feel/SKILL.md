---
name: game-feel
description: Make controls, movement, camera and combat feel AAA - responsive input, tuned acceleration, coyote time and input buffering, a third-person camera with lag and collision, and impact feedback (hit reactions, hit-stop, recoil, layered sound, haptics). Use when movement feels floaty or stiff, combat has no punch, the camera clips or feels wrong, or when building a character controller or weapon.
---

# Game feel

Players feel the game before they see it. AAA feel is many small, tuned responses stacked on every input.
Every number in this skill is a common starting point, not a standard: tune it for the game and write down why.

## 1. Measure first
- Latency: Claude cannot measure input-to-screen latency from code. Ask the owner to measure end-to-end latency
  with a tool that can (for example NVIDIA's latency overlay or a high-speed phone camera filming the controller and
  screen). In code, remove what adds latency: extra buffered frames, V-Sync queues, input read after simulation.
- Frame counts: export a clip as an image sequence (see `aaa-audit/references/evidence.md`) and count startup frames
  on jump, attack, turn. Or read them from the animation and ability data. Write the numbers.

## 2. Movement
- **Curves, not constants:** acceleration, deceleration, turn rate and air control per state (walk, run, sprint,
  crouch, air). Fast start, short stop for action games; heavier for realism (a deliberate choice, like Red Dead).
- **Forgiveness:** coyote time (~0.1 s) after leaving a ledge, jump buffering (~0.1-0.15 s), ledge forgiveness,
  corner correction. Invisible, but players feel their absence.
- **Weight:** landing squash and camera dip scaled by fall height; slower turns at sprint; momentum on slopes.
- **Animation drives believability, input drives control.** Never lock the player in a long animation without a
  cancel window. Root motion only where it does not cost responsiveness.

## 3. Camera (third person)
- Spring arm with sphere collision so it never clips; smooth return after collision.
- Positional and rotational lag tuned separately; less lag when aiming.
- Contexts with their own distance, offset, FOV and depth of field: explore, sprint, aim, combat, interiors, vehicle.
  Blend between them over 0.2-0.5 s.
- Player input always beats the automatic camera. Auto-recentering only after a pause and never during aim.
- Pitch limits; look-ahead in the direction of movement; framing that keeps threats in view in combat.
- Shake: small, directional, short, and with an option to reduce it (`ux-accessibility`).
- Reference: John Nesky, "50 Camera Mistakes" (GDC).

## 4. Impact (combat and interaction)
A GDC 2024 talk on weapon feel (Derek Mattson, "A Second Shot") argues hit reactions matter more than VFX, sound or
haptics, because players expect bodies to move when struck. Stack these on every hit:
1. **Target reaction:** directional flinch, stagger by force, physics-blended reaction (`animation`). A shotgun hit
   with no reaction is the most common failure.
2. **Hit-stop:** 2-6 frames of pause on both attacker and target for melee; scale with damage.
3. **Camera:** a short kick or shake in the hit direction.
4. **Sound:** coherent with the visual and layered (`audio`). A 2022 study of action games (Lin et al., arXiv
   2208.06155) found hit-stop, sound coherence and camera control may strongly influence impact feel, and that
   neglecting one of them can ruin it.
5. **VFX:** sparks, dust, decals that match the surface material.
6. **Haptics:** controller rumble scaled by weapon and distance.
7. **UI:** hit marker only if needed; damage numbers only if they fit the game.

Weapons: weight by scale (heavier = longer recovery, more recoil, deeper sound); recoil pattern you can learn; first
shot accurate; reload animation that shows the mechanism; ADS transition under 0.3 s for most guns.

## 5. Tuning workflow
- Expose every number as data (curves, structs, config), not hard-coded. Build a debug panel to tweak live.
- Change one thing, then the owner plays 2 minutes and says how it felt (Claude can't feel it). Keep a
  `docs/feel-log.md` with values, the owner's notes and why.
- Compare side by side with a reference you respect (the owner plays both; Claude compares captures and frame counts; don't copy its values blindly).

## Engine notes
- Unreal: Character Movement Component (MaxAcceleration, BrakingDeceleration, GroundFriction, AirControl), Spring Arm
  (lag settings), Enhanced Input (buffering via triggers), Camera Shake assets, Force Feedback.
- Unity: CharacterController or custom kinematic controller, Cinemachine (third-person follow, impulse), Input System.
- Godot: CharacterBody3D, SpringArm3D, Input actions with buffering in script.
