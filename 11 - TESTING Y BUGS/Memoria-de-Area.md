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

### Beta interna · 28 de diciembre de 2026 · QA-003 a QA-006

Responsable Zadiel, revisor Jhonn, Cuenta A. Código 0cad567, Studio 84500108687089 guardado como versión 114 sin publicar. Los 85 scripts de game/src coinciden con las fuentes de la place. 265 dependencias estáticas verificadas. Persiste el aviso conocido sobre PlayerModule en Intro.

| Ensayo | Observación y límite |
| --- | --- |
| Play | 118 correctas y 0 fallidas en escritorio y en iPhone 17 Pro simulado. Los últimos ajustes al ensayo automático se comprobaron con dos clientes y se repitió Play de escritorio. |
| QA-003 | En StudioTestService, ExecuteMultiplayerTestAsync(2, "QA003") abre dos clientes con perfiles temporales. Diez rondas por ejecución con un objeto de prueba de LootClaim y dos respuestas por red, cinco depósitos y ningún doble pago. El ensayo ampliado comprobó desde ambos clientes el atributo VIP y una mascota replicada del otro avatar. Se verificó la salida de un cliente. Falta la apariencia del chat y una partida libre en las casas. |
| Red | El primer ensayo ampliado en 4G agotó su plazo. Tras esperar al personaje y ampliar el diagnóstico pasaron la red normal y la repetición con perfil configurado de 45/55 ms, fluctuación 20/30 ms y pérdida 0,4/0,5 %. No se midió la latencia efectiva de los procesos secundarios. Ajustes restaurados a cero. |
| QA-004 | Cien ciclos sobre datos en memoria conservaron pieza, saldo y entrenamiento. Se rechazó al escritor anterior. SessionGuard usa un identificador por carga. No demuestra persistencia en DataStore real. |
| QA-005 | Ventanas de 10 s mediante Performance.client. PC a 1452 × 810, muestras de 53 a 60 FPS, p95 de 17,8 a 39 ms. Última ventana 60 FPS y 18,5 ms. iPhone simulado a 874 × 402, área de cámara 750 × 381, horizontal, calidad 21 y memoria sin simular, 59–60 FPS y p95 de 18,5–23,9 ms. Consumo informado por Studio de 3290–3388 MB, no equivalente a un teléfono físico. Streaming apagado. Simulador restaurado a default y calidad automática. Falta perfilar el pico de 39 ms en recorridos largos. |
| DEV-037 y ART-034 | Copias aisladas, 100 de entrenamiento tras 200 s por defecto, 99,6 tras 166 s y 100,2 tras 167 s en la variante. Guion alternativo de cuatro líneas. Ausencia de BetaEntrenamiento y BetaGuion verificada en Edit. |
| ART-031 a 033 y UI-011 | 18 modelos con cuatro grupos, 926 piezas comprobadas en ambos entornos. Montaje de Astronomía en el visor. En un taller temporal con las 72 combinaciones de clase y modelo se comprobó enlace de foco 1 ↔ 4 y acción Completar sin petición. No sustituye a un mando físico. AudioQA.json registra 26 archivos decodificados, 16 sin ID. |
| DEV-038 y DEV-039 | 23 precios consultados en una región sin cobro, 7 productos con reintento y recibo restaurado. Analíticas autorizadas por Zadiel para cinco hitos, venta y exhibición se cuentan juntas. Regreso estimado a partir de lastSeen. Studio no envía eventos. |
| ART-035 | Icono, tres portadas y avance con tarjetas de producto y música propia existente. FFprobe confirmó H.264 y AAC de 9 s a 1280 × 720. |

#### Protocolo de beta cerrada

1. Ejecutar python game/tools/beta.py y la suite en Play. Con Studio en edición, el ensayo automatizado usa game:GetService("StudioTestService"):ExecuteMultiplayerTestAsync(2,"QA003") en contexto de plugin. La sesión QA003 omite el DataStore.
2. En entorno privado autorizado por el equipo, dos testers entran con cuentas de prueba, una nueva y otra de regreso. Registrar dispositivo, zona, tiempos y resultado sin nombres ni datos personales. Verificar la caja, el NPC, la pieza inicial y los seis objetivos. Confirmar que al saltar la escena se recuperan los controles.
3. Competir por una pieza real al cierre, provocar persecución y captura, cooperar en el jefe, volver al plot, armar y exhibir. Desconectar y volver a entrar. Comparar saldo, vitrina, piezas, compañero y velocidad. Detener ante pérdida o duplicación.
4. Repetir en móvil físico y mando. Medir p95 en zona 12, comprobar lectura, salto, recorrido de foco y cierre. Recoger viajes en las zonas 10 a 12 con el formato de [[Economia-y-Progresion]].
5. Ejecutar beta.py --evidencias archivo.json con referencias de cada ensayo indicadas por el verificador. Revisar la evidencia con Zadiel y Jhonn. Una referencia no prueba por sí sola el resultado. No se convocó a terceros, publicó ni compró nada.


### ART-040 · Criadero v2 · 2026-12-29

Ver [[Plan-de-Pruebas#ART-040 · Criadero v2 · 2026-12-29]]. Guardado 138 sin publicar. 124 pruebas por plataforma y 10/10 rondas de QA003. Se corrigieron memoria de mallas editables, solapamiento al mover la cámara y selección del pedestal. El perfil ligero conserva gesto y brillo. La prueba de móvil se ejecutó en simulador. Zadiel y Jhonn tienen [fuentes, comparativa y límites](../art/pets-v2/Informe.html). Fuente PROMPT_PETS_CODEX.txt.
