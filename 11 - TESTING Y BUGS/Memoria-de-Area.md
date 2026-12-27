# Memoria de área — Calidad

> Memoria inicial basada en el formulario y la idea organizada. Las propuestas no son decisiones aprobadas. Mantén esta nota compacta, con enlaces.

## Notas canónicas

[[11 - TESTING Y BUGS/Plan-de-Pruebas]]; [[03 - ARQUITECTURA TECNICA/Arquitectura-General]]
- Registro: [[10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones]]

## Respuestas directas y datos base

- Todas las acciones del juego cubren teclado/mando/táctil. Solo registra pruebas que realmente se ejecutaron.

## Pendientes concretos

- Testers, criterios de lanzamiento y recuperación de datos.

## Decisiones aprobadas del área

- Añade una decisión solo tras aprobación humana y registro canónico.

## Memoria reciente

- Al cerrar tareas, anota decisión/estado, fecha, responsable, fuente y enlaces. Resume; no copies conversaciones.

**Inicio:** 2026-11-19. **Actualización:** al cerrar una tarea del área.

- 2026-12-25 · ART-022 · Zadiel / revisión Jhonn. [[Plan-de-Pruebas]] §37 recoge el reemplazo de Corte Lunar en Studio, 53/53 en PC y simulador de iPhone, salida y repetición, y validación local del lote pendiente de ART-018. No se probó un perfil nuevo ni la renovación de ART-019. Ver [[Backlog]].

- 2026-12-25 · [[Plan-de-Pruebas]] §38 recoge la prueba visual ART-023 (v68), controles en PC y simulador de iPhone, 53/53, y comprobación de las piezas decorativas. Pendiente rendimiento en dispositivo físico y multijugador.

- 2026-12-25 · ART-024 · [[Plan-de-Pruebas]] §39. Recorrido de cámara en PC y móvil simulado, 48 casas, 144 avisos, 53/53. Revisión de farolas y accesos. Quedan las pruebas de persecución, carga en móvil físico y multijugador.

- 2026-12-26 · QA-001 · Zadiel / revisión Jhonn. [[Plan-de-Pruebas]] §40 documenta el recorrido de ART-024 y las pruebas de robo, entrega, captura y muerte en PC. Loot.spec cubre el doble cobro y la pérdida de piezas repetidas. 55/55 en Play. Ver [[Backlog]].
- 2026-12-26 · [[Backlog]] ART-029 · Zadiel / revisión Jhonn · Cuenta A. Se integraron Loot.spec y Rewards.spec. 64/64 correctas en PC y simulador de iPhone 17 Pro. Las pruebas aisladas no acreditan compras, guardado real ni multijugador. Resultados y alcance en [[Plan-de-Pruebas]] ART-029.

- 2026-12-26 · [[Backlog]] ART-030 · Zadiel y revisión de Jhonn · Cuenta A. RunTests 67/67 en PC e iPhone 17 Pro simulado. Se corrigió un error de sintaxis en Interiors y se trasladó el envío agrupado al bucle permanente del servidor. Registro completo en [[Plan-de-Pruebas]].

- 2026-12-26 · [[Backlog]] DEV-028 · Cuenta A · Zadiel y revisión de Jhonn. 75/75 en PC e iPhone simulado. Se usaron inventarios temporales para ensayar armado, vuelta y venta. Sin transacciones reales. Detalle en [[Plan-de-Pruebas]] DEV-028.

- 2026-12-26 · [[Backlog]] DEV-029 · Cuenta A · Zadiel y revisión de Jhonn. 81/81 tanto en PC como en simulación iPhone. En Play se comprobaron cobertura, cruce entre casas, captura, base y reinicio. Ver [[Plan-de-Pruebas]] DEV-029. Pendiente concurrencia con jugadores reales.

### UI-010 · 2026-12-26
86 de 86 pruebas en escritorio e iPhone simulado. Perfiles temporales para ruleta, desmontaje y bloqueo de marcha. Ver [[Plan-de-Pruebas]]. Falta QA física con mando y móvil. Fuente [[Registro-de-Decisiones#DEC-034 — Interfaz y recuperación de piezas|DEC-034]], Zadiel, Cuenta A. Revisa Jhonn. Guardado en Studio sin publicación.

### DEV-030 · 26 de diciembre de 2026
92/92 PC y móvil simulado. Validación de recibos, bloqueo y reintentos con perfiles temporales. Fuente DEV-030, seguimiento de UI-010. Zadiel, Cuenta A. Revisa Jhonn. Ver [[UI-UX]] y [[Plan-de-Pruebas]].

### DEV-031 · Primera partida · 2026-12-26
92/92 en PC y móvil simulado. Verificación de secuencia completa, salto, recogida y repetición con perfil en memoria. Ver [[Plan-de-Pruebas]]. Fuente [[Backlog]], [[Registro-de-Decisiones]] y comprobaciones de Studio. Zadiel, Cuenta A. Revisa Jhonn.

### QA-002 · Botín compartido · 2026-12-26
Pruebas 96/96 y reparto único de 48/48 objetos con dobles de servidor. Falta la prueba en red. Fuente [[Plan-de-Pruebas]], QA-002. Zadiel, Cuenta A. Revisión de Jhonn.

### DEV-032 · Caminadora · 2026-12-26
100/100 en ambas configuraciones de Studio. Contabilidad de intervalos y HUD con datos temporales. Fuente [[Backlog]] y [[Plan-de-Pruebas]]. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-033 · Vitrinas y progresión · 2026-12-26
104/104 en ambas configuraciones. Ensayos de cambio, cancelación y devolución de recetas. Ver [[Plan-de-Pruebas]]. Fuente [[Backlog]] y [[Plan-de-Pruebas]]. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-034 · Rutas de botín · 2026-12-26

108/108 en escritorio e iPhone simulado. Recorridos, cierre y puertas en [[Plan-de-Pruebas]]. Falta contraste en dispositivos físicos y con dos jugadores.

### DEV-035 · Brújula y resumen de viajes · 2026-12-26

113/113 en escritorio y móvil simulado. Ver [[Plan-de-Pruebas]] para historial, cierre y persecución.

### DEV-036 · Taller visual · 2026-12-26

113/113 en PC y móvil simulado más 90 recetas aisladas con los 18 relojes. Ver [[Plan-de-Pruebas]].
