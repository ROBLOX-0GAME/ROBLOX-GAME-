
# 🧪 PLAN DE PRUEBAS Y CONTROL DE CALIDAD

## 1. Propósito

Establecer los procedimientos para comprobar la calidad, estabilidad, seguridad y rendimiento de Roblox Game Studio.

## 2. Tipos de pruebas

### 2.1 Pruebas funcionales
Comprobar que cada sistema cumple su función.

- Movimiento.
- Combate.
- Habilidades.
- Inventario.
- Economía.
- Progresión.
- Misiones.
- Guardado.
- Interfaz.

### 2.2 Pruebas de integración
Comprobar que los sistemas funcionan correctamente entre sí.

- Combate y habilidades.
- Inventario y equipamiento.
- Economía y tiendas.
- Misiones y recompensas.
- Progresión y desbloqueos.
- Guardado y carga de datos.

### 2.3 Pruebas multijugador
- Conexión de jugadores.
- Entrada y salida de servidores.
- Sincronización.
- Cooperación.
- Comunicación cliente-servidor.
- Comportamientos simultáneos.

### 2.4 Pruebas de rendimiento
- Uso de memoria.
- Rendimiento de scripts.
- Física.
- Carga de recursos.
- Estabilidad con varios jugadores.

### 2.5 Pruebas de seguridad
- Validación de solicitudes.
- Protección de eventos remotos.
- Manipulación de datos.
- Transacciones.
- Prevención de exploits.

### 2.6 Pruebas de interfaz
- Navegación.
- Legibilidad.
- Controles.
- Adaptación a diferentes dispositivos.
- Notificaciones.

## 3. Registro de errores

Cada error debe documentarse con esta plantilla.

### BUG-001 — Nombre del error

- **Fecha:** Pendiente.
- **Prioridad:** Media.
- **Estado:** Abierto.
- **Responsable:** Pendiente.
- **Sistema afectado:** Pendiente.

**Descripción:**

Explicar qué sucede.

**Pasos para reproducir:**

1. Pendiente.
2. Pendiente.
3. Pendiente.

**Resultado esperado:**

Pendiente.

**Resultado obtenido:**

Pendiente.

**Evidencias:**

Capturas, registros o vídeos.

**Solución aplicada:**

Pendiente.

**Verificación:**

Pendiente.

## 4. Clasificación de errores

- **Crítico:** impide jugar o compromete datos o seguridad.
- **Alto:** afecta gravemente una funcionalidad.
- **Medio:** provoca problemas funcionales limitados.
- **Bajo:** problema visual o de impacto reducido.

## 5. Criterios de aceptación

Una tarea podrá considerarse completada cuando:

- Cumpla sus requisitos.
- Supere las pruebas correspondientes.
- No introduzca errores críticos conocidos.
- Se hayan comprobado sus dependencias.
- Los cambios estén documentados.
- Haya sido revisada cuando corresponda.

## 6. Procedimiento de pruebas

1. Identificar el sistema que se probará.
2. Definir los resultados esperados.
3. Ejecutar las pruebas.
4. Registrar los errores.
5. Corregir los problemas.
6. Repetir las pruebas.
7. Documentar el resultado final.

## 7. Responsabilidades

- Los desarrolladores prueban sus propios cambios.
- Los responsables de cada área revisan sus sistemas.
- El equipo humano supervisa la calidad general.
- Los agentes IA documentan las pruebas y resultados realizados.
- Ningún agente debe afirmar que una prueba pasó si no la ejecutó.

## 8. Documentos relacionados

- [[Dashboard]]
- [[GDD]]
- [[Arquitectura-General]]
- [[Lista-de-Sistemas]]
- [[Multiplayer]]
- [[Backlog]]
- [[Registro-de-Decisiones]]

---

**Estado:** Borrador inicial
**Aprobación:** Pendiente del equipo

## 9. Pruebas de DEV-001

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática `python game/tools/build.py --check` (bloques, `require`, campos) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 13 pruebas de `PlayerLogic` (`game/src/ServerScriptService/Server/Tests`) al pulsar Play en Studio | Automática | Pendiente: no ejecutada todavía |
| Bucle completo: recoger → fabricar → vender/exhibir → mejorar | Manual en Studio | **Ejecutada 2026-11-20 por Jhonn: funcional; errores menores por detallar** |
| Guardado: salir y volver a entrar conserva el progreso (con acceso a API activado) | Manual en Studio | Pendiente |
| Controles con mando y en el emulador móvil de Studio | Manual | Pendiente |
| 2+ jugadores (Test → Clients and Servers): cajas compartidas y sin errores | Multijugador | Pendiente |

Registra aquí el resultado real de cada prueba al ejecutarla.

### BUG-001 — La mochila se llena sin piezas para ningún reloj (bloqueo)

- **Fecha:** 2026-11-20. **Prioridad:** Alta. **Estado:** Corregido, pendiente de verificar en Studio. **Responsable:** Jhonn. **Sistema afectado:** Mochila / economía (DEV-001).

**Descripción:** al recoger cajas, la mochila (20 piezas) se llena con una mezcla que no alcanza para fabricar ningún reloj. Como las piezas no se pueden vender ni tirar, el jugador queda bloqueado.

**Pasos para reproducir:** 1. Entrar con datos nuevos. 2. Recoger cajas hasta llenar la mochila. 3. Abrir el Taller: ningún reloj se puede fabricar.

**Resultado esperado:** siempre debe existir una salida (fabricar, vender o tirar piezas).

**Resultado obtenido:** mochila llena y sin acciones posibles.

**Evidencias:** reportado por Jhonn en prueba manual en Studio; sin errores en Output.

**Solución aplicada (2026-11-20):** las piezas sueltas se pueden **vender en la Tienda** (2 monedas las comunes, 6 las poco comunes y 25 el rubí) y **tirar desde la Mochila** en cualquier lugar. El aviso de mochila llena explica ambas salidas. Los precios son bajos para que fabricar siempre rinda más; lo comprueba una prueba automática.

**Verificación:** 2 pruebas nuevas en `PlayerLogic.spec.luau` (pendientes de ejecutar en Studio) y revisión estática sin errores. Falta repetir los pasos para reproducir en Studio.

## 10. Pruebas de DEV-002 (tutorial)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática `python game/tools/build.py --check` | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 2 pruebas de tutorial en `PlayerLogic.spec.luau` (17 en total) | Automática | Pendiente |
| Completar los 5 objetivos con datos nuevos; premios recibidos una sola vez | Manual en Studio | Pendiente |
| La guía apunta al destino correcto, se oculta al llegar y vuelve tras reaparecer | Manual en Studio | Pendiente |
| Corrección de BUG-001: vender piezas en la Tienda y tirarlas desde la Mochila | Manual en Studio | Pendiente |

## 11. Pruebas de DEV-003 (robo por zonas)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática (`build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 25 pruebas de `PlayerLogic` | Automática | Pendiente (Play en Studio) |
| Robar en la zona 1 y llegar a la base: el botín pasa a la mochila | Studio | Correcta en §40 |
| Dejarse atrapar: se pierde solo el botín, no lo guardado | Studio | Correcta en §40 |
| Reiniciar el personaje con botín encima: se pierde el botín | Studio | Correcta en §40 |
| La puerta de la zona 2 bloquea con velocidad 16 y deja pasar con 18 | Manual | Pendiente |
| 2 jugadores roban la misma casa: el dueño persigue a uno y luego al otro | Multijugador | Pendiente |
| El dueño no se atasca al salir de la casa | Studio | Correcta en §40 |

## 12. Pruebas de DEV-004 (Cronómetro Maestro)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática (`build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 27 pruebas de `PlayerLogic` | Automática | Pendiente |
| A los 90 s llega el aviso de avería y el reloj echa humo | Manual | Pendiente |
| Llegar a la meta: monedas = 12 × puntos aportados | Manual | Pendiente |
| Dejar que se acabe el tiempo: se devuelven las piezas | Manual | Pendiente |
| 2 jugadores aportan; la meta escala a 50 puntos | Multijugador | Pendiente |

## 13. Pruebas de DEV-005 (mascotas)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática (`build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 30 pruebas de `PlayerLogic` | Automática | Pendiente |
| Abrir un Huevo de Latón: cobra 500 y la mascota aparece junto al personaje | Manual | Pendiente |
| Equipar un Zorro: la puerta del Barrio Obrero se vuelve verde | Manual | Pendiente |
| Reaparecer: las mascotas vuelven a aparecer | Manual | Pendiente |
| Botones de mascotas en pantalla de móvil (3 botones por fila) | Manual | Pendiente |

## 14. Pruebas de DEV-006 (velocidad y Robux)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática (`build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 35 pruebas de `PlayerLogic` | Automática | Pendiente |
| Entrenar en la Caminadora Básica: el HUD sube la velocidad entrenada; alejarse detiene | Manual | Pendiente |
| Con `STUDIO_GRANT_ALL_PASSES = true`: Mascota Suprema equipada, Turbo disponible, +25% de velocidad | Manual | Pendiente |
| Compra de prueba de un producto en Studio: se entrega una sola vez | Manual | Pendiente (requiere IDs reales) |
| Tienda Robux muestra «Próximamente» con IDs en 0 | Manual | Pendiente |

