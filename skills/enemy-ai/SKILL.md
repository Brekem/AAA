---
name: enemy-ai
description: Design and build enemy and NPC AI that reads as AAA - perception (sight, hearing, memory), alert states the player can read, telegraphed attacks, group roles, cover and terrain use, distinct identity per enemy type, and physical movement. Use when enemies feel dumb, get stuck, all behave the same, or when designing a new enemy, boss, faction or companion.
---

# Enemy AI

Good game AI is not the smartest AI. It is AI whose decisions the player can **read, predict and outplay**, and whose
failures look like choices.

## 1. Identity per enemy type
For each type write: role (pressure, flanker, sniper, tank, swarm, scout), silhouette, movement style, sound
signature, how it telegraphs attacks, its weak point and the counter the player learns. Arc Raiders gives each machine
its own movement and sound pattern; players identify threats by ear before they see them.

## 2. Perception
- Sight cone with distance falloff, peripheral and lighting/stealth modifiers; line-of-sight traces to several bones.
- Hearing with loudness by action (sprint, shot, door, glass) and occlusion.
- Memory: last known position, investigation, search patterns, giving up after a time.
- Shared knowledge in groups with a delay (one sees, then calls it out).

## 3. Readable states
Unaware -> suspicious -> searching -> combat -> lost target. Each state change gets a sound, a voice bark or animation,
and optionally a UI indicator. The player should always know why an enemy noticed them.

## 4. Behavior architecture
- Behavior trees or state trees for structure; utility scoring for choices (which cover, which target, when to
  retreat); EQS-style queries for positions (cover, flank, high ground).
- Group coordinator: limits how many attack at once (attack tokens), assigns flankers, avoids everyone shooting from
  the same spot.
- Telegraph every attack with animation and sound (0.3-1 s for strong attacks); give recovery windows.
- Difficulty through decisions and timing (aggression, accuracy over time, token count), never through hidden health
  inflation alone.

## 5. Movement
- Navmesh with links for jumps, climbs, doors; dynamic obstacles; avoidance (RVO/detour crowd).
- Unstuck logic and logging: track agents that don't progress and log where. Stuck AI is a top immersion breaker.
- Physical movement for creatures and machines (see `animation`, sections 4 and 5).
- They use the level: cover, vantage points, retreat paths that designers mark.

## 6. Debugging and tuning
- Debug draw for perception cones, current state, chosen target and position scores.
- Record playtests; count deaths per enemy type and why. Tune from data.
- Every enemy reacts to being hit (`game-feel` impact list) and dies in a way that fits its body.

## Engine notes
- Unreal: AI Perception, Behavior Trees or StateTree, EQS, Smart Objects, Mass for crowds, Gameplay Ability System
  for attacks.
- Unity: NavMesh, a behavior tree package or custom, ScriptableObjects for enemy data.
- Godot: NavigationAgent3D, custom behavior tree or state machine, Area3D for hearing.
