---
name: performance
description: Hit an AAA performance bar on target hardware - frame-time budgets, stable frame pacing and 1% lows, no shader-compilation or traversal stutter, streaming, CPU/GPU profiling, upscalers and frame generation, scalable settings and a repeatable benchmark. Use for "optimize", stutter, low FPS, hitching, before a vertical slice or release, or when choosing between fidelity and frame rate.
---

# Performance

Players feel frame pacing and hitches more than the average FPS. A beautiful game that stutters reads as unfinished.

## 1. Decide the target on purpose
Write it down: platforms, min and recommended PC specs, resolution, frame rate (30, 40, 60, 120), and whether
fidelity or frame rate wins. Before launch Rockstar said GTA VI targets 30 fps on consoles; that is a valid choice if
it is deliberate and the pacing is even.

## 2. Budget the frame
At 60 fps you have 16.6 ms. Split it: game thread, render thread, GPU, with headroom (target ~14 ms). Budget per
system (AI, animation, physics, UI, audio) and per asset class (triangles, texture memory, draw calls, materials).
Keep the budget in `docs/perf-budget.md`.

**Even first:** the target is met when the 1% low reaches it *and* stays within 20% of the average (1% low >=
0.8 x average). Only then is the leftover a visual budget, and spending it must not break either condition.
Re-measure after each visual step and stop before either condition breaks. A high average with 1% lows more than 20%
below it is a pacing problem (hitches, streaming, shaders), not headroom.

## 3. Repeatable benchmark
- A fixed camera path through the heaviest areas (dense town, combat, streaming boundaries, vehicles), same seed and
  time of day, two laps (first catches first-time hitches).
- Record average, 1% low, worst frame, and the per-thread split. Save each run with build and settings.
- Run on min spec weekly, not only on the dev machine.

## 4. Kill stutter
- **Shader compilation:** precompile or warm up pipeline states (PSO caches in Unreal, shader variant collections in
  Unity, Godot's ubershader/pipeline cache) during a loading screen with a real progress bar.
- **Streaming:** cell sizes for traversal speed, async loading, prefetching along paths, budgets for loads per frame.
- **Spawning and GC:** pool frequently spawned objects; avoid allocations per frame; tune garbage collection.
- Measure hitches with frame-time graphs, not averages.

## 5. Find the limiter
- Game thread: too many ticking objects, expensive AI or physics, animation on unseen characters. Throttle by
  distance and visibility; tick less often; move work to jobs/tasks.
- Render thread: draw calls, unique materials, too many dynamic shadow casters. Instancing, merging, HLOD.
- GPU: resolution, GI and reflections, shadows, overdraw, post-processing, foliage. Use the profiler to find the
  heaviest pass.
- Upscalers (DLSS, FSR, XeSS, TSR) move the budget. Frame generation improves smoothness, not latency: keep the base
  frame rate high enough (around 60) when it is on.

## 6. Settings players trust
Presets that scale meaningfully; every option visibly changes something; changes apply without restart where
possible; FPS cap and V-Sync that work; an FPS counter or benchmark mode.

## 7. Report
Before/after table per preset and platform: average, 1% low, worst, thread split, memory. Never claim "fixed" without
a second run showing it.

## Engine tools
Unreal Insights, stat unit/gpu, ProfileGPU, PSO caching, World Partition; Unity Profiler, Frame Debugger, Memory
Profiler; Godot profiler and visual profiler; RenderDoc, PIX, Nsight for GPU captures.
