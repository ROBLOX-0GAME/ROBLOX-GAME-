 	 
# 🎮 ROBLOX GAME STUDIO
## Centro de Control del Proyecto

> [!info] Propósito
> Este Dashboard es el centro de navegación y coordinación de Roblox Game Studio. Aquí se conectan la visión del juego, el diseño, la arquitectura, los sistemas, el contenido y el desarrollo.

---

## 🧭 01. VISIÓN Y DIRECCIÓN

- [[Resumen-de-Diseno-y-Jugabilidad|Diseño, contexto y jugabilidad (nota canónica)]]
- [[Propuesta-Arranque-y-Casas|Arranque y casas (DOC-004, alcance aprobado en DEC-033)]]
- [[Estado-del-Proyecto|Estado del proyecto (2026-12-26)]]
- [[Vision-General|Visión General del Juego]]
- [[GDD|Game Design Document]]

## 🏗️ 02. DISEÑO Y ARQUITECTURA

- [[Arquitectura-General|Arquitectura Técnica]]
- [[Lista-de-Sistemas|Sistemas del Juego]]
- [[Diseño-del-Mundo|Diseño del Mundo]]
- [[UI-UX|Interfaz y Experiencia]]
- [[Economia-y-Progresion|Economía y Progresión]]
- [[Multiplayer|Multijugador]]

## ⚙️ 03. DESARROLLO Y PRODUCCIÓN

- [[Backlog|Backlog de Desarrollo]]
- [[Registro-de-Decisiones|Registro de Decisiones]]
- [[Plan-de-Pruebas|Testing y Control de Calidad]]

## 📚 04. DOCUMENTACIÓN Y RECURSOS

- [[Recursos-y-Referencias|Recursos y Referencias]]
- [[ForgeGUI|ForgeGUI (assets y MCP)]]
- [[OWNERS|Propiedad de áreas y archivos]]
- [[ACTIVE_TASKS|Tareas activas y reservas]]
- [[game/README|Código Roblox con Rojo]]

## 👥 05. ORGANIZACIÓN DEL ESTUDIO

- [[Equipo-y-Responsabilidades|Equipo y Responsabilidades]]
- [[Instrucciones-Generales|Instrucciones Generales del Estudio]]
- [[Protocolo-de-Trabajo-IA|Protocolo de Trabajo de los Agentes IA]]

---

## 📊 ESTADO DEL PROYECTO

| Área | Estado al 26 de diciembre de 2026 |
|---|---|
| Visión / diseño / jugabilidad | [[Resumen-de-Diseno-y-Jugabilidad]] y [[Propuesta-Arranque-y-Casas]]. Casas, carga y avisos integrados. Revisión narrativa abierta. |
| Game Design Document | Propuesta 1.0 + §15 implementado; detalle histórico, no canon automático |
| Arquitectura técnica | 72 scripts en game/src. Place 84500108687089 guardada sin publicar. |
| Sistemas del juego | 12 zonas, 18 relojes, 12 rarezas, mejoras, mascotas, jefe y DataStore implementados; [[Lista-de-Sistemas]] reordenada |
| Mundo y contenido | Base en media luna + 12 zonas + jefe; [[Diseño-del-Mundo]] reordenada; ART-018 con reserva liberada, bocetos pendientes de revisión de Jhonn |
| Interfaz y experiencia | [[UI-UX]], HUD y menús UI-010. Precios DEV-030 y primera partida DEV-031 probados en Studio. |
| Economía y progresión | DEC-033 y DEC-034 integradas. Balance alto DEC-023 en revisión. Sin compras reales. |
| Multijugador | Robo por servidor, dueños y Cronómetro Maestro implementados; servidor real con segunda cuenta pendiente |
| Desarrollo | Trabajo directo en main (DEC-009). Ver [[ACTIVE_TASKS]]. Blender y búsqueda gratuita de ForgeGUI disponibles. |
| Testing | 113/113 en PC y móvil simulado. [[Plan-de-Pruebas]] incluye ensayos con perfiles temporales. |
| Documentación de IA | Estado vigente en [[Estado-del-Proyecto]]. El prompt de DOC-005 refleja la situación del 23 de diciembre. |

