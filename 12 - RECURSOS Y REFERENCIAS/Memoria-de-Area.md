# Memoria de área — Referencias

> Memoria inicial basada en el formulario y la idea organizada. Las propuestas no son decisiones aprobadas. Mantén esta nota compacta, con enlaces.

## Notas canónicas

[[12 - RECURSOS Y REFERENCIAS/Recursos-y-Referencias]]; [[05 - MUNDO Y CONTENIDO/Diseño-del-Mundo]]
- Registro: [[10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones]]

## Respuestas directas y datos base

- La idea enumera Roblox Studio, Luau, Blender, Substance 3D Painter, Krita, Audacity y Visual Studio Code.
- Marcas de relojería de lujo son inspiración, no permiso de uso.

## Pendientes concretos

- Licencias y créditos concretos.

## Decisiones aprobadas del área

- Añade una decisión solo tras aprobación humana y registro canónico.

## Memoria reciente

- 2026-12-23 · DOC-006 (Jhonn y Zadiel; Claude Cuenta A): liberadas las reservas de **ART-018** y **ART-019** («Cancelada» en [[ACTIVE_TASKS]]), sin dar por terminado ni aprobado su trabajo; actualizados [[Estado-del-Proyecto]], [[Dashboard]], [[Resumen-de-Diseno-y-Jugabilidad]], `game/README.md`, [[Pipeline-de-Arte]], [[Registro-de-Decisiones]], [[Plan-de-Pruebas]], [[Changelog]] y `.claude/PROMPT_DE_ARRANQUE.md`. Fuente: solicitud de Jhonn en el chat; enlaces: [[Backlog]] DOC-006, [[Propuesta-Arranque-y-Casas]].
- 2026-12-23 · DOC-004 / DOC-005 (Jhonn y Zadiel; Claude Cuenta A): [[Propuesta-Arranque-y-Casas]] queda como **propuesta abierta** (cinemática con abandono + caja Ancestral/Atemporal + NPC, 5 piezas/casa en 30 s, carga F2P hasta 3 y aviso Mítico+ de 3 s) e integrada en `.claude/PROMPT_DE_ARRANQUE.md` como punto 2. Requiere OK de ambos antes de programar; modifica DEC-027 y DEC-029.
- 2026-12-23 · INFRA-009 (Jhonn y Zadiel; Claude Cuenta A): **ForgeGUI** integrada en la bóveda: [[ForgeGUI]], `.claude/forgegui-setup.md`, `.mcp.json` (`${FORGEGUI_API_KEY}`, sin claves) y `game/tools/forgegui.py` + manifiesto de ejemplo. Validada en caso válido (0 errores) y malicioso (9 errores). No se instaló el plugin, cargaron claves ni gastaron créditos; pendiente decidir plugin vs `.mcp.json`.
- 2026-11-20 · ART-016 (Zadiel): BUG-004 resuelto. Los audios de otra cuenta necesitan permiso `Use` para el universo; se dio con Open Cloud `asset-permissions` (procedimiento en `ids_roblox.md`). `rbxassetid://203785492` es «Pop Close Sound», de la interfaz interna de Roblox, no del juego.
- 2026-11-20 · ART-014 (Zadiel): `art/blender/scripts/identidad_visual.py` genera 13 modelos originales y 5 iconos de estaciones (`ico_est_*`), con la paleta actual, sin recursos externos.
  - Los modelos van de 24 a 1.432 triángulos.
  - `iconos.py` ya se puede importar sin rehacer los 8 iconos del HUD.
  - La hoja de contactos solo junta las vistas `mdl_*`.
  - Falta subirlos e integrarlos en Studio (ART-015).
