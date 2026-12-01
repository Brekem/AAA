---
name: visual-fidelity
description: Raise visuals to AAA level - a single art direction, physically based materials with wear and story, designed lighting per space and time of day, global illumination and reflections, color grading, atmosphere, and LOD/streaming with no pop-in. Use when a game looks flat, default, mismatched or "like an asset flip", or when setting up lighting, materials, post-processing or an art bible.
---

# Visual fidelity

Fidelity is not polygon count. It is **one art direction executed everywhere**, lit with intent, with nothing on
screen that breaks the rules. Digital Foundry's notes on GTA VI trailers singled out shadows, glass and sunlit water
droplets, all lighting and material work: light first.

## 1. Art bible (write before making assets)
Palette per area and mood, shape language, material rules (how worn, how saturated), lighting moods, camera lenses,
what is forbidden. Put it in `docs/art-bible.md` with reference images. Every new asset is checked against it.

## 2. Lighting (biggest return)
- Light every space on purpose: a key light, fill and rim; guide the player with light; contrast between areas.
- Global illumination: Lumen, ray-traced GI, baked GI or probes depending on target hardware. Reflections from
  screen-space plus a fallback (probes or ray tracing).
- Time of day with designed keyframes (dawn, noon, golden hour, night), not just a rotating sun.
- Atmosphere: height fog, volumetric fog and light shafts, sky with real scattering, clouds that cast shadows.
- Exposure: set fixed ranges per area; avoid default auto-exposure pumping.

## 3. Materials
- Physically based (base color, roughness, metal, normal) calibrated with a reference chart; no baked lighting in
  albedo.
- Wear, dirt, edge damage, moisture, layered with masks; decals for stories (stains, cracks, posters).
- Break up tiling with macro variation, detail maps and vertex painting.
- Skin with subsurface scattering, hair with proper shading and shadows, eyes with refraction and wetness.

## 4. Post-processing and grading
Tone mapping (ACES or filmic) chosen once; a LUT per mood; restrained bloom, vignette, chromatic aberration and grain;
motion blur and depth of field with options to reduce. Defaults left untouched are a tell.

## 5. Consistency pass
Put every asset class in one lit scene (characters, props, foliage, UI on top) and check: same detail density, same
level of wear, same color logic. Mismatched assets (one realistic prop in a stylized world) break the illusion more
than low detail does. Modify or replace store assets to fit.

## 6. Geometry, LOD and streaming
- Silhouettes first; detail where the camera spends time.
- Nanite or a LOD chain with screen-size thresholds; impostors for distant trees; HLOD for far city blocks.
- Streaming cells sized for traversal speed; prefetch along paths; test fast travel and vehicles. Pop-in is visible.
- Foliage density with performance budget; Lumen and Nanite foliage can be expensive (`performance`).

## 7. Validation
Capture a set of fixed camera shots (same positions, times of day) and compare after each change. Keep them in
`docs/visual-captures/`.

## Honest limits
Claude can build lighting setups, materials, shaders, post-process and pipelines, and place and dress scenes through
engine tools. Hero assets (characters, key props) at AAA quality need artists or properly licensed assets. Generated
assets that ship must be disclosed by the store's rules.