---

## 📌 REGLAS DEL DASHBOARD

1. Este documento es el punto de entrada de la bóveda.
2. Toda sección principal debe estar enlazada aquí.
3. Los documentos deben utilizar nombres consistentes.
4. No se deben eliminar enlaces sin comprobar sus referencias.
5. Las decisiones importantes deben documentarse.
6. La información pendiente no debe presentarse como una decisión aprobada.

---

**Documento principal:** Dashboard  
**Proyecto:** BUILD A WATCH! — Roblox Game Studio  
**Estado:** Guardado en Studio sin publicar. Ver [[Estado-del-Proyecto]], [[Registro-de-Decisiones]] y [[Plan-de-Pruebas]].

## Memoria por área

Consulta la memoria compacta de cada carpeta:

- [[00 - CENTRO DE CONTROL/Memoria-de-Area|00 - CENTRO DE CONTROL]] — [[Protocolo-de-Trabajo-IA]] · [[OWNERS]] · [[ACTIVE_TASKS]]
- [[01 - VISION DEL JUEGO/Memoria-de-Area|01 - VISION DEL JUEGO]]
- [[02 - GAME DESIGN DOCUMENT/Memoria-de-Area|02 - GAME DESIGN DOCUMENT]]
- [[03 - ARQUITECTURA TECNICA/Memoria-de-Area|03 - ARQUITECTURA TECNICA]] — [[Arquitectura-General]] · [[game/README|Código Rojo]] · [[OWNERS]]
- [[04 - SISTEMAS DEL JUEGO/Memoria-de-Area|04 - SISTEMAS DEL JUEGO]]
- [[05 - MUNDO Y CONTENIDO/Memoria-de-Area|05 - MUNDO Y CONTENIDO]]
- [[06 - INTERFAZ Y EXPERIENCIA/Memoria-de-Area|06 - INTERFAZ Y EXPERIENCIA]]
- [[07 - ECONOMIA Y PROGRESION/Memoria-de-Area|07 - ECONOMIA Y PROGRESION]]
- [[08 - MULTIJUGADOR/Memoria-de-Area|08 - MULTIJUGADOR]]
- [[09 - TAREAS Y DESARROLLO/Memoria-de-Area|09 - TAREAS Y DESARROLLO]] — [[Backlog]] · [[ACTIVE_TASKS]] · [[OWNERS]]
- [[10 - DECISIONES DEL EQUIPO/Memoria-de-Area|10 - DECISIONES DEL EQUIPO]] — [[Registro-de-Decisiones]] · [[OWNERS]] · [[ACTIVE_TASKS]]
- [[11 - TESTING Y BUGS/Memoria-de-Area|11 - TESTING Y BUGS]]
- [[12 - RECURSOS Y REFERENCIAS/Memoria-de-Area|12 - RECURSOS Y REFERENCIAS]]

## Desarrollo activo

- [[Changelog|Changelog de desarrollo]]: registro de DEV, ART, INFRA y DOC hasta DOC-006.
- Diseño, contexto y jugabilidad: [[Resumen-de-Diseno-y-Jugabilidad]] · propuesta abierta: [[Propuesta-Arranque-y-Casas]] · detalle histórico: [[GDD]] §15. Código: `game/src`.
- Arte: [[Pipeline-de-Arte]] (ART-001 + ForgeGUI desde INFRA-009) y [[ForgeGUI]]. Fuentes y exportaciones en `art/`.
- Arranque de sesión: `.claude/PROMPT_DE_ARRANQUE.md` (DOC-005: 11 pendientes en orden, ForgeGUI y regla de preguntar antes de actuar).
