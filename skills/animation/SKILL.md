---
name: animation
description: Bring character animation to AAA level - motion matching or dense locomotion state machines, starts/stops/pivots, foot and hand IK, additive layers, physics-blended hit reactions and active ragdoll (the Euphoria approach), contextual interactions and facial animation. Use when characters slide, snap, float, look robotic, or when building locomotion, combat animation, NPC animation or ragdolls.
---

# Animation

AAA characters never visibly cheat: feet plant, hands reach the thing they touch, bodies react to force, and no two
falls look the same.

## 1. Locomotion
- **Motion matching** (Unreal 5.4+ Pose Search; in Unity a third-party asset or custom code, since Unity has no
  built-in system; in Godot custom code) picks the best pose from a database
  several times a second, so transitions come from data. It needs a well-covered dataset: dance cards with starts,
  stops, pivots, circles, speed changes, on flat and slopes. It only plays what it has; layer additives for anything
  else (aim, carrying).
- **Without mocap or motion matching:** a state machine with explicit start, loop, stop, 90/180 turn and pivot
  animations, distance matching (play stops by distance to the stop point) and stride warping. Better than a single
  blend space.
- Kill foot sliding: match playback rate to capsule speed; stride and orientation warping.

## 2. IK and contact
- Foot IK with ground trace: pelvis drop on slopes and stairs, foot rotation to the surface normal.
- Hand IK for weapons (off hand on the grip), doors, ladders, ledges, vehicles. Interactions align the character to
  a marker before playing (motion warping).
- Look-at IK for head and eyes toward points of interest and speakers.

## 3. Layers
- Additive breathing, fatigue, injury and weapon sway on top of locomotion.
- Upper/lower body split for aiming and reloading while moving.
- Per-state overlays (cold, wet, injured, carrying) make the same locomotion read differently.

## 4. Physical reactions (the Red Dead approach)
- Blend animation with physics: **physical animation / powered ragdoll** keeps the pose but lets bodies respond to
  hits, pushes and collisions. Directional hit reactions by bone and force; stumble and balance recovery; full ragdoll
  only past a threshold, then **get-up** animations that start from the ragdoll pose.
- Reactions vary with force, location and state, so repeated hits never look identical.
- Unreal: Physical Animation Component, Physics Control; Unity: ConfigurableJoint ragdoll with target rotations or
  PuppetMaster-style setups; Godot: PhysicalBoneSimulator3D.

## 5. Learned locomotion for creatures (the Arc Raiders approach)
For large or many-legged creatures that can't be motion-captured, physics-based locomotion trained offline with
reinforcement learning can make them walk, climb and recover believably. It is a research-heavy path; a cheaper
version is procedural legs (IK foot targets stepped by gait rules) plus a physics body with springs. Either way the
creature must react to terrain and damage.

## 6. Faces and NPCs
- Facial rig with blend shapes or bones; lip sync from audio (phoneme or ML-based) with hand-tuned key moments.
- Blinks, saccades, micro-expressions on idle. Dead eyes are the fastest way to look cheap.
- NPC variety: several idles, ambient actions (smoke, sit, lean, work) with entry and exit animations.

## 7. Checklist before calling it done
- Record each move from 3 angles; step frame by frame. No sliding, popping, intersecting, or T-pose frames.
- Every interaction has an aligned animation. Every state change has a transition.
- Animation budget: LOD for animation (update rate by distance), skip off-screen bone updates.

## Honest limits
Claude can set up rigs, graphs, IK, physics and procedural systems in code and engine assets. Claude cannot capture
motion. For final-quality human motion, use mocap libraries with a license, a mocap session, or hand-keyed work by
animators, and say which assets are placeholders.
