# AAA

Un plugin de Claude Code para que Claude haga juegos con **calidad AAA, o lo más cerca que tu equipo pueda llegar**.
Convierte lo que hace que juegos como Arc Raiders, Red Dead Redemption 2 y GTA VI se sientan de primera en skills que
Claude sigue mientras diseña, programa y revisa tu juego.

AAA no es una certificación oficial: significa un nivel de calidad alto y **parejo**. El presupuesto compra escala, no
calidad. Un equipo pequeño puede sentirse AAA dentro de un alcance pequeño. Este plugin mide ese nivel, encuentra el
pilar más débil y lo sube.

> Aprende de las técnicas, nunca copia contenido. El plugin no recrea personajes, mapas, historia, música ni el
> estilo visual de otro juego.

## Qué incluye

| Skill | Qué hace |
|-------|----------|
| `aaa-audit` | Puntúa 13 pilares de 0 a 5 (N/A si el género no los tiene), encuentra lo más débil de los primeros 10 minutos y ordena los huecos |
| `production-bar` | Pilares, core loop y economía, biblias, presupuestos, greybox, vertical slice, hitos y recortes |
| `multiplayer` | Servidor con autoridad, predicción, compensación de lag, relevancia, matchmaking, anti-trampas, pruebas de carga |
| `game-feel` | Latencia, curvas de movimiento, coyote time, cámara, reacciones al impacto, hit-stop, retroceso |
| `animation` | Motion matching, IK, capas aditivas, reacciones físicas, locomoción aprendida para criaturas |
| `enemy-ai` | Percepción, estados legibles, ataques anunciados, roles de grupo, evitar que se atasquen |
| `living-world` | Rutinas de NPC, reacciones al jugador, física sistémica, narrativa ambiental |
| `visual-fidelity` | Biblia de arte, iluminación y GI, materiales, gradación de color, coherencia, LOD y streaming |
| `audio` | Efectos por capas, sonido que informa, oclusión, música dinámica, mezcla, voz |
| `cinematics` | Lenguaje de planos, actuación, transiciones sin cortes, diálogo reactivo |
| `ux-accessibility` | UI coherente con el mundo, tutoriales, base de accesibilidad de 60+ opciones con presets |
| `performance` | Presupuesto por frame, 1% lows, tirones por shaders y streaming, escaladores, benchmarks |
| `features-researcher` | Busca en internet features nuevas, lo que piden los jugadores y lo que nadie ha hecho; sugiere las que valgan la pena (sin número fijo) con fuentes, encaje, costo y riesgo |
| `polish` | Interacciones completas, costuras visuales, partidas guardadas robustas, triage de bugs, playtests |

Agente: `aaa-critic`, un crítico exigente con ojos frescos.
Comando: `/build-aaa [enfoque]` corre el ciclo completo: auditar, planear, arreglar el hueco más grande, verificar y
actualizar la tabla.

## Instalar (Claude Code)

```
/plugin marketplace add Brekem/AAA
/plugin install aaa@aaa
```

## Cómo funciona
1. `production-bar` escribe los pilares, el alcance y los presupuestos en `docs/`.
2. `aaa-audit` puntúa la build y guarda `docs/quality-bar.md`.
3. Claude arregla primero el pilar más bajo con la skill correspondiente, midiendo antes y después.
4. `aaa-critic` revisa el resultado y se actualiza la tabla.

## Límites honestos
- Claude puede escribir los sistemas (controles, cámara, IA, grafos de animación, física, iluminación, lógica de
  audio, netcode, UI, optimización) y usar las herramientas del motor.
- Claude **no puede jugar tu juego, sentir los controles, escuchar la mezcla ni ver video en vivo.** Juzga con
  capturas, clips exportados como imágenes, logs del profiler y tus notas de playtest
  (`skills/aaa-audit/references/evidence.md`). Tú eres parte del ciclo.
- No puede grabar captura de movimiento, actuaciones de voz ni pintar el arte principal. Las skills dicen dónde hace
  falta trabajo humano o con licencia, y que el contenido generado por IA que se publique debe declararse.
- Los números de las skills (latencia, frames de hit-stop, coyote time) son puntos de partida, no normas.
- El plugin es nuevo: pasó las comprobaciones de estructura, todavía no una producción completa.

## Probar el plugin
`pwsh tools/validate.ps1` (o Windows PowerShell) comprueba manifiestos, frontmatter, nombres y archivos referenciados.
GitHub Actions lo corre en cada push.

## Licencia
MIT
