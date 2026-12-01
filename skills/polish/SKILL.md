---
name: polish
description: Run the AAA polish pass - the last 10% that separates finished from almost - interaction completeness, seams and visual bugs, save robustness, crash and stability testing, bug triage by severity, telemetry and playtests. Use before a milestone, demo, vertical slice review or release, or when a game "works" but feels unfinished.
---

# Polish

AAA games feel finished because nothing is left without a response and nothing breaks the illusion. This pass hunts
the small things.

## 1. Interaction completeness
For every interaction the player can do (open, pick up, use, talk, climb, enter vehicle), check it has: an aligned
animation, a sound, a UI or haptic response, a failure state (locked door, full inventory) with its own feedback, and
a way out (cancel). Make a table; fill every empty cell.

## 2. Visual seams
Inspect every space for floating props, gaps in geometry, z-fighting, stretched textures, light leaks, missing
collision, invisible walls with no reason, pop-in. Claude can write editor checks that find some of these
automatically (actors above the ground with no support, meshes without collision, overlapping coplanar faces) and a
capture script for screenshots; the owner walks the rest with a free camera. Log each with a screenshot and location.

## 3. Robustness
- Saves: autosave at checkpoints, multiple slots, atomic writes (write temp then rename), versioned save data,
  recovery from a corrupted file. Test quitting during a save.
- Edge cases: alt-tab, controller disconnect, resolution change, low disk, language change, pausing during
  cutscenes, dying during transitions.
- Long sessions: play or soak-test for hours; watch memory growth and crashes.

## 4. Bug triage
Severity: A (crash, data loss, progress blocker), B (major feature broken, visible in normal play), C (minor,
workaround), D (cosmetic). Fix all A and B before a milestone. Keep the list in the project, not in chat.

## 5. Playtests and telemetry
- Watch new players without helping. Note where they get lost, stuck, bored or confused.
- Simple telemetry: deaths by location, time per section, quit points, settings changed. Use it to find problems,
  never to collect personal data without consent.

## 6. Platform requirements
Console platforms have certification requirements (save behavior, user accounts, suspend/resume, error messages,
trophies or achievements, age ratings). Get the current documents through the platform's developer program; they are
under NDA, so Claude works from what the owner provides, never from guesses.

## 7. Text and details
Typos, untranslated strings, placeholder names (`PH_`, `TODO`), debug text, mismatched names between UI and dialogue,
credits complete.

## 8. Done means
Run `aaa-audit` again. Polish is done for this milestone when no pillar dropped, no A/B bugs remain, and the first ten
minutes have no visible seam.
