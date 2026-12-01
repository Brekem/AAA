---
name: ux-accessibility
description: Bring UI, UX and accessibility to AAA standard - world-consistent UI, minimal contextual HUD, onboarding without text walls, fast menus, and a full options set (remapping, hold/toggle, subtitles, colorblind, motion and camera options, difficulty, presets for vision, hearing and motor needs). Use when designing menus, HUD, tutorials, settings, or when a game lacks options players expect.
---

# UX and accessibility

## 1. UI that belongs to the game
- Type, color, shape and motion from the art bible. Avoid template fonts and generic gradients.
- Diegetic or semi-diegetic where it helps (ammo on the weapon, map in hand); a HUD that appears when relevant and
  fades when not.
- One icon style; every icon readable at its smallest size on a TV at 3 m.
- Every UI action has feedback: hover, press, confirm, error, with sound.

## 2. Onboarding
- Teach by doing in a safe space; one mechanic at a time; prompts that disappear once learned.
- No unskippable tutorials for returning players; reference menu for controls.
- Signposting through level design and light before paint and arrows.

## 3. Menus
- Main menu to gameplay in as few presses as possible; "continue" first.
- Settings grouped (graphics, display, audio, controls, accessibility, gameplay) with a description and preview for
  each option. Changes apply immediately where possible; say when a restart is needed.

## 4. Accessibility baseline
The Last of Us Part II shipped 60+ accessibility options with presets for vision, hearing and motor needs. Aim for this
baseline:
- **Controls:** full remapping (keyboard, mouse, controller), hold to toggle, repeated presses to hold, sensitivity
  and inversion per axis, aim assist options, one-handed layouts where possible.
- **Vision:** text size, high-contrast mode, colorblind modes (and never color alone for information), HUD scale,
  screen reader for menus, audio cues for navigation.
- **Hearing:** subtitles on by default with size, background opacity, speaker names and colors; captions for important
  sounds with direction; visual indicators for threats.
- **Motion and comfort:** camera shake, motion blur, depth of field, FOV, head bob and film grain controls.
- **Difficulty:** several levels plus separate sliders (enemy damage, aggression, resources, puzzle hints, time
  limits); skip for puzzles or sections if it fits the game.
- **Presets:** one-tap presets for vision, hearing and motor needs that set the recommended options.
- Reference: Xbox Accessibility Guidelines and Game Accessibility Guidelines (gameaccessibilityguidelines.com).

## 5. Localization
- All player-facing text in string tables from day one; no text baked into textures; UI that survives 30-40% longer
  strings (German) and right-to-left scripts if targeted; fonts with the needed glyphs.
- Translation by native speakers of the target region, with context notes per string.

## 6. Check
Claude can verify in code and captures that every option exists, saves and applies. The owner or testers then play the
first hour with: no sound, controller only, keyboard only, a colorblind filter, the largest text. Fix everything that
blocks progress. Testing with disabled players beats any checklist.
