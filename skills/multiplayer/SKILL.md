---
name: multiplayer
description: Bring online play to AAA standard - server-authoritative architecture, client prediction and reconciliation, lag compensation for hits, interpolation, bandwidth and relevancy, matchmaking, disconnects and reconnects, anti-cheat basics, and load testing before launch. Use when building or fixing multiplayer, co-op, PvP or extraction games, or when players report rubber-banding, hits not registering, desync or server problems.
---

# Multiplayer

In an online game, the netcode *is* the game feel. Rubber-banding or a shot that hit on screen but didn't count reads
as broken no matter how good the art is.

## 1. Architecture
- **Server-authoritative** for anything competitive: the server owns positions, health, inventory, loot. Clients
  send inputs, not results. Never trust the client.
- Dedicated servers for PvP and extraction games; listen servers or relays can work for small co-op.
- Decide the tick rate from the game's needs and budget (faster shooters need more), then hold it stable under load.

## 2. Making it feel local
- **Client-side prediction** of the local player's movement and actions, with **reconciliation** when the server
  disagrees (replay unacknowledged inputs; smooth small corrections, snap only large ones).
- **Interpolation** of remote players with a small buffer; extrapolation only briefly.
- **Lag compensation** for hits: the server rewinds targets to what the shooter saw, within a capped window, so hits
  feel fair to the shooter without punishing the target too much. Tune the cap.
- Predict cosmetic feedback (muzzle flash, sound, hit marker) immediately; confirm damage from the server.

## 3. Bandwidth and relevancy
- Replicate only what each client needs: relevancy by distance and line of sight, priority by importance, lower
  update rates far away. Quantize and delta-compress state.
- Budget bytes per client per second and measure it.

## 4. Sessions
- Matchmaking with clear wait times and backfill; parties stay together.
- Disconnects: hold the player's state briefly and allow reconnect; host migration or graceful end for co-op.
- Show connection quality (ping, packet loss) when it matters, not all the time.

## 5. Cheating and trust
- Server validation of movement speed, fire rate, line of sight, inventory changes.
- Never send information a client shouldn't know (enemy positions behind walls) when it can be avoided.
- Use an established anti-cheat product for PvP; don't write your own kernel driver.

## 6. Testing
- Network emulation in every playtest: latency (50, 100, 200 ms), jitter and packet loss (1-5%). Most bugs only show
  under bad conditions.
- Bots for load tests; soak tests for server memory leaks; a load test at expected launch concurrency plus margin.
- Server metrics: tick time, players per server, crash rate, matchmaking time. Alert on them.

## Engine notes
- Unreal: replication with server RPCs, Character Movement's built-in prediction, Network Prediction or Mover plugins,
  Iris replication, Network Profiler, net emulation console settings.
- Unity: Netcode for GameObjects or Netcode for Entities (prediction built in), or third-party frameworks; Multiplayer
  Tools for profiling.
- Godot: high-level multiplayer API (MultiplayerSynchronizer, MultiplayerSpawner); prediction and lag compensation are
  custom code.

## Honest limits
Claude can design and write netcode, server validation, bots and test harnesses. Real behavior under load needs real
servers, real networks and real players; budget for hosting and a public test before launch.
