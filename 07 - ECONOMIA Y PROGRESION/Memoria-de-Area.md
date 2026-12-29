# Memoria de área — Economía

> Memoria inicial basada en el formulario y la idea organizada. Las propuestas no son decisiones aprobadas. Mantén esta nota compacta, con enlaces.

## Notas canónicas

[[07 - ECONOMIA Y PROGRESION/Economia-y-Progresion]]; [[04 - SISTEMAS DEL JUEGO/Lista-de-Sistemas]]
- Registro: [[10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones]]

## Respuestas directas y datos base

- Venta e ingreso pasivo del museo financian mejoras; se plantean compras opcionales, manteniendo juego gratuito entretenido.

## Pendientes concretos

- Moneda, precios, tasas, balance y compras autorizadas.

## Decisiones aprobadas del área

- Añade una decisión solo tras aprobación humana y registro canónico.

## Memoria reciente

- 2026-11-21 · DEV-026 (Jhonn): DEC-031. Valores base de los 12 relojes de lujo: 200, 300, 500, 800, 1.200, 1.600, 2.000, 2.500, 3.000, 3.500, 4.200 y 5.000 (zonas 1 a 12). El mejor (Jacobo y Cía. Astronomía Atemporal) ≈ 1.800T.
- 2026-11-21 · DEV-025 (Jhonn): DEC-028. Valor de un reloj = base × 6^(rareza−1) × factor de ajenas (−25 % por pieza; 4 ajenas = Genérico al 10 %). Bases de 60 a 5.000; el mejor (Ricardo Mil Tourbillon Atemporal) ≈ 1.800T. Pieza suelta: se vende por el 5 % del valor del reloj con su misma rareza. Suerte +25 % por rareza. Probabilidad de subir rareza: 20 % + 4 % por zona (tope 85 %).
- 2026-11-21 · DEV-024 (Jhonn): DEC-030. Pase Dinero ×2 (ID 2096725041, 249 R$). VIP: premios por tiempo ×1,43 más rápidos, etiqueta [VIP] en el chat (atributo `VIP` y `TextChatService.OnIncomingMessage`) y ganancia offline de 8 h; sin VIP, 4 h; al 50 % del ingreso (`PlayerLogic.offlineEarnings`, `MuseumService.grantOffline`). Place versión 29.

- 2026-11-21 · DEV-022 (Jhonn): DEC-027. Solo vitrinas (4→12, 100 y ×10), carga (3 niveles, 100 y ×10) y caminadora (30 niveles, 100 y ×2,25: el nivel 30 cuesta ~1,6T). Mochila fija en 60. Sin velocidad, salto ni suerte. Las mascotas dan ¼ de su bonus en monedas y 1/10 en suerte (propuesta). Place versión 27.

- 2026-11-21 · DEV-021 (Jhonn): DEC-026. Todas las mejoras empiezan en 100 monedas y suben ×1,5 por nivel; máximo 8 (carga 3, de 1 a 4 objetos). Vitrinas +1 y salto +1 por nivel. **Riesgo:** con 8 niveles de caminadora no se llega a las zonas 7-12 sin el Renacer ([[Recomendaciones-Claude]] R-001).

- 2026-11-20 · DEV-019 (Jhonn): DEC-023. 15 pases (6 de ventajas y 9 de entrenamiento ×2–×512, que multiplican la velocidad ganada en la caminadora, el más alto, combinado con la caminadora) y 7 productos creados en Roblox con Open Cloud; IDs en `Config` y place guardada (versión 18). Pendiente: `MAX_TRAINED` = 30 limita los pases altos (con ×512 se llega al tope en ~6 s); subirlo junto con zonas nuevas. El creador de la experiencia posee todos sus pases en Studio.

- 2026-11-20 · DEV-013: mejora de carga de 500 / 1.500 / 4.500 (de 1 a 4 objetos); ruleta diaria (200 monedas al 30% … Cápsula de Oro al 1%); giro extra con Robux. Propuesta DEC-015.
- 2026-11-20 · DEV-012 (Jhonn): ingreso pasivo del 30% cada 30 s (60% del valor por minuto). Propuesta DEC-014.
- 2026-11-20 · DEV-011: ingreso pasivo = `PLOT_INCOME_PERCENT` (0,30) del valor cada `PLOT_INCOME_PERIOD_SECONDS` (600), con fracciones acumuladas. Reloj del Legado vendido por 3.000. Propuesta DEC-013.
- 2026-11-20 · DEV-009: racha diaria de 250 monedas a Cápsula de Oro; premios por tiempo de 5 a 120 min; Cápsula Cósmica solo Robux (+80/+100/+150%). Propuesta DEC-011.
- 2026-11-20 · DEV-008: mejoras del plot. Vitrinas: 300 ×2 por nivel, 6 niveles. Caminadora: 400 ×1,75 por nivel, 10 niveles. Suerte de los relojes exhibidos con tope del 15%. Propuesta DEC-010.
- Al cerrar tareas, anota decisión/estado, fecha, responsable, fuente y enlaces. Resume; no copies conversaciones.
- 2026-11-20 · DEV-006 (Jhonn, en revisión): el juego se centra en la velocidad, sin fuerza. Caminadoras ×1/×2,5/×6, 6 pases de Robux (algunos «pay to win» por decisión de Jhonn) y 5 productos. Ver [[GDD]] §15.5. Propuesta DEC-008.
- 2026-11-20 · DEV-001 (Jhonn, en revisión): cifras iniciales implementadas como propuesta en `game/src/ReplicatedStorage/Shared/Config.luau` y `GameData.luau` (moneda: monedas; 4 relojes de 60 a 1200; 5 mejoras con precio base × crecimiento^nivel; museo +1 a +25 cada 10 s). Propuesta DEC-003, pendiente de aprobación.

**Inicio:** 2026-11-19. **Actualización:** al cerrar una tarea del área.

### DEV-032 · Caminadora · 2026-12-26
Simulaciones y supuestos en [[Economia-y-Progresion]]. Se conserva DEC-024 y se mantienen precios y balance. Revisión de DEC-023 abierta. Fuente [[Backlog]] y [[Plan-de-Pruebas]]. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-033 · Vitrinas y progresión · 2026-12-26
180 simulaciones en memoria de ventas, exposición, entrenamiento y compañeros. Los ingresos permiten adelantar mejoras durante el entrenamiento. Ver [[Economia-y-Progresion]]. Balance sin cambios. Fuente [[Backlog]] y [[Plan-de-Pruebas]]. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-034 · Rutas de botín · 2026-12-26

El viaje recto de zona 12 tomó 131,83 s. Con tres piezas, el viaje estimado hasta la puerta equivale a 44 s por pieza sin búsqueda. Ver alcance y límites en [[Economia-y-Progresion]]. Se mantiene el balance hasta revisión humana.

### DEV-035 · Brújula y resumen de viajes · 2026-12-26

Media por pieza disponible en Mis viajes, pendiente medir con jugadores reales. Alcance en [[Economia-y-Progresion]].

### DEV-037 y DEV-038 · 2026-12-28
Zadiel, revisión de Jhonn. Véase [[Economia-y-Progresion]]. Medición ponderada de viajes y variante local a 0,6 desactivada. En la consulta regional se obtuvieron 23 precios coincidentes con el catálogo. Siete productos toleraron el reintento de guardado y la restauración de un perfil temporal. Sin compras, alteración de precios ni cambios de beneficios. Pendientes los tiempos reales, otras regiones y la revisión de los pases.
