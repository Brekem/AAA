---
name: audio
description: Build AAA game audio - a sonic identity, layered and varied SFX, sound that carries gameplay information, spatialization with distance, occlusion and reverb zones, dynamic music, a mix with priorities, and voice that sounds human. Use when a game sounds thin, flat, repetitive or generic, or when setting up audio middleware, weapons, footsteps, ambience or music.
---

# Audio

Several Arc Raiders reviews singled out its sound, and a reason is that sound **is gameplay** there: players hear
which machine is near, where, and what it's doing, and their own noise has a cost. Treat audio as a system, not a
layer added at the end.

## 1. Sonic identity
An audio bible: the world's sound (natural, industrial, alien), reference recordings, what's forbidden, mix
philosophy. Embark's rule: make the unbelievable believable by building on real, field-recorded sound, and never
let a sound pull the player out.

## 2. SFX that don't sound stock
- **Layers:** transient (attack), body, tail (environment), mechanics (handling, cloth, gear). Weapons also need
  distance layers (close, mid, far) and indoor/outdoor tails.
- **Variation:** 4-8 variations per frequent sound, randomized pitch and volume within small ranges, no repeats twice
  in a row.
- **Context:** footsteps by surface and shoe and speed; impacts by material pair; cloth and gear by movement.
- **State in sound:** a backpack that rattles more when full, breathing when tired, a weapon that clicks when empty.

## 3. Information through sound
- Each enemy type has a unique sound signature and audible state changes (idle, alerted, attacking, damaged).
- Priority: gameplay-critical sounds (threats, cues) must stay audible over music and ambience.
- The player's own noise feeds enemy hearing (`enemy-ai`) and is audible to the player.

## 4. Space
- 3D spatialization with HRTF option for headphones; distance curves per sound class.
- Occlusion and obstruction by geometry; reverb zones per space; portals between rooms.
- Ambience beds per area and time of day, plus spot emitters (birds, machinery, distant traffic).

## 5. Music
- Themes tied to characters, places and states; stems that layer by intensity (explore, tension, combat).
- Transitions on musical boundaries; silence used on purpose.
- Stingers for discoveries and key moments.

## 6. Mix
- Buses by category with ducking (dialogue ducks music, explosions duck ambience briefly).
- Pick a loudness target from the platform holder's current spec and measure it with a loudness meter over a long
  play session; don't guess a number. Dynamic range options (night mode, headphones, TV).
- Mix on target speakers and headphones; check at low volume.

## 7. Voice
Human performances for characters with lines that matter. Reviewers singled out robotic AI voice lines as Arc Raiders'
weak spot. If synthetic voice ships, disclose it under the store's rules and keep it out of the most visible roles.

## Engine notes
- Wwise or FMOD for events, RTPCs, states, switches and mixing in any engine.
- Unreal: MetaSounds, Audio Modulation, Submixes, Audio Gameplay Volumes.
- Unity: Audio Mixer with snapshots; Godot: AudioBus layout, AudioStreamRandomizer.