## 15. Pruebas de DEV-008 (plot personal)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática (`python game/tools/build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 34 bloques de prueba de `PlayerLogic` | Automática | Pendiente (Play en Studio) |
| Al entrar se asigna un plot con tu nombre y apareces delante | Manual | Pendiente |
| Fabricar en el taller del plot; exhibir y retirar en las vitrinas (se ven los relojes) | Manual | Pendiente |
| Mejorar vitrinas: aparecen 2 vitrinas más | Manual | Pendiente |
| Entrenar en la caminadora del plot; mejorarla sube el multiplicador del HUD | Manual | Pendiente |
| Otro jugador no puede usar tu taller, tus vitrinas ni tu caminadora | Multijugador | Pendiente |
| Al salir, el plot queda «Libre» | Multijugador | Pendiente |

## 16. Pruebas de DEV-009 (cápsulas y recompensas)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática (`python game/tools/build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 37 bloques de prueba de `PlayerLogic` | Automática | Pendiente (Play en Studio) |
| Al entrar avisa de la recompensa diaria; «Premios» → Reclamar da 250 monedas | Manual | Pendiente |
| A los 5 minutos de juego avisa y se reclama el premio; el botón pasa a «Reclamado» | Manual | Pendiente |
| Comprar y abrir una Cápsula de Latón en el Criadero | Manual | Pendiente |
| Abrir una cápsula guardada desde la Mochila | Manual | Pendiente |
| La Cápsula Cósmica muestra «Próximamente» mientras su ID sea 0 | Manual | Pendiente |

## 17. Pruebas de DEV-010 (base en media luna)

