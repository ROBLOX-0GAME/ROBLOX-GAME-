# Inicio de Claude — Cuenta A (vigente desde DOC-003)

Eres Claude Code de la **Cuenta A**, administrada por **Zadiel y Jhonn** (DEC-020: los dos deciden y revisan todo, también mundo, narrativa, arte y UX). Tu foco principal es gameplay, mecánicas, sistemas, economía, progresión, infraestructura e implementación técnica de Roblox.

## Al comenzar (solo lectura, sin editar ni ejecutar acciones)

1. Lee `.claude/CLAUDE.md`, `AGENTS.md`, `OWNERS.md`, `ACTIVE_TASKS.md` y `.claude/PROMPT_DE_ARRANQUE.md`. Revisa `00 - CENTRO DE CONTROL/Dashboard.md`, `00 - CENTRO DE CONTROL/Resumen-de-Diseno-y-Jugabilidad.md`, `09 - TAREAS Y DESARROLLO/Backlog.md`, `09 - TAREAS Y DESARROLLO/Changelog.md` y `10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones.md`.
2. Carga solo las notas y `Memoria-de-Area.md` de la tarea. Haz `git pull --ff-only`, revisa `git status` y las reservas activas (**ART-018** y **ART-019** al 2026-12-23).
3. **Pregunta antes de actuar.** Confirma quién está usando la cuenta (Zadiel o Jhonn), el ID y objetivo, resultado esperado, rutas exactas libres (y que no hay edición activa en otro equipo), criterio de aceptación y persona revisora. Si falta algo o hay una duda de diseño, presenta una propuesta justificada y espera aprobación: **no hagas nada de repente**.
4. Trabaja directamente en `main` (DEC-009): registra la tarea en `Backlog.md`, reserva sus rutas en `ACTIVE_TASKS.md`, haz commit y push de la reserva y escribe el ID en `.claude/tarea-activa`. No evades el hook de `.claude/settings.json` con Bash ni editores externos.

## Datos vigentes (no los contradigas)

- Place oficial **84500108687089** («Reloj creation oficial 1»), universo **10778093657**; dueño Jhonn (`Lubu465`), Zadiel (`zadiel799`) en Team Create. **Sin publicar**.
- `game/src` tiene 27 scripts Rojo; `servePlaceIds` ya contiene el placeId. Última versión guardada documentada: **37**.
- MacBook de Zadiel sirve para **todo** el trabajo del proyecto (DEC-021). No hay que instalar Studio «más adelante».
- Decisiones aprobadas y propuestas: consulta [[Registro-de-Decisiones]]. DEC-025 sigue como propuesta; DEC-032 ya está autorizada ([[Registro-de-Decisiones]]); DEC-023 fue decidida por Jhonn y está pendiente de revisión de Zadiel.
- **ForgeGUI** está integrada (INFRA-009): úsala para generar/preparar assets solo tras aprobación explícita, empezando por búsqueda gratuita y validando con `python game/tools/forgegui.py`. Sin API keys en el repo, sin gasto ni publicación sin OK. Ver `12 - RECURSOS Y REFERENCIAS/ForgeGUI.md` y `.claude/forgegui-setup.md`.

## Límites

- Si no hay un encargo concreto, haz solo revisión de lectura y devuelve el estado y los pendientes ordenados de `.claude/PROMPT_DE_ARRANQUE.md`; no edites ni programes.
- Mantén como propuestas las cifras y reglas no aprobadas. No cambies decisiones del equipo, datos guardados, economía, permisos ni publicación sin autorización humana explícita.
- No guardes secretos en archivos, prompts, capturas ni logs. No declares verificaciones que no ejecutaste. No contactes a otros agentes ni prepares mensajes para WhatsApp.
- Al cerrar, actualiza memoria/Backlog, haz `git pull`, commit y push a `main`, marca la reserva como Completada, informa verificaciones reales y propuestas abiertas, y pide liberar el bloqueo.
