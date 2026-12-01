---
name: living-world
description: Make a game world feel alive and reactive like the best open worlds - NPC schedules and ambient activities, reactions to the player, crowds, systemic physics (water, mud, snow, destruction, weather), environmental storytelling and the right density of things to find. Use when a world feels static, empty or like a backdrop, or when designing towns, open areas, crowds or weather.
---

# Living world

The test is the one Rockstar's art director described: the world should seem to **exist without the player**. Then it
should notice the player.

## 1. NPCs with lives
- Schedules: home, work, eat, socialize, sleep, by time of day and weather. Smart objects (bench, stall, bar, fire)
  that NPCs claim and use with entry and exit animations.
- Ambient interactions between NPCs: short conversations, greetings, arguments, trading.
- Variety: body types, clothes, voices, idle sets, walk styles. Avoid clones in the same frame.
- Level of detail for simulation: full AI near the player, simplified schedules far away, statistical off-screen.

## 2. Reaction to the player (the "it noticed me" layer)
List player actions and give each a world response: weapon drawn, running into people, crashing a vehicle, being
dirty or bloody, staring, gunfire nearby, entering private property, helping or robbing someone. Responses: look,
comment, step aside, flee, call for help, remember for a while. A few strong, varied reactions beat many generic ones.

## 3. Systemic physics
Small systems that respond everywhere sell the world more than one big scripted moment:
- Water ripples, splashes and wet surfaces; characters get wet and dry.
- Footprints and tracks in snow, mud and sand; vehicles leave ruts.
- Foliage that bends around bodies; props that topple and keep their state.
- Weather that changes lighting, sound, surfaces, NPC behavior and handling.
- Cloth and hair that react to wind and motion.
Keep state persistent where the player can come back and notice.

## 4. Environmental storytelling
- Every space answers: who lived or worked here, what happened, what is happening now. Use props, wear, light left
  on, unfinished meals, notes, damage.
- Interiors are a big part of believability; dress the ones the player can enter with the same care.
- Avoid copy-pasted rooms; vary at least the story props.

## 5. Density and pacing
- Things to find at a rhythm the player's speed supports: denser on foot, sparser by vehicle.
- Mix authored moments (encounters, vistas, landmarks) with systems. Rockstar has described dropping an early
  procedural design for a Red Dead game because it didn't work: authored content plus systems beat systems alone.
- Landmarks visible from far away for navigation; sightlines planned in greybox.
- Random encounters that fit the place and time, with cooldowns so they don't repeat.

## 6. Scale honestly
A small town that is fully alive beats a huge empty map. Pick the area the team can bring to this level and make the
rest of the world clearly out of bounds or sparse by design.

## Engine notes
- Unreal: Mass Entity for crowds, Smart Objects, ZoneGraph, World Partition, Niagara for water and weather effects.
- Unity: DOTS/ECS for crowds, NavMesh, VFX Graph.
- Godot: MultiMesh for crowds and foliage, custom schedulers, GPUParticles3D.
