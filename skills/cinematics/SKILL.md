---
name: cinematics
description: Present story at AAA level - cutscene shot language and editing, performance (body, face, voice), seamless transitions between gameplay and cinematics, in-engine camera work, ambient and reactive dialogue, and pacing. Use when cutscenes feel stiff or like talking heads, when building dialogue systems, trailers, intros or story moments.
---

# Cinematics and narrative presentation

## 1. Shot language
- Plan each scene as a shot list: establishing, medium, close-up, reaction, insert. Cut on action and on emotion.
- Lenses: wider for space, longer for faces; respect the 180-degree rule unless breaking it on purpose.
- Vary camera movement: locked, handheld, dolly, crane. A slow push-in on every shot is a tell.
- Light each shot (cinematic lights on top of gameplay lighting); key light on the eyes.

## 2. Performance
- Body and face together; the face carries the scene in close-ups. Eye lines must hit the other character.
- Pauses, interruptions, overlapping lines and reactions from listeners make scenes feel real.
- Human actors for main characters. Claude can write scripts, direction notes and set up sequences; it cannot replace
  a performance.

## 3. Seamless transitions
- Start cutscenes from the player's current pose and position; blend the camera from gameplay to the first shot; end
  where gameplay resumes with control returning smoothly.
- Prefer in-engine sequences so costumes, damage and time of day match.
- Walk-and-talk scenes keep control in the player's hands.

## 4. Dialogue systems
- Ambient barks by context (weather, time, player state, recent events) with cooldowns and memory so lines don't
  repeat.
- Companion lines that react to what just happened.
- Subtitles with speaker names, options in `ux-accessibility`.

## 5. Pacing
- Every cutscene skippable (and pausable). Short is better; put exposition in play where possible.
- Alternate intensity: action, quiet, revelation.

## Engine notes
Unreal Sequencer and Control Rig; Unity Timeline and Cinemachine; Godot AnimationPlayer with camera tracks. Facial
animation via MetaHuman Animator, ARKit capture, or audio-driven lip sync with manual polish.
