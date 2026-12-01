# Getting evidence Claude can actually read

Claude cannot play a game, feel controls, or watch video in real time. It can read code, config, logs, images and
text. Every judgment in this plugin has to rest on one of these:

| What you need | How to get it |
|---------------|---------------|
| Screenshots from fixed spots | Engine automation: a script that moves the camera to saved points and saves PNGs (Unreal: `HighResShot` or an editor/automation script; Unity: `ScreenCapture.CaptureScreenshot`; Godot: `get_viewport().get_texture().get_image().save_png()`). Or ask the owner. |
| Motion (animation, feel, camera) | Record a clip, then export frames: `ffmpeg -i clip.mp4 -vf fps=30 frames/%04d.png`. Read a short range of frames around the moment. |
| Frame pacing | A frame-time log from the engine profiler or a capture tool (CSV), not an FPS number. |
| Input latency | Measured by the owner with hardware or overlay tools; Claude can't measure it. |
| How it feels | The owner's or playtesters' notes. Ask specific questions ("does the jump feel late, floaty, or fine?"). |
| Sound | Claude can read audio event setups and mix settings, not hear the result. Ask the owner, or use loudness and spectrum tools that output numbers. |
| AI behavior | Debug logs of state changes and stuck agents, plus frame sequences. |

Rules:
- If the evidence for a pillar is missing, mark it "not checked" and say what capture would settle it.
- Never score a pillar from code alone when the pillar is about what players see or feel; code shows intent, not
  result.
- Keep captures in `docs/captures/<date>/` so before/after comparisons use the same shots.