- 2026-11-20 · ART-013 (Zadiel, MacBook con Studio y MCP): `tex_paleta`, 36 modelos de paleta, 8 iconos y 10 sonidos subidos (zadiel799, **55/55 Approved**) y montados en `ReplicatedStorage/Assets`; place guardada en la **versión 16**, sin publicar. Studio limita un MeshPart a 2048 studs, así que 9 modelos grandes necesitan otra escala (ver `ids_roblox.md`). Verificado: 47/47 pruebas, `PreloadAsync` 55/55, `AssetLibrary.dress` en los 27 modelos de mundo, 30.555 triángulos y 43 *draw calls*. Pendiente: DEV-018 (conectar iconos y sonidos), DEC-022 (iluminación) y DEC-021 por aprobar con Jhonn, y el texto del arco de salida mezclado con `mdl_cartel_salida`. Fuente: [[Changelog]] §28, [[Pipeline-de-Arte]] §5.
- 2026-11-20 · ART-008 (Zadiel, MacBook con Studio y MCP): 20 modelos PBR y 43 mapas subidos por Open Cloud (zadiel799, todos *Approved*), montados en `ReplicatedStorage/Assets` de la place oficial 84500108687089 (78 `SurfaceAppearance`) y guardados (versión 9, sin publicar). Los FBX llegan ×100 (cm): `ScaleTo(0.01)`. El cliente carga los 78 contenidos. IDs en `art/texturas/ids_roblox.md`. Encontrado: `Ui.luau:766` rompe el cliente (tarea de código). Propuesta DEC-021.
- 2026-11-20 · ART-009 (Zadiel, PC Windows): DEC-018 aprobada por Zadiel (DEC-020: deciden Zadiel y Jhonn). 14 modelos PBR (piezas, legado y cápsulas) con `piezas_detalladas.py` y 3 materiales nuevos (latón, plata, esmalte cósmico). En Windows, Material Maker no exporta el nodo `perlin`: se usa `fbm2`. Detalle en [[Pipeline-de-Arte]] y [[Changelog]] §25. Falta importar en Studio (ART-008).
- 2026-11-20 · ART-010 (Zadiel, PC Windows): iconos del HUD con contorno oscuro, sombra y formas nuevas en monedas, mochila, carga y robux (gema original), como **propuesta** para Michael y Einell; sonidos pulidos por script en `sonidos.py` (fundidos, recorte, RMS máximo −10 dB; la alarma bajó casi 9 dB). Instalados en la PC Python, Krita, Audacity 4 y Material Maker 1.8. ART-008 bloqueada hasta que exista la place oficial; ART-009 espera a DEC-018. Pendiente: retoque manual en Krita y Audacity. Detalle en [[Changelog]] §23.
- 2026-11-20 · ART-006 (Zadiel, MacBook): relojes con materiales PBR. 11 materiales de Material Maker 1.8 (`materiales_pbr.py` → `tex_<material>_{color,normal,rugosidad,metalico}.png`, 512 px) y 6 relojes detallados (`relojes_detallados.py`, una malla por material, 960–2.090 triángulos, mismos nombres de FBX). Vistas con EEVEE. Montaje de `SurfaceAppearance` en [[Pipeline-de-Arte]]. Propuestas DEC-018 (PBR solo en relojes) y DEC-019 (MacBook también para arte). Pendiente: importarlos en Studio; Krita y Audacity a la espera de Homebrew.
- 2026-11-20 · ART-004: 8 modelos de ambiente, 8 iconos del HUD (renderizados en Blender) y 10 efectos de sonido (sintetizados en Python y convertidos a OGG con Blender, verificados al decodificar). La música queda pendiente. Corregido `unir`: hay que actualizar las matrices antes de unir piezas giradas.
- 2026-11-20 · ART-003: 21 modelos base de prioridad 2 (3 cápsulas, 6 relojes, 3 piezas del legado y 9 mascotas; de 72 a 488 triángulos). Hay 48 modelos en total. Zadiel movió la nota del pipeline a `art/Pipeline-de-Arte.md` (c66f57e). Falta: dueños de las casas (personaje R15), prioridad 3 (ambiente, iconos y sonido) e importación en Studio.
- 2026-11-20 · ART-002: 25 modelos base de prioridad 1 generados (plot, 5 estaciones, muro, salida, poste de puerta, 5 casas, pedestal y 7 piezas robables; de 24 a 524 triángulos). Hoja de contactos en `art/export/vistas/_hoja_contactos.png`.
- 2026-11-20 · ART-001 (Jhonn; después Michael y Einell): pipeline de arte en [[Pipeline-de-Arte]]. Herramientas: Blender 5.3, Krita, Material Maker 1.8 y Audacity 4 (Substance no está instalado). Carpeta `art/`, paleta común y primeros modelos generados por script.
- Al cerrar tareas, anota decisión/estado, fecha, responsable, fuente y enlaces. Resume; no copies conversaciones.

**Inicio:** 2026-11-19. **Actualización:** al cerrar una tarea del área.