| Prueba | Tipo | Estado |
|---|---|---|
| Comprobación geométrica de los 6 plots (sin solapes, dentro del mapa) | Automática (Python) | **Ejecutada 2026-11-20: correcta** |
| Revisión estática (`python game/tools/build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| Se ven 6 plots en media luna mirando a la plaza; el tuyo tiene tu nombre | Manual | Pendiente |
| En tu plot: caminadora delante, vitrinas en el centro, taller al fondo | Manual | Pendiente |
| Muro frontal con abertura; Tienda, Robux, Criadero y Cronómetro pegados al muro | Manual | Pendiente |
| Salir por la abertura lleva al camino de las zonas; al volver se guarda el botín | Manual | Pendiente |

## 18. Pruebas de DEV-011 (historia, legado y tutorial)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática (`python game/tools/build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 40 bloques de prueba de `PlayerLogic` | Automática | Pendiente (Play en Studio) |
| Al entrar: pantalla negra con 4 frases y la cámara baja hasta el jugador; «Saltar» funciona | Manual | Pendiente |
| Aparece una pieza luminosa delante; al recogerla sale el mensaje con su nombre | Manual | Pendiente |
| La Mochila muestra la herencia sin botones de tirar; la Tienda y el Cronómetro no la ofrecen | Manual | Pendiente |
| El tutorial empieza en «entrenar» y la guía apunta a tu caminadora | Manual | Pendiente |
| Al exhibir un reloj, el HUD muestra «+X monedas/min» y las monedas suben poco a poco | Manual | Pendiente |

## 19. Pruebas de DEV-012 (ingreso cada 30 s)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática | Automática | **Ejecutada 2026-11-20: 0 errores** |
| Exhibir un Reloj de bolsillo (60): el HUD muestra +36 monedas/min y las monedas suben cada 10 s | Manual | Pendiente |

## 20. Pruebas de DEV-013 (HUD, ruleta, ajustes y carga)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática (`python game/tools/build.py`) | Automática | **Ejecutada 2026-11-20: 0 errores** |
| 43 bloques de prueba de `PlayerLogic` | Automática | Pendiente (Play en Studio) |
| HUD en el emulador de Studio (Test → Device: teléfono, tablet, PC): nada se superpone y los botones no tapan el salto | Manual | Pendiente |
| Atajos B / P / R / M / O en PC y cruceta en mando | Manual | Pendiente |
| Ruleta: «!» al entrar; girar anima y muestra el premio; segundo giro bloqueado | Manual | Pendiente |
| Ajustes: desactivar la guía la oculta; Tamaño Grande agranda el HUD; «Ver historia» repite la cinemática | Manual | Pendiente |
| Puesto de Carga: con carga 1 no se puede robar una segunda pieza en el mismo viaje; tras mejorar, sí | Manual | Pendiente |

## 21. Pruebas de DEV-014 (arte en el juego)

| Prueba | Tipo | Estado |
|---|---|---|
| Revisión estática y nombres de assets contra los FBX | Automática | **Ejecutada 2026-11-20: 0 errores; todos los nombres existen** |
| 47 bloques de prueba (43 `PlayerLogic` + 4 `AssetLibrary`) | Automática | Pendiente (Play en Studio) |
| Sin carpeta `Assets`: el juego se ve igual que antes (piezas provisionales) | Manual | Pendiente |
| Con `mdl_caminadora` en `ReplicatedStorage/Assets`: aparece en cada plot, apoyada en el suelo y mirando a la plaza | Manual | Pendiente (requiere importar) |
| Casas con modelo: se puede entrar por la puerta y robar | Manual | Pendiente |
| Con un ID en `Config.SOUND_IDS.robar`: suena al robar | Manual | Pendiente (requiere subir audio) |

## 22. Pruebas de DEV-015 (errores que impedían jugar)

| Prueba | Tipo | Estado |
|---|---|---|
| Búsqueda de cadenas sin cerrar en los 25 scripts de `game/src` | Automática (script) | **Ejecutada 2026-11-20: solo `Ui.luau:766`; corregida con `
`** |
| `build.py --check` detecta la cadena sin cerrar en el código anterior | Automática | **Ejecutada 2026-11-20: «Revisión fallida: 1 error»** |
| `build.py` con el arreglo | Automática | **Ejecutada 2026-11-20: sin errores; place generada** |
| `AssetLibrary.place` sin `parent` devuelve una copia viva (causa de «place apoya la base en el suelo») | Revisión de código | **Corregido y confirmado en Play (DEV-016, 2026-11-20)**: la prueba pasa |
| 47/47 pruebas en Play | Automática (Studio) | **Ejecutada 2026-11-20 (DEV-016): 47 correctas, 0 fallidas** con el código de `main` cargado en la place (versión 13) |
| Cliente: HUD, menús e historia inicial cargan sin errores en Output | Manual (Studio) | **Ejecutada 2026-11-20 (DEV-016)**: `BuildAWatchUI` e `Introduccion` cargan; Output sin errores |
| Origen de `rbxassetid://203785492` («Asset type does not match») | Investigación (Studio) | **No se repite** en el Play de DEV-016 (Output sin errores); no se buscó su origen |

### BUG-002 — El cliente no carga la interfaz (`Ui.luau:766: Malformed string`)

- **Gravedad:** crítica (bloquea jugar). **Origen:** `a644eac` (DEV-011). **Detectado:** ART-008 (Play en Studio). **Corregido:** DEV-015 (`dda2573`).
- **Causa:** salto de línea real dentro de una cadena entre comillas (texto de la pieza del legado). `build.py` no lo veía; ahora sí.

### BUG-003 — Falla la prueba «place apoya la base en el suelo»

- **Gravedad:** baja (solo la prueba; el juego siempre pasa `parent`). **Corregido:** DEV-015 (`dda2573`).
- **Causa:** sin `parent`, `AssetLibrary.dress` dejaba la copia dentro del ancla temporal y `place` la destruía con ella.

## 23. Pruebas de DEV-017 (jefe y zonas 2 a 5)

Play en la place oficial el 2026-11-20 con el MCP de Studio. Para ir rápido, el personaje se mueve por script (teletransporte); las reglas las valida el servidor.

| Prueba | Tipo | Estado |
|---|---|---|
| Zona 2 (velocidad mínima 18) con velocidad 19: robar | Manual (Studio) | **Ejecutada: correcta** (20 robos, persecución y guardado en la base) |
| Zonas 3, 4 y 5 con velocidad 19, saltando la puerta: robar | Manual (Studio) | **Ejecutada: el servidor rechaza** («Necesitas velocidad 22/28/34…») y la pieza no se entrega |
| Cronómetro: aportes suman puntos según la rareza (común 1, poco común 3) | Manual (Studio) | **Ejecutada: correcta** |
| Cronómetro: la pieza del legado no se entrega | Manual (Studio) | **Ejecutada: rechazada** |
| Cronómetro sin llegar a la meta (21/30): devolución de piezas | Manual (Studio) | **Ejecutada: devuelve las 19 piezas** |
| Cronómetro reparado (30/30): premio de 12 monedas por punto y cápsula con 20 puntos o más | Manual (Studio) | **Ejecutada: +360 monedas y +1 Cápsula de Latón** |
| Output durante la partida | Manual (Studio) | 47/47 pruebas; solo aparece «Asset content representation is being generated» para `tex_paleta` (129172292521580, subida en ART-013, aún en proceso en Roblox). Sin errores de código |

## 24. Pruebas de DEV-018 (iconos y sonidos)

Play en la place oficial (versión 17) el 2026-11-20 con los IDs de ART-013 en `Config`.

| Prueba | Tipo | Estado |
|---|---|---|
| `Config` de la place igual a `main` | Automática (hash) | **Ejecutada: idéntico** |
| Iconos del HUD cargan | Manual (Studio) | **Ejecutada: 6 imágenes del HUD con `IsLoaded = true`**; captura con Mochila, Premios, Ruleta, Robux y Ajustes visibles |
| Sonidos suenan | Manual (Studio) | ~~**Falla: BUG-004.**~~ **Resuelto en ART-016**; 10/10 *Success* (DOC-001, 2026-11-21) |

### BUG-004 — Los sonidos no tienen permiso en la experiencia

- **Gravedad:** media (el juego funciona, pero sin sonido). **Detectado:** DEV-018.
- **Causa:** los 10 audios los subió la cuenta zadiel799 y la experiencia (universo 10778093657) es de Lubu465. Los audios necesitan permiso explícito para usarse en una experiencia de otro dueño (las imágenes no).
- **Estado: RESUELTO.** Zadiel dio permiso de uso a los 10 audios con Open Cloud en ART-016 (10/10). Comprobado de nuevo el 2026-11-21 (DOC-001): 10/10 *Success* en Play. Para audios nuevos, ver [[PROMPT_PIEZAS_RELOJ_ZADIEL]] §11.2.
- **Arreglo (Zadiel, dueño de los audios):** Creator Dashboard → cada audio → *Permissions* → dar acceso a la experiencia 10778093657, o hacer clic en «compartir el acceso» en el Output de Studio con su cuenta. Otra opción: que Jhonn vuelva a subirlos con su cuenta y se cambien los IDs. Después, comprobar en Play.

## 25. Pruebas de DEV-019 (pases y productos de Robux)

| Prueba | Tipo | Estado |
|---|---|---|
| 15 pases y 7 productos creados en el universo 10778093657, a la venta y con su precio | Open Cloud (lista) | **Ejecutada 2026-11-20: los 15 pases aparecen con el precio de DEC-023**; los 7 productos se crearon con respuesta 200 |
| Scripts de la place = `main` (Config, GameData, PlayerLogic, prueba y Ui) | Automática (hash) | **Ejecutada: idénticos** |
| Pruebas automáticas, incluida la nueva de DEC-023 | Automática (Studio) | **Ejecutada: 48 correctas, 0 fallidas** |
| `buyProduct` abre la compra (Bolsa y Giro extra) | Manual (Studio) | **Ejecutada: «Abriendo la compra…»**; no se compró nada |
| `buyPass` con la cuenta dueña | Manual (Studio) | **Ejecutada: «Ya tienes el pase»**, porque el creador de la experiencia posee sus pases. Falta probar la compra con otra cuenta en un servidor real |
| `GetProductInfo` de Entrenamiento ×512 y Bolsa | Manual (Studio) | **Ejecutada: 1.199 R$ en venta y 25 R$** |

## 26. Pruebas de ART-015 (presentación visual, propuesta DEC-025)

Play en la place oficial el 2026-11-20, después de cargar los 8 scripts de `main` (`0b92ac5`): base comprobada y suma de control de cada resultado. Todavía sin guardar en Roblox.

| Prueba | Tipo | Estado |
|---|---|---|
| `build.py --check` y `rojo build` | Automática | **Ejecutada: sin errores** (101 `require` verificados; Rojo 7.7.1) |
| stylua y selene en `Vfx.luau`; selene en los archivos modificados | Automática | **Ejecutada: `Vfx` 0 errores y 0 avisos; el resto igual que en `main`** |
| Pruebas automáticas en Play | Automática (Studio) | **Ejecutada: 48/48** |
| Decoración por zona y torre | Servidor (Studio) | **Ejecutada:** torre en (0, 0, −70), sólida; 13/13 modelos nuevos colocados (81 setos, 15 topiarios, 7 álamos, 6 cipreses, 6 palmeras, 6 árboles redondos, fuente, estatua…) |
| Carteles | Servidor (Studio) | **Ejecutada:** 41 carteles, 5 de estación con icono; distancias 60 (20 casas), 70 (5), 80 (1), 90 (6 plots) y 120 (9). En la captura de la salida, sin superposiciones |
| `PreloadAsync` de los assets nuevos | Cliente | **Ejecutada: 31/31 Success** |
| HUD | Cliente | **Ejecutada:** `BuildAWatchUI` cargado, 8 bordes de latón y botones con icono (captura) |
| Efectos (`Vfx`) | Cliente | **Ejecutada:** cada efecto crea sus partes, el 4.º pedido seguido se ignora (límite de 3), una acción fallida no lanza nada y a los 2 s no queda ninguna parte. La estela aparece con botín y desaparece al guardarlo |
| Brillo por rareza | Cliente | **Ejecutada:** 60 piezas con etiqueta (42 Comunes, 13 Poco comunes y 5 Raras). Junto a un rubí Raro: 1 `Highlight` sobre su modelo |
| Rendimiento (`SceneAnalysisService`, cámara fija) | Cliente | **Ejecutada:** plaza 27.446 triángulos y 21 *draw calls*; salida 30.922 y 36; zona 5 3.962 y 12 |
| Consola | Studio | Sin errores de scripts. Siguen `rbxassetid://203785492` y **BUG-004** (3 sonidos sin permiso), que ya existían |

## 27. Pruebas de DEV-020 y DEV-021 (12 zonas, velocidad, dueño dormido, mejoras)

Play en la place oficial el 2026-11-21 con el MCP de Studio, con el código de `main` cargado (los 10 scripts cambiados, comprobados con hash). Place guardada como versión 25, sin publicar.

| Prueba | Tipo | Estado |
|---|---|---|
| Pruebas automáticas (incluidas las nuevas de DEC-024 y DEC-026) | Automática (Studio) | **Ejecutada: 50 correctas, 0 fallidas** |
| Mapa: 12 zonas, 48 casas, 12 puertas de velocidad | Manual (Studio) | **Ejecutada: correcto** |
| Ninguna pieza supera el límite de 2.048 studs (suelo, camino y muros en tramos) | Manual (Studio) | **Ejecutada: la más grande mide 2.044** · 2.938 piezas en total |
| Velocidad física: base 50 (barra en 50), casa 40, zona 52,5 | Manual (Studio) | **Ejecutada: correcto** |
| Dueño dormido: despierta a los 15 s dentro de la casa y persigue | Manual (Studio) | **Ejecutada: despertó a los ~15,7 s; atrapó al jugador y perdió el botín** |
| El botín trae monedas de la zona (zona 1: 10 por pieza) | Manual (Studio) | **Ejecutada: «Robaste 1 Resorte (Común) y 10 monedas»** |
| Puesto «Mochila y Carga» y botón «Velocidad» en el HUD | Manual (Studio) | **Ejecutada: existen** |
| Cinemática antes del tutorial con un jugador nuevo | Manual (Studio) | **Pendiente:** verificada por código (el tutorial espera a `introDone`); falta verla con una cuenta nueva. Ver [[Recomendaciones-Claude]] R-005 |
| Barra deslizante con ratón, táctil y mando | Manual | Pendiente (necesita una persona) |

## 28. Pruebas de DEV-022 (mejoras nuevas) y cinemática con datos reiniciados

Play en la place oficial el 2026-11-21 (versión 27, sin publicar). Antes se borraron los datos guardados de la cuenta de Jhonn (R-006).

| Prueba | Tipo | Estado |
|---|---|---|
| Pruebas automáticas, incluida la nueva de DEC-027 | Automática (Studio) | **Ejecutada: 50 correctas, 0 fallidas** |
| Jugador nuevo: la cinemática muestra los 4 textos de la historia | Manual (Studio) | **Ejecutada: correcta** (R-005 cerrada) |
| El tutorial no aparece hasta recoger la pieza del legado y entonces empieza en el paso 1 | Manual (Studio) | **Ejecutada: `tutorial=false` durante la introducción; tras recoger la pieza, paso 1/6** |
| Plot con 4 vitrinas y mochila de 60 (+20 del pase de creador = 80) | Manual (Studio) | **Ejecutada: correcto** |

## 29. Pruebas de DEV-023 (reinicio de la zona cada 5 min, rarezas y avisos)

Play en la place oficial el 2026-11-21 (versión 28, sin publicar).

| Prueba | Tipo | Estado |
|---|---|---|
| Pruebas automáticas (incluida la de las 12 rarezas) | Automática (Studio) | **Ejecutada: 51 correctas, 0 fallidas** |
| 144 piezas en las 48 casas al empezar | Manual (Studio) | **Ejecutada: correcto** |
| Aviso y cuenta atrás 30 s antes del cierre | Manual (Studio) | **Ejecutada: aviso a los 266 s y cuenta atrás «La zona se cierra en 29 s»** |
| Al cerrar: el jugador que estaba en la zona vuelve a la plaza y las puertas quedan sólidas | Manual (Studio) | **Ejecutada: de z = 300 a z = −32; puerta sólida** |
| Reapertura a los 10 s con piezas nuevas | Manual (Studio) | **Ejecutada: cerrada a los 297 s, reabierta a los 307 s, 144 piezas** |
| Aviso de pieza Mítica o superior | Manual | **Pendiente:** con las piezas actuales (hasta Legendario) no salta; se probará con las piezas nuevas (DEV-025) |
| El botín se guarda al volver por el cierre | Manual | **Ejecutada en DEV-027 (§33)** |

## 30. Pruebas de DEV-024 (Dinero ×2, VIP y ganancia offline)

Play en la place oficial el 2026-11-21 (versión 29, sin publicar).

| Prueba | Tipo | Estado |
|---|---|---|
| Pruebas automáticas (incluida la de DEC-030: ×2, VIP y offline de 4 h / 8 h) | Automática (Studio) | **Ejecutada: 52 correctas, 0 fallidas** |
| Pase Dinero ×2 a la venta por 249 R$ | Manual (Studio) | **Ejecutada: `GetProductInfo` correcto** |
| Atributo VIP para la etiqueta del chat (cuenta creadora) | Manual (Studio) | **Ejecutada: `VIP = true`** |
| Multiplicador de monedas con mascota suprema + VIP + Dinero ×2 | Manual (Studio) | **Ejecutada: ×2,436 (1,015 × 1,2 × 2)** |
| Etiqueta [VIP] visible en el chat | Manual | **Prefijo comprobado en DEV-027 (§33)**; falta verlo en pantalla |
| Ganancia offline real al volver a entrar con relojes exhibidos | Manual | **Ejecutada en DEV-027 (§33)** |

## 31. Pruebas de DEV-025 (piezas de reloj, 12 rarezas y mesa de armado)

Play en la place oficial el 2026-11-21 (versión 32, sin publicar).

| Prueba | Tipo | Estado |
|---|---|---|
| Pruebas automáticas (5 nuevas de DEC-028: armar, pieza ajena, valores y mejor reloj, tirada por zona, robar/vender/Legado) | Automática (Studio) | **Ejecutada: 52 correctas, 0 fallidas** |
| Piezas en las casas al iniciar | Manual (Studio, servidor) | **Ejecutada: 144 piezas de reloj (79 Común, 39 Poco común, 17 Raro, 3 Épico, 4 Legendario, 1 Mítico, 1 Celestial); luz solo en 26 (Raro o más); 0 piezas antiguas fuera del Cronómetro** |
| Armar con 1 pieza ajena (Cronógrafo con piezas Raras y unas manecillas de pulsera) | Manual (Studio, servidor) | **Ejecutada: «Cronógrafo (Poco común) · 1 pieza(s) ajena(s)»** |
| Mesa de armado en el cliente (marcos, orden, bandeja, vista previa, botón ARMAR) | Manual | **Ejecutada en DEV-026 (§32)** |
| Aviso arriba de la pantalla con piezas Míticas o mejores | Manual | **Evento comprobado en DEV-027 (§33)**; falta verlo en pantalla |
| Piezas antiguas durante el Cronómetro y que desaparezcan al repararlo | Manual | **Ejecutada en DEV-026 (§32)** |
| Relojes guardados antes de DEC-028 (Común, sin ajenas) | Automática | **Ejecutada en la prueba de valores** |

## 32. Revisión de mecánicas de DEV-026 (mesa, 12 relojes de lujo y recorrido completo)

Play en la place oficial el 2026-11-21 (versión 34, sin publicar). Las acciones se lanzaron como el jugador real, con los mismos remotes del cliente (`Action`, `State`, `Notify`) y los `ProximityPrompt` de verdad. Studio da todos los pases a la cuenta creadora, así que la mochila marca 80 (60 + 20 del pase).

| Mecánica | Resultado |
|---|---|
| Pruebas automáticas | **52 correctas, 0 fallidas** |
| **BUG: la mesa se cerraba sola** | **Causa:** el cliente tomaba la mesa de un plot libre (a 148 studs) y el control de distancia cerraba el panel. **Arreglado:** ahora sigue abierta tras 6 s junto a la mesa propia (captura del panel correcta) |
| 12 relojes de lujo por zona | **Correcto:** cada zona solo tiene su exclusivo (Z1 Omigo Lunamaster … Z12 Jacobo y Cía. Astronomía) junto a los generales |
| Robar y guardar el botín | **Correcto:** 7 robos en las zonas 1 y 2; cada uno se guarda al volver a la base con sus monedas |
| Armar en la mesa (remote real) | **Correcto:** bolsillo con 2 piezas ajenas → «Reloj de bolsillo (Común) · 2 pieza(s) ajena(s)» |
| Exhibir y retirar en el plot | **Correcto** |
| Vender reloj y pieza suelta en la tienda | **Correcto** |
| Mejoras: vitrinas, caminadora (plot) y carga | **Correcto** (cada una solo en su sitio) |
| Mascotas: cápsula y equipar las mejores | **Correcto** |
| Premio diario, ruleta, premio por tiempo y abrir cápsula | **Correcto** (el diario no se repite el mismo día) |
| Ajuste de velocidad para correr (30) | **Correcto:** WalkSpeed 30 en la base |
| Caminadora del plot | **Correcto:** entrena y sube la velocidad; se para al volver a pulsar |
| Puertas de velocidad | **Correcto:** abiertas hasta 10K con 24K de velocidad; todas cerradas durante el reinicio de zona |
| Dueño dormido | **Correcto:** despierta a los 15,7 s, atrapa a los 17,2 s y se pierde el botín |
| Cronómetro averiado | **Correcto:** a los 90 s salen 48 piezas antiguas (1 por casa); entregar suma puntos (1/30); al terminar desaparecen |
| **BUG: el reinicio de zona no renovaba las piezas antiguas** durante la avería | **Arreglado** en `HouseService.resetAll`. Sin prueba en Play: hace falta que coincidan el reinicio y la avería |
| Pieza del legado | Correcto: pide estar en la plaza (por diseño) |

**Detalles menores vistos (sin cambiar):** el aviso de robo muestra las monedas sin multiplicar («y 10 monedas») y al guardar se cobran ya multiplicadas («+32»); y algunos textos dicen «+1 piezas». Los dejo anotados para una tarea de textos.

## 33. Pruebas de DEV-027 (textos del botín y pruebas que no necesitan a una persona)

Play en la place oficial el 2026-11-21 (versión 35, sin publicar), con el jugador real: remotes del cliente y `ProximityPrompt` de verdad.

| Prueba | Resultado |
|---|---|
| Pruebas automáticas (con la nueva de DEV-027) | **53 correctas, 0 fallidas** |
| Aviso de robo con las monedas que se cobrarán | **Correcto:** «Robaste 1 × … y 32 monedas» y al guardar «+1 pieza y +32 monedas» |
| Plurales («1 pieza» / «2 piezas») | **Correcto** en guardar, atrapado y caída |
| Límite de carga por viaje | **Correcto:** con capacidad 2, la tercera pieza se rechaza con su aviso |
| Cierre de zona con botín encima | **Correcto:** a los 5 min te lleva a la base y guarda el botín |
| Avisos de piezas Míticas o mejores | **Correcto (evento):** al renovar la zona llegan con rareza, pieza y zona. Los de las piezas creadas al iniciar el servidor llegan antes de que entre nadie (es normal). **Mejora posible:** a veces llegan 4 o 5 a la vez |
| Etiqueta [VIP] en el chat | **Correcto (mensaje):** el prefijo llega como «[VIP]» dorado delante del nombre. La ventana del chat no sale en las capturas: falta verlo en pantalla |
| Ganancia offline | **Correcto:** reloj exhibido (45/min × 3,2 de multiplicador), ~1,9 min fuera → «Mientras no estabas, tu plot ganó 136 monedas (0 h 1 min)», el 50 % esperado |
| Reinicio de los datos de Jhonn | **Hecho:** clave `player_2311077683` borrada; al entrar, 0 monedas, nivel 1, sin piezas y la cinemática pendiente. Se volvió a borrar tras la prueba |
| BUG-004 (sonidos) | **Resuelto** (lo hizo Zadiel en ART-016). Comprobado en DOC-001: 10/10 sonidos *Success* con `PreloadAsync` en Play |

## 34. Pruebas de ART-016 (resto de UI-UX §12)

Play en la place oficial el 2026-11-21 con los 4 scripts de `main` cargados (`GameData`, `PlotService`, `Ui` y `Vfx`): base comprobada y suma de control; `Ui` coincide byte a byte con el repositorio. Todavía sin guardar en Roblox.

| Prueba | Tipo | Estado |
|---|---|---|
| `build.py --check` y `rojo build` | Automática | **Ejecutada: sin errores** (111 `require`) |
| selene | Automática | **Ejecutada:** `Vfx`, `PlotService` y `GameData` sin errores ni avisos; `Ui` igual que en `main` (1 error y 11 avisos que ya existían) |
| Pruebas automáticas en Play | Automática (Studio) | **Ejecutada: 53/53** |
| Ajuste «Efectos visuales» | Automática (lógica) | **Ejecutada:** por defecto 1, admite 0 y rechaza 7 («Valor no válido») |
| Con efectos / sin efectos | Cliente | **Ejecutada:** subir de nivel crea 3 partes con efectos y 1 sin ellos (solo el destello con su luz). Sin efectos no hay estela aunque se lleve botín, ni brillos de rareza |
| Carteles de vitrina y aro de rareza | Cliente (vitrinas de prueba locales) | **Ejecutada:** propia, con cartel visible y aro del color de su rareza (Legendario, naranja); ajena, sin cartel ni aro |
| Rótulo de la puerta de zona | Cliente | **Ejecutada:** con velocidad 75 (la zona 1 pide 100) se ven los 12 rótulos, como corresponde. Al alcanzar la velocidad de una puerta, su rótulo se oculta (se calcula en `updateGates`) |
| Nombres de mascota | Cliente | Solo el jugador local: los nombres de sus mascotas siguen visibles. Ocultar las de otro jugador necesita 2 clientes y **queda sin probar** |
| Panel de estado plegable | Cliente (clic real) | **Ejecutada:** el botón pasa de «-» a «+» y la tarjeta baja de 4 líneas a 1 (captura `studio_art016_hud_plegado.png`). Corregido: los símbolos ▾/▸ no existen en Gotham y salían como «□» |

## 35. Pruebas de ART-019 (renovación visual de la lobby, estaciones, plots y cliente)

El 28 de diciembre de 2026 se confirmó que los seis scripts de ART-030 ya estaban integrados en la versión 114. Se corrigió Vfx y se guardó la versión 118 sin publicar. Las 85 fuentes coinciden con game/src.

| Prueba | Entorno | Resultado |
|---|---|---|
| build.py --check y RunTests | Local y Play | 265 dependencias verificadas, aviso conocido de PlayerModule dinámico en Intro. 118/118 en PC y 118/118 en móvil simulado. |
| Plaza y salida | PC e iPhone 17 Pro simulado | Inspección de plaza, señalización, portal y estaciones. Movimiento en 7 elementos giratorios, 14 segmentos de flecha y 23 plataformas. Cinco aros de estación y seis plataformas de cada tipo en las bases. |
| Propiedad | StudioTestService con dos clientes y perfiles sin guardado | Cada cliente identificó 4 bordes propios cian, 4 ajenos dorados y 16 libres apagados. Se exhibió un reloj por perfil mediante PlayerLogic.display y PlotService.refresh. En ambos clientes el cartel y el aro solo aparecieron en la vitrina propia. |
| Preferencias de vitrina | Copia de Vfx en Play, con actualización de propiedad invocada en cada cambio | Los aros ya creados conservaban el estado anterior. Ahora se reconstruyen al alternar efectos. Común sin luz, Raro con una luz, Mítico y Atemporal con una luz y un emisor. Al desactivar se conservan las luces y desaparecen los emisores. Al reactivar vuelve uno por aro de esas dos rarezas. |
| Ganancias y botones | PC y teléfono simulado | Venta y entrenamiento con PlayerLogic sobre datos temporales y aumento de XP. Avisos de +2,1K, +10 Vel y nivel 6. Máximo de cuatro avisos, cero tras 1,35 s y cero al desactivar. En Ajustes, Cambiar con gradiente pasó de 1 a 1,04 y volvió a 1 al quitar el foco. |

El ensayo de avisos aisló la carpeta de la copia de Vfx para excluir el ingreso pasivo de la sesión. Se usó teclado y selección programática, sin compras ni mando físico. iPhone 17 Pro horizontal de 874 × 402, calidad 21, sin simulación de memoria. Se restauraron dispositivo predeterminado y calidad automática. Se retiraron las sondas temporales. La revisión estética del equipo sigue disponible antes de publicar.

## 36. Estado de pruebas tras liberar reservas (DOC-006, 2026-12-23)

Jhonn liberó las reservas de ART-018 y ART-019 («Cancelada» en [[ACTIVE_TASKS]]). **No se ejecutó ninguna prueba nueva en Studio ni en Play en DOC-006**; se conserva el registro de **53/53** de la place guardada (versión 35, §34) y siguen pendientes:

| Prueba | Tipo | Estado |
|---|---|---|
| ART-019 / DEC-032 (§35), en PC y móvil | Studio / Play | Pendiente en DOC-006. Verificación completada el 28 de diciembre de 2026. Ver §35. |
| DataStores con *Enable Studio Access to API Services* | Studio / servidor | **Pendiente** |
| Compra real de pase/producto con otra cuenta | Servidor real | **Pendiente** |
| Servidor real con segunda cuenta (texturas, guardado, mascotas ajenas, `[VIP]`) | Servidor real | **Pendiente** |
| Cinemática inicial con jugador nuevo (R-005) | Play | **Pendiente:** si se aprueba DOC-004, probar la nueva cinemática |
| Aviso de piezas Míticas, piezas antiguas del Cronómetro y `HouseService.resetAll` | Play | **Pendiente** |
| Si se aprueba [[Propuesta-Arranque-y-Casas]] (DOC-004) | Play / PC / móvil | **Por definir:** 5 piezas/casa en muebles distintos, temporizador de 30 s, carga 1→3 y banner agrupado Mítico+ de 3 s |

## 37. ART-022 · Integración del legado en Studio · 2026-12-25

- En la place oficial abierta en v62 se verificó Intro contra el repositorio antes de editar. Se retiró StarterPlayer.StarterPlayerScripts.CorteLunar. Los tres modelos de Corte Lunar en ReplicatedStorage no contienen scripts, Animation ni KeyframeSequence.
- Play en PC y simulador iPhone 17 Pro, 874 × 402, LandscapeSensor. RunTests dio 53 correctas y 0 fallidas en ambos. Se observaron caída, apertura, corona y guía señalando al portal. Se restableció el simulador a default.
- En PC, dos llamadas consecutivas a Intro.replay crearon una sola interfaz. Al pulsar Saltar se cerró, sin pieza nueva y con cámara Custom. También se comprobó la salida normal. Queda por probar el flujo completo con perfil nuevo y entrega real.
- Guardado de Studio v65 sin publicar. Verificada la coincidencia de Intro, LegacyGeometry y LegacyScene con los archivos locales. La verificación no cubre otros scripts de main pendientes de sincronización, en particular ART-019.
- build.py --check dio 115 require verificados y cero errores. Sigue el aviso del PlayerModule dinámico de Intro, línea 35.
- Inventario parcial ART-018 en ReplicatedStorage.Assets con 72 piezas pz_. Sin elementos de los 7 iconos, 7 texturas de efectos y 14 sonidos nuevos por nombre. forgegui.py validó un manifiesto temporal de los 28 archivos locales, cero errores y 42 avisos por ID y permisos de audio pendientes. Sin carpeta de subida autorizada. No se subieron archivos.

- Prueba aislada en Play con una copia de Intro y una función local de prueba en lugar del remoto. Dos estados introDone=false seguidos y Saltar produjeron una sola pieza. La pulsación simulada de E no activó el aviso en la ubicación del perfil existente. Al mantener pulsado el ProximityPrompt mediante InputHoldBegin/End se registró una sola solicitud claimLegacy legacy. Con introDone=true se eliminó la pieza. No se probó una entrega real.

- Corrección en v65. E activaba la caminadora próxima y la velocidad del perfil de prueba pasó de 103 a 121, persistente al volver a Play. Se desplazó la pieza a un lado y se asignó F a su aviso en teclado. En la repetición con copia temporal, F produjo exactamente una solicitud simulada y no activó la caminadora. RunTests 53/53. No se modificaron los datos manualmente.

## 38. ART-023 · Vista previa de relojerías y HUD · 2026-12-25

- Studio, place 84500108687089, guardado v68 sin publicar. Atelier y AtelierGeometry coinciden con el repositorio. No se reemplazaron los seis scripts que difieren por ART-019. La vista previa usa RunService:IsStudio().
- Play en PC y simulador iPhone 17 Pro horizontal (874 × 402). RunTests 53 correctas y 0 fallidas en ambos. Revisados el acceso al taller, la torre, los puestos y el portal en PC. Apertura de Mochila y Ajustes en ambas vistas y Premios en móvil. Cierre del menú comprobado en PC. Restaurado el simulador a default.
- Se corrigieron la intersección entre dinero y objetivo, el sentido de los chevrones y el solapamiento de Ajustes con el salto táctil. Los seis plots conservaron sus tres ProximityPrompt principales. De 2017 piezas nuevas, todas ancladas y ninguna con CanCollide, CanTouch o CanQuery.
- build.py --check sin errores, 116 require verificados. Persiste el aviso previo de Intro.luau:35. Falta medir rendimiento en móvil físico y revisar con varios jugadores y tamaños de interfaz. Sin publicación ni aprobación de la propuesta.

## 39. ART-024 · Casas y ambientación de las doce zonas · 2026-12-25

- Place 84500108687089 guardada en Studio v70 sin publicar. Se comprobó la coincidencia de Districts y DistrictsGeometry con el repositorio.
- Play en PC e iPhone 17 Pro simulado en horizontal. RunTests 53 correctas, cero fallidas en ambos. Se restableció el simulador a default.
- Se desplazó la cámara por las dos filas de cada zona, sin trasladar al personaje. Aparecieron las 48 casas y se contaron 144 objetos PiezaRobable con 144 ProximityPrompt. Máximo observado de ocho modelos de detalle activos. Ninguna pieza decorativa de las casas con colisión, contacto, consulta o sin anclar. Ningún centro de pieza decorativa en el volumen central comprobado de la puerta.
- Se apartaron las farolas decorativas cercanas al eje de los accesos. Comprobación final en móvil y PC sobre 446 farolas, ninguna a menos de seis studs en Z del centro de las entradas. Verificada visualmente la Zona Residencial en móvil.
- build.py --check sin errores, 118 require verificados y aviso previo de Intro.luau:35. No se probó el recorrido corriendo, una persecución real, el rendimiento en teléfono físico ni el multijugador.

## 40. QA-001 · Robo y entrega de botín · 2026-12-26

- Play individual en PC, lugar 84500108687089 v72. Tras ART-024 se situó al personaje delante de cada casa y se comprobaron 48 entradas y salidas caminando. Doña Rosa salió a la calle y alcanzó al jugador. En otra prueba Don Tomás dejó de perseguirlo al volver a la base.
- Con datos temporales y los ProximityPrompt de zona 1, la primera entrega trasladó una pieza a la mochila y acreditó 10 monedas. Se situó al personaje en la base para comprobar el depósito.
- El segundo viaje dejó una pieza y 10 monedas en tránsito. Con la carga llena, el intento de recoger otra pieza dejó el objeto en la casa. La captura vació el botín y conservó la pieza y las 10 monedas guardadas.
- Al morir con otra pieza, solo se perdió la carga pendiente. Tras reaparecer se conservaron la pieza y las 10 monedas anteriores. Se restauró el acceso al perfil original.
- RunTests pasó de 53 a 55 correctas, cero fallidas, con Loot.spec cargado temporalmente en Play. Sin publicación. Quedan multijugador y móvil físico.

### ART-029 · Presentación y escenario · 2026-12-26

- Zadiel · Revisión de Jhonn · Cuenta A. Place 84500108687089 guardada sin publicar. Dispositivo predeterminado restaurado tras la prueba.
- RunTests en PC y en iPhone 17 Pro simulado dio 64 correctas y cero fallidas por sesión. Incluye Loot y Rewards. La prueba de perfil serializa JSON y ejecuta reconcile en memoria. No verifica persistencia entre servidores.
- Copia temporal de ActionService en Play con perfil y dependencias simulados. 18 armados, cuatro aperturas y tres compras con monedas entregaron la clave correspondiente. Los reintentos sin piezas, cápsulas o saldo no entregaron premios. La Cósmica rechazó monedas. Sin compras de Robux.
- Eventos de presentación simulados en PC. Se validaron los nombres de 18 relojes y nueve mascotas y la eliminación de la pantalla al terminar. Las nueve mascotas pasaron de reposo a estela y de vuelta a reposo. Tres anclas temporales activaron seis estelas en PC y móvil simulado.
- El recorrido de cámara en móvil simulado detectó 48 interiores, máximo dos simultáneos. Ninguna pieza de Scenery de la muestra final tenía colisión, consulta o toque activos. Tres emisores visibles en Casa1. Se verificó el movimiento de la bota con un dueño de prueba desplazado por script. El ensayo con MoveTo por sí solo no confirmó la marcha. Pendiente observar una persecución real con varios clientes.
- build.py --check validó 129 require y avisó del módulo dinámico en Intro.luau. auditar_recursos.py verificó 30 archivos locales sin ID directo en Config. Falta verificar permisos y reproducción de recursos en Roblox, persistencia remota, compras, VIP, rendimiento físico y multijugador.

### ART-030 · Taller y búsqueda · 2026-12-26

Zadiel, Cuenta A. Revisor Jhonn. Studio guardado sin publicar. Comparación de 21 scripts con el repositorio por suma de comprobación del texto normalizado. Dispositivo predeterminado restaurado.

- PC e iPhone 17 Pro simulado. RunTests dio 67 correctas y cero fallidas por sesión. build.py --check verificó 132 require y dejó el aviso dinámico de Intro.luau sobre PlayerModule. Se detectó y corrigió por consola un salto de línea literal en Interiors que el análisis estático no vio.
- DEC-032. Los seis scripts partían de la versión anterior a 81d7080. Se integraron los de main. Siete elementos giratorios, 14 chevrones, 23 pads, 24 bordes de plot y cuatro propios. Giro observado y cuatro minuteros en movimiento. Inspección visual de plaza, Criadero, HUD, aviso e interiores. Falta validar todos los popups con transacciones reales y comparar propietarios con una segunda cuenta.
- DEC-033. 48 casas, 384 muebles y 240 piezas, cinco por casa sin repetir mueble. Con HouseService.setBossParts(true) aparecieron 48 antiguas adicionales. resetAll renovó las normales y mantuvo las antiguas, que se retiraron al desactivar el evento. Una muestra cambió la selección en 47 casas, otra en 48. Repetir una selección por azar es válido.
- En la simulación móvil se observó al dueño 0,28 s después del vencimiento del contador, la persecución, captura y expulsión. Cambio de casa y borrado del contador comprobados en ambos modos. Los reinicios de PC dieron avisos agrupados de 4 y 8 piezas durante 3,00 s. En móvil 4 piezas en 3,05 s. Se validó el recuento contra las etiquetas del servidor.
- Una copia local de Intro con estado inicial simulado reprodujo PlazaLegado, generó y retiró la pieza sin enviar solicitudes. Tres mascotas repetidas equipadas mostraron un rótulo fuera y ninguno en la casa. Prueba con fallo deliberado de EditableMesh en una copia temporal, 9/9 modelos de respaldo. Modo reducido forzado sin estelas ni emisores activos. Recorrido de las 48 casas en PC con máximo dos interiores simultáneos. No representa el rendimiento de un teléfono real.
- En sesiones sucesivas se comparó por lectura sin caché el bloqueo de sesión, XP, relojes, mascotas, cápsulas y mejoras de DataStore con los datos cargados. Coincidieron los seis controles. La revisión automática rechazó forzar saveNow sobre datos reales y no se realizó esa escritura. No demuestra persistencia de cambios nuevos entre servidores.
- Sin directorios de subida aprobados en Studio. Continúan locales los 30 recursos de ART-029. Pendientes multijugador, móvil físico, compras reales, VIP y validación fuera de Studio. No se cambiaron permisos.

### DEV-028 · Primer reloj y regreso a la base · 2026-12-26
- Cuenta A. Zadiel, revisión de Jhonn. Place guardada sin publicar y dispositivo predeterminado restaurado. Los cuatro scripts coinciden por suma de comprobación normalizada.
- RunTests 75/75 en PC y simulación iPhone 17 Pro. Análisis estático sin errores, 138 require verificados y aviso dinámico previo en Intro. Gameplay.spec recorre legado, entrenamiento, cinco depósitos con clases repetidas, búsqueda restante, armado, venta, segundo armado, exposición y mejora en memoria. Incluye 18 modelos, pérdida de carga, mochila llena y venta tras exhibición.
- En Play el objetivo local detectó caja y manecillas pendientes. Se observó la ruta salida → puerta → pieza. En una copia del cliente con inventario temporal, Completar marcos dejó el gasto pendiente y Armar reloj ejecutó el armado con éxito en PC y móvil simulado. La venta temporal de tres relojes en PC acreditó las 186 monedas mostradas. Se comprobó la dirección de salida con carga llena y la supresión de la guía al simular el ajuste desactivado.
- Las pruebas aisladas sustituyen la llamada remota por lógica en memoria. Falta recorrer el tutorial con una cuenta nueva en un servidor multijugador y validar comodidad táctil en móvil físico.

### DEV-029 · Persecuciones y cobertura · 2026-12-26
- Cuenta A. Zadiel, revisor Jhonn. Guardado en Studio sin publicar. Los cuatro scripts revisados coincidieron con el repositorio por suma de comprobación normalizada. Dispositivo predeterminado restaurado.
- 81 correctas y cero fallidas en PC y en iPhone 17 Pro simulado. build.py --check verificó 144 require sin errores. Aviso previo por carga dinámica en Intro.luau. Pursuit.spec incluye geometría temporal, prioridad de la base, tiempo, distancia, movimiento directo y pérdida de botín mixto en memoria. Se preservaron saldo y piezas guardadas, sin doble pérdida.
- En Play con personaje sin botín se adelantó el tiempo de visita en pruebas temporales y se situó al jugador a un lado de la pared y al dueño al otro. Separación inicial aproximada de 3,9 studs frente al alcance de 4,5. El dueño cruzó por la puerta y alcanzó al jugador por el exterior. En otra prueba siguió al personaje hasta la segunda casa. Se comprobaron también expulsión, cancelación al llegar a la base y resetAll durante la reacción.
- Repetición móvil sin adelantar la visita. Dormido, alerta, despertar y proximidad aparecieron en orden. El dueño apareció 0,06 s después del límite en esa muestra. Los ensayos de desplazamiento usaron posiciones programadas. No cubren dos jugadores reales, conexión lenta ni hardware móvil.

### UI-010 · HUD, ruleta, marcha, tienda y mochila
26 de diciembre de 2026. Zadiel y revisión de Jhonn. [[UI-UX#UI-010 · Rediseño de Build a Watch · 26 de diciembre de 2026|Contrato de interfaz]].
- Studio 84500108687089 en Play, escritorio e iPhone 17 Pro simulado. 86 pruebas correctas, 0 fallidas en ambos. Tras el último ajuste de miniaturas se repitió escritorio. Se detuvo Play, se restauró el dispositivo por defecto y se guardó sin publicar. 21 fuentes verificadas con el árbol local, ignorando finales de línea. 179 require comprobados, aviso previo por carga dinámica en Intro.luau:35.
- B, V, P, R, M y O abren las vistas. Corregidos el conflicto de O con la cámara, el cambio desde ruleta y el botón de salto tapado por el dock. Se probó cierre con X, clic exterior y Escape. Escape también abre el menú de Roblox. Ruleta, tienda, mochila y marcha caben en la simulación horizontal.
- Datos de prueba en memoria. El séptimo premio quedó a menos de un píxel del eje del puntero tras el giro, sin consumir giros reales. Confirmación de desmontaje devolvió originales. Control de marcha ajustado a 28, bloqueo activado y segundo intento de cambio ignorado.
- Interface.spec verifica siete ángulos, agrupación única, guardar y retirar de vitrina, rearmado sin nuevos premios, venta, espacio, reloj sin receta y límite de velocidad.
- Pendiente de QA física con mando, teléfono y medición de rendimiento. Sin compras de Marketplace, publicación ni cambios de permisos.

### DEV-030 · 26 de diciembre de 2026
Estado comprobado en Studio 84500108687089, guardado sin publicar. 92/92 en escritorio y simulador iPhone 17 Pro, 192 require verificados y un aviso previo de Intro. 11 fuentes coincidentes. Catálogo de 16 pases y 7 productos consultado con la sesión de prueba. 22 botones de tienda y 1 de ruleta con precio. No acredita otras regiones ni una compra.
- Commerce.spec incluye cotizaciones, política, reintento de recibo, inventario lleno, saldo y migración. Con UI temporal restringida, giro diario activo y compra de extra, cápsula cósmica y apertura de cápsula de pago desactivadas.
- Copia aislada de DataService con almacén en memoria. Rechazó confirmar en perfil temporal o bloqueo ajeno. Al solapar guardado y salida terminó sin bloqueo. El aviso de PruebaEnMemoria es intencionado.
- Falta validación física y, solo con autorización, compra real. No se modificaron precios ni permisos.

### DEV-031 · Primera partida · 2026-12-26
Studio 84500108687089, guardado sin publicar. Escritorio e iPhone 17 Pro simulado con 92/92 pruebas. Revisión estática de 193 require. Queda el aviso de carga dinámica del PlayerModule en Intro. Dos fuentes cotejadas.
- En Play, una copia del módulo Intro recibió un perfil nuevo en memoria y una función de recogida local con PlayerLogic.claimLegacy. Sin modificar el inventario de la cuenta. Se verificaron las cuatro frases, la vista PlazaLegado, restauración de cámara, HUD y avisos, recogida con F y repetición sin nueva entrega. La pieza quedó a seis unidades del punto de aparición aunque el personaje inicial de prueba estaba en su parcela.
- En móvil simulado se comprobó la presentación, Saltar y el botón táctil. Una pulsación de 100 ms no entregó pieza. Una de 850 ms entregó una, restauró controles y retiró el objeto. También se probó el salto por teclado.
- Este ensayo cubre la presentación de R-005. Sigue pendiente una cuenta nueva real con reconexión y la comprobación física del mando. El guion, la caja y el NPC siguen sujetos a revisión. No se cambiaron las reglas de recompensa.

### QA-002 · Botín compartido · 2026-12-26
Studio 84500108687089. Play de escritorio y simulación iPhone 17 Pro con 96 pruebas correctas, 0 fallidas. Tres fuentes verificadas. Guardado sin publicar y simulador devuelto al modo de escritorio. Validación estática de 199 dependencias. Aviso previo en Intro.luau por el PlayerModule dinámico.

- Loot.spec comprueba competencia por una pieza común y una antigua, mochila llena, reinicio, velocidad de zona, altura, distancia, cierre y orden de visitantes. El personaje nuevo con 75 de velocidad no entra en la primera zona, que requiere 100. Se entrenaron los perfiles de los ensayos válidos.
- En el servidor de Play se copió un hueco de cada casa y dos perfiles en memoria solicitaron su mismo objeto en orden. El primer ensayo con velocidad 1e12 dio 40/48 por los límites de las dos últimas zonas. Con 1e14 se obtuvo una sola entrega y ninguna copia en 48/48 casas, tanto en escritorio como con emulación móvil. Los objetos originales se conservaron.
- Durante una avería simulada se contaron 240 piezas de reloj y 48 antiguas antes y después de resetAll. Ninguna entrega con la referencia antigua ni durante el cierre. Al desactivar la avería quedaron 240 y 0. La prueba no simula la latencia de dos clientes conectados.
- Pendiente repetir desde dos cuentas reales con latencia de red, temporizadores visibles y reconexión.

### DEV-032 · Caminadora · 2026-12-26
Studio 84500108687089 guardado sin publicar tras verificar seis fuentes y restaurar el simulador. 100/100 en escritorio e iPhone 17 Pro simulado. 209 dependencias comprobadas. Permanece el aviso de PlayerModule dinámico en Intro.
- Training.spec verifica sesiones breves, cálculo de la primera puerta y mejora, mascotas y pases sin acumulación, doce zonas y tope.
- TrainingService con personaje y perfil en memoria. Detener a los 350 ms no otorgó entrenamiento. Reiniciar durante 1,25 s otorgó un único intervalo. Al simular distancia excesiva se detuvo sin otro pago.
- HUD de prueba con velocidad 98. Se mostraron 92% del tramo 75–100, tasa 0,5 y cuatro segundos restantes. En ambos tamaños Parar dio la solicitud stopTraining y cerró el panel con la respuesta simulada. No se usó el perfil de la cuenta para entrenar.
- Comparación en memoria de niveles, coste de mejoras y pases en [[Economia-y-Progresion]]. No hubo compras reales.

### DEV-033 · Vitrinas y progresión · 2026-12-26
104/104 pruebas en PC e iPhone 17 Pro simulado. Studio 84500108687089 guardado sin publicar. Cinco fuentes comprobadas. El validador estático verificó 214 dependencias con el aviso anterior en Intro por la carga de PlayerModule.
- Museum.spec cubre cotización con bonos, fracciones de ingreso, recetas de ambas piezas, estado obsoleto, capacidad y longitud de los pares de claves del catálogo.
- En una copia temporal de Ui se utilizaron datos locales y un sustituto de Action que ejecutó PlayerLogic.swapDisplay. Con cuatro vitrinas ocupadas, se recorrieron dos opciones de retirada. Se comprobó que cancelar no emitía una acción y que confirmar movía una unidad en cada dirección. Prueba de pestañas en móvil. Sin modificar el perfil real. Falta prueba de red con dos cuentas.
- 180 simulaciones económicas en memoria. El método, supuestos y resultados están en [[Economia-y-Progresion]].

### DEV-034 · Rutas de botín · 2026-12-26

- Studio 84500108687089, guardado sin publicar. 108/108 tanto en PC como en iPhone 17 Pro simulado. Cuatro pruebas nuevas en Routes.spec. El primer ensayo mostró que redondear dos veces ocultaba diferencias inferiores a un segundo. Ahora se conserva precisión hasta presentar la duración.
- PC con G, zona 3, apertura desde Carga y Quitar ruta. Móvil desde Carga, zona 4 bloqueada y zona 2 seleccionada. La cuadrícula completa cabe en horizontal. Simulación local de RaceCloseAt a dos segundos y RaceOpen desactivado y reactivado. El aviso apareció y la selección se bloqueó solo durante el cierre. Simulador restaurado a default.
- Con vista y personaje de prueba locales se verificaron guía a zona 12 desde Z=100, pieza dentro de casa, carga llena hacia la salida en X=29 y Z=65, retorno al objetivo habitual y desactivación de guía. Las 48 puertas coincidieron con las filas del plan. Ver tiempos de cinco recorridos en [[Economia-y-Progresion]].
- 69 scripts, 227 referencias verificadas. Sigue el aviso conocido de PlayerModule dinámico en Intro. Siete fuentes contrastadas en Studio. Faltan mando, móvil físico y depósitos con dos clientes.

### DEV-035 · Brújula y resumen de viajes · 2026-12-26

113/113 pruebas en PC e iPhone 17 Pro simulado. 72 scripts, 234 dependencias con la advertencia conocida de Intro. Nueve fuentes contrastadas y Studio guardado sin publicar. Simulador restaurado.
- Copia de HouseService en Play, perfil y raíz temporales, seis depósitos con tiempos de ensayo, tres piezas por entrega. 18 piezas, 4200 monedas y cinco entradas visibles, media de 20 s/pieza. Se usó el RemoteEvent existente tras detectar que volver a requerir Net desde la consola duplicaba los remotos en el ensayo. En móvil se añadió un retorno por cierre simulado, media de 22,5 s/pieza en las cuatro restantes. Sin datos de perfiles reales.
- Cambio de cámara de 90° en cuatro direcciones. Vista de prueba dentro de la casa, dueño dirigido primero a otro usuario y después al local. La guía cambió de pieza a salida y de calle a base. Reanudó la pieza al retirar al perseguidor. Se apagó al desactivar guía.
- Los 30 archivos coinciden con sus hashes. No hay carpetas autorizadas para importación. Quedan dos clientes reales y rendimiento físico.

### DEV-036 · Taller visual · 2026-12-26

- En PC e iPhone 17 Pro simulado, 113/113 en cada ejecución final. Studio sin publicar, simulador restaurado. Cuatro fuentes cotejadas. Validación de 74 scripts y 241 dependencias. Se mantiene el aviso de carga dinámica de PlayerModule en Intro.
- 90 recetas en memoria con PlayerLogic, 18 objetivos y de cero a cuatro piezas ajenas. Coincidencia entre assemblePreview y craft. Se comprobó el rechazo de la repetición sin existencias y cinco rechazos sin legado. Las 90 recetas son un ensayo adicional, no forman parte de la suite de 113.
- Copia aislada de Ui con perfil temporal, cierre por distancia deshabilitado en la copia y sustituto de Action que ejecutó PlayerLogic.craft. Pruebas de mezcla, bloqueo de legado, orden, salto de 1 a 18, genérico al 10%, vista previa y armado único. En iPhone se quitó y repuso la última pieza. Completar no emitió peticiones y Armar emitió una. Los cuatro iconos de piezas y los tres calibres cargaron. Falta mando físico, experiencia inicial con una cuenta nueva y comprobación entre dos clientes.

### ART-036 · Remodelación de Build a Watch! · 2026-12-29

Studio informó guardado 125 para la place 84500108687089, sin publicar. La sesión abierta siguió devolviendo PlaceVersion 118. Se cotejaron 89 fuentes de Edit con game/src. La revisión estática verificó 273 dependencias y mantiene el aviso del require dinámico de Intro. El kit y los perfiles quedan fuera del repositorio.

- Suite en Play de escritorio y teléfono simulado con 119 correctas y cero fallidas. El último ajuste del paseo se comprobó en escritorio. B, V, P, R, M, O y G abrieron sus ventanas. Tras reaparecer quedó una sola BuildAWatchUI. El foco programático de Relojes funcionó.
- Configuraciones de Studio 1920 × 1080, 1366 × 768 y 1024 × 768 con áreas de cámara de 1919 × 1079, 1365 × 768 y 1023 × 768. Ningún botón visible del HUD fuera del área en esos muestreos. Mochila también medida en las dos menores. iPhone simulado a 844 × 390, área 719 × 368. Orientación LandscapeSensor.
- Mochila vacía de relojes en el perfil de Play. Con datos aislados, 60 piezas, 20 relojes en 19 variantes, coincidencia sin tildes, cero resultados y recuperación de la lista. En móvil se abrió la ficha y se invocó la guía simulada. Doble pulsación sobre desmontaje y confirmación con respuesta fallida tras 1,5 s produjo una llamada y permitió reintentar. Sin venta remota ni cargo.
- PlayerLogic en memoria exhibió, retiró y vendió pocket por 60. Repetición rechazada sin segundo pago, mejora de vitrina y reconciliación tras serializar. Dos clientes locales distinguieron cada uno 4 bordes propios, 4 ajenos y 16 libres, con anillo y señal propios. QA-003 pasó 10 rondas, 5 depósitos, 2 réplicas VIP y mascota y salida de cliente.
- En una sesión temporal sin guardado de perfil, HouseService identificó 48 interiores. Entrada por traslado en una casa, cierre abreviado en copia de RaceService, retorno a base, sustitución de botín y reapertura. Se retiraron los scripts de ensayo. Las 223 piezas de PlazaViva tenían desactivados contacto, colisión y consulta.
- A 1452 × 810, v118 marcó 60 FPS, p95 de 18,3 ms y 1.917 MB. La última sesión marcó 58 FPS, 29,3 ms y 2.784 MB. La memoria corresponde a Studio tras varias sesiones. Otra muestra de calidad 21 dio 44,4 FPS con PlazaViva, 44,7 sin ella y 44,5 al reponerla. Repetir en frío con la misma cámara antes de atribuir la diferencia.
- Falta reconexión persistente real, recorrido manual completo, comparación de todos los encuadres, dispositivos y mando físicos y aprobación visual humana. Sin compras, créditos ni publicación.

### ART-037 · Relojería y Criadero · 2026-12-29

Studio guardó la versión 129 sin publicar. Se cotejaron las 94 fuentes antes del guardado. La validación local comprobó 282 dependencias y conserva el aviso del require dinámico de Intro.

- PC y simulador a 844 × 390, 121 pruebas correctas en cada ejecución final. Dos pruebas nuevas en Interface.spec cubren los costes de huevos y un giro por intervalo de premio.
- Cuatro activaciones físicas con F abrieron las cuatro fichas correctas. En memoria, se verificó el descuento de 500, 5.000 y 40.000 monedas, el rechazo sin fondos y el bloqueo de compra con monedas del huevo cósmico.
- Giro animado en ventana aislada con respuesta simulada para Plata. Una llamada, 154,286 grados, contrarrotación del rótulo y tarjeta dorada. Doce insignias en seis parcelas. Capturas locales en Kit_Build_a_Watch/Revision_Studio/ART-037.
- Muestra PC a 1452 × 810 de 60 FPS, p95 17,6 ms y 3.519 MB de Studio. Simulador de teléfono a 60 FPS y 17,7 ms. Simulación desactivada. Sin pagos reales, mando físico ni teléfono físico. La aprobación estética corresponde a Zadiel y Jhonn.

### ART-039 · Plaza marfil · 2026-12-29

Studio confirmó guardado 130 sin publicar. En escritorio se verificaron frontal y vista aérea, 121 pruebas correctas, 94 fuentes iguales y 282 dependencias con el aviso previo de Intro. Ninguna pieza de PlazaViva activa colisión, consulta ni contacto. Muestra a 1452 × 810 de 60 FPS y p95 de 20,4 ms. No se repitió en móvil.


### ART-040 · Criadero v2 · 2026-12-29

Place 84500108687089, versión inicial 130 y guardado 138 sin publicación. Reserva bb05458 y respaldo de Obsidian 26425bc en main. Véanse [comparativa y mediciones](../art/pets-v2/Informe.html) y [salidas](../art/pets-v2/Pruebas.json).

- Desde la raíz, game/tools/build.py --check registró 108 scripts y 311 dependencias. Sin errores. Persiste el aviso previo del require dinámico de Intro. Las 20 fuentes afectadas se cotejaron con Studio sin diferencias tras normalizar finales de línea.
- Ejecutar art/pets-v2/audit.py con el kit v2. Las 764 mallas evaluadas en Blender y 112 GLB cumplen los topes individuales y conjuntos. Máximo individual 1.280. Totales cercanos y ligeros de 88.048 y 31.722 para mascotas y 10.498 y 7.150 para huevos. Los contadores incluyen toda la colección, no son la carga simultánea de la escena.
- En Edit, Verificar.luau construyó 112 variantes locales, 137.418 triángulos, 384 poses y comprobó las máscaras sin errores. Los modelos se reconstruyen desde los módulos de datos de Blender y usan copias de tamaño fijo. Las 24 máscaras usan EditableImage local. Sin subida de assets ni ID inventados.
- En Play, 124 pruebas correctas y cero fallos tanto en escritorio como en iPhone 13 simulado horizontal. Incluyen inventario lleno, rechazar claves de diseño y entrega única por cápsula. En QA003 con dos clientes, 10/10 rondas, cinco depósitos, dos réplicas VIP y mascota, y salida de cliente.
- Expositores.client.luau verificó las cuatro fichas tras corregir el solapamiento de F. Galerias.client.luau verificó ocho lotes de tres y 48 retratos en el simulador. En escritorio se revisaron escala junto al avatar, acceso desde la ficha, mochila y búsqueda. Se corrigió la superposición de la geometría anterior y la orientación de los modelos heredados.
- Play.client.luau simula presentaciones, marcha, salto de posición, omisión y modo reducido, sin comprar. Se muestreó la curva en seis frecuencias entre 15 y 144 FPS. Dos tandas de 30 en PC devolvieron 78.746 instancias, con p95 30,94 y 28,77 ms. En móvil simulado la última tanda registró 79.628 a 79.624 instancias y p95 19,70 ms. Ninguna tarjeta o instancia de prueba residual en los cortes. La memoria de Studio fluctuó, de 3.574,7 a 3.631,4 MB y de 3.601,8 a 3.593,6 MB en PC. Simulador de 3.594,7 a 3.596,1 MB y luego desactivado.
- Los picos de tasa y estelas en el seguidor instrumentado fueron 7/s y 3 en escritorio, 3,5/s y una en móvil. Se estimaron partículas continuas y cobertura a partir de tasa, duración y distancia. Quedan la medición de GPU y hardware físico, validar permisos en producción y la revisión visual humana. No hubo transacciones reales ni prueba de reconexión durante el pago.
