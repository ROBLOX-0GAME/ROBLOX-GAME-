# Memoria de área — Gobierno

> Memoria inicial basada en el formulario y la idea organizada. Las propuestas no son decisiones aprobadas. Mantén esta nota compacta, con enlaces.

## Notas canónicas

[[00 - CENTRO DE CONTROL/Dashboard]]; [[00 - CENTRO DE CONTROL/Protocolo-de-Trabajo-IA]]; [[10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones]]; [[09 - TAREAS Y DESARROLLO/Backlog]]; [[OWNERS]]; [[ACTIVE_TASKS]]
- Registro: [[10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones]]

## Respuestas directas y datos base

- Repo público ROBLOX-0GAME/ROBLOX-GAME-, rama main; la bóveda Obsidian está en la raíz y el scaffold Roblox vive en game/. OWNERS.md y ACTIVE_TASKS.md están enlazados desde Dashboard. La nota de equipo identifica a jhonnhughesmadrigal-cmd como administrador; el conector usado en INFRA-001 no puede modificar reglas de ramas.
- Roblox Studio se instalará manualmente en las PC Windows destinadas al desarrollo. La MacBook queda para Obsidian y tareas escolares.
- Dos Claude Code: Cuenta A (Jhonn y Zadiel) coordina Git/Obsidian e integración; Cuenta B (Michael y Einell) lidera mundo y presentación. OWNERS.md asigna áreas; ACTIVE_TASKS.md reserva rutas. WhatsApp sigue como canal humano diario.

## Pendientes concretos

- El hook compartido de `.claude/settings.json` y el check de GitHub Actions se preparan en INFRA-001. Aún debe integrarse el PR y activar la protección de main: PR obligatorio, aprobación humana, checks reservation-check y rojo-build.
- Limitar permisos de escritura a las cuatro cuentas humanas autorizadas y mantener administradores solo entre esas personas; faltan los @handles de Michael y Einell y acceso a los ajustes de GitHub.
- Restringir borrado/transferencia de repositorios en los ajustes de la organización; es un ajuste organizacional y no puede impedir que propietarios de la organización borren repositorios.
- Crear el place, aprobar su placeId y completar la conexión local con Roblox Studio.

## Decisiones aprobadas del área

- DEC-001: código en game/ con flujo Rojo parcialmente gestionado. DEC-002: ramas por tarea, PR y aprobación humana; ver [[10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones]].

## Memoria reciente

- INFRA-001 está en revisión en [PR #1](https://github.com/ROBLOX-0GAME/ROBLOX-GAME-/pull/1). El branch añade un hook local Edit/Write y checks para reservas repetidas; ambos checks de la revisión anterior pasaron. La protección de main y el acceso limitado a las cuatro cuentas siguen pendientes.

**Inicio:** 2026-11-19. **Actualización:** al cerrar una tarea del área.

### DEV-031 · Primera partida · 2026-12-26
Conciliados Dashboard, Estado-del-Proyecto y los cuatro cierres documentales DOC-003 a DOC-006 con sus resultados y reservas. Se mantienen pendientes las revisiones de contenido. Fuente [[Backlog]], [[Registro-de-Decisiones]] y comprobaciones de Studio. Zadiel, Cuenta A. Revisa Jhonn.

### QA-002 · Botín compartido · 2026-12-26
Dashboard y Estado-del-Proyecto actualizados tras verificar 96 pruebas y la renovación de piezas del Cronómetro. Fuente [[Plan-de-Pruebas]], QA-002. Zadiel, Cuenta A. Revisión de Jhonn.

### DEV-032 · Caminadora · 2026-12-26
Tablero y métricas actualizados tras las pruebas de entrenamiento. Fuente [[Backlog]] y [[Plan-de-Pruebas]]. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-033 · Vitrinas y progresión · 2026-12-26
Se actualizan las cifras de prueba y el enlace a la simulación de progresión. Fuente [[Backlog]] y [[Plan-de-Pruebas]]. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-034 · Rutas de botín · 2026-12-26

Studio guardado sin publicar. Selector de rutas integrado, 108/108 en PC y móvil simulado. Mediciones en [[Economia-y-Progresion]] y alcance en [[Plan-de-Pruebas]]. Revisión humana pendiente.

### DEV-035 · Brújula y resumen de viajes · 2026-12-26

DEV-035 guardada en Studio y verificada en [[Plan-de-Pruebas]]. Sin compras, permisos ni publicación.

### DEV-036 · Taller visual · 2026-12-26

DEV-036 guardada sin publicar, detalle en [[Plan-de-Pruebas]]. Revisión humana del taller pendiente.
