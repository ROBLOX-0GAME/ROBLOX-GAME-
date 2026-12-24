# 📜 PROPUESTA — Arranque del jugador, casas de 5 piezas y avisos compactos

> **Estado: PROPUESTA abierta (DOC-004, 2026-12-23). No aprobada, no implementada.**
> Redactada por Claude Code (Cuenta A) a partir del encargo del equipo. **Zadiel y Jhonn deciden y revisan todo** (DEC-020); Claude no aprueba decisiones del juego ni ha modificado `game/src`, la place ni las rutas de ART-018/ART-019.
> Convención: **Vigente** = decisión aprobada o código actual; **Propuesta** = cambio que requiere OK explícito antes de programarse.

## 0. Resumen de lo que se propone

1. **Guion y cinemática de entrada:** la familia abandona al jugador **al empezar**, en el pequeño pueblo (lobby); del cielo cae una **caja de alta calidad** con una pieza de reloj famoso **aleatoria** de rareza **al menos Ancestral** (11 de 12); el jugador la **observa largo rato**; un **NPC le señala el camino** hacia las casas; ahí arranca el tutorial y el juego se vuelve jugable.
2. **Casas:** **siempre 5 piezas** por casa, repartidas de forma **amplia y distinta** en muebles (armarios, gavetas, estufas…), con un límite de **30 s** para buscar.
3. **Capacidad de carga:** poder agarrar varias piezas dentro de la casa sin salir a cada una, mediante el apartado de mejoras, con **máximo 3 piezas por viaje free-to-play** (modifica DEC-027, hoy 1→4 con monedas).
4. **Aviso global Mítico+:** mensaje visible a todo el servidor cuando aparecen piezas ultra raras (una o varias), **compacto, agrupado y de 3 s** (modifica DEC-029 / `ANNOUNCE_SECONDS = 6`).

---

## 1. Guion y cinemática de arranque (Propuesta, similar a DEV-011)

### 1.1 Dónde encaja

Hoy `Intro.luau` + `GameData.IntroStory` + `ActionService.claimLegacy` hacen: pantalla negra con 4 frases → cámara baja desde el cielo hasta la plaza → pieza luminosa en el suelo → `claimLegacy` entrega una de las 3 variantes de `GameData.LegacyPieces` y marca `introDone = true` → tutorial. Ajustes → «Ver historia» repite la cinemática sin volver a dar la pieza.

La propuesta **sustituye los textos y la puesta en escena**, conservando el contrato técnico (`Intro.init`, `Intro.onState`, `claimLegacy`, `introDone`, «Ver historia»). La pieza sigue siendo **una de 3 variantes ficticias** por respeto a DEC-031 (sin marcas, logos ni nombres reales): *Espiral Celestial*, *Corona de Zafiro Real* o *Rotor de Diamantes Arcoíris*.

### 1.2 Texto literal propuesto (revisable por Zadiel y Jhonn)

| Orden | Texto en pantalla |
|---|---|
| 1 | «Tus padres te dejaron en este pequeño pueblo sin dejar rastro.» |
| 2 | «Creciste solo, con una única pasión: los relojes.» |
| 3 | «Hoy, al cumplir 18 años, te dejaron frente a la torre del reloj.» |
| 4 | «Dicen que en esta ciudad, una sola pieza puede cambiarlo todo.» |

> **Cambio narrativo frente a DEV-011:** antes el abandono ocurría en la infancia y el jugador *llegaba* a los 18 años; ahora el abandono sucede **al entrar al juego**, en el lobby/pueblo. Botón **«Saltar»** disponible desde la primera frase (el jugador puede saltar la cinemática, pero no recibe la pieza hasta recogerla).

### 1.3 Secuencia beat a beat

| Beat | Duración | Cámara / mundo | Acción del jugador y UI | Audio / VFX |
|---|---|---|---|---|
| **A · Abandono** | 6–8 s | Pantalla negra; al terminar, aparece el pueblo (lobby) vacío y la torre del reloj | Lee las 4 frases; botón «Saltar» | Piano/música tenue; sin efectos fuertes |
| **B · La caja cae** | 6–8 s | La cámara baja desde el cielo hasta la plaza; cae una **caja de alta calidad** (madera noble, herrajes de latón/oro) frente al jugador y se abre | Sin controles; texto breve: *«Una pieza del legado cayó frente a ti.»* | Impacto suave, destello, partículas doradas |
| **C · Observación** | 4–6 s | Cámara cercana sobre la pieza; el personaje se agacha y la contempla | Botón destacado **[ Recoger la pieza ]**; texto: *«No puede ser… es auténtica.»* → `claimLegacy` entrega la variante aleatoria | Acorde cálido, brillo pulsante |
| **D · El NPC señala** | 5–7 s | Un NPC del pueblo se acerca junto a la plaza y **apunta hacia el portal de Salida**; aparece una flecha/camino luminoso hacia la primera zona | **Aquí el jugador ya puede moverse**; diálogo en burbuja/toast: *«Lleva esa pieza a tu mesa. Corre hacia las casas: busca en armarios, gavetas y estufas… y vuelve antes de que el dueño despierte.»* | Voz/sonido de señal, flecha animada |
| **E · Jugable** | — | HUD activo (velocidad, botín, tutorial); se cierra la cinemática | Tutorial paso a paso y bucle normal de juego | Música base (si se aprueba su día, INFRA/pendiente) |

**Rareza de la pieza de la caja (interpretación a confirmar):** «la segunda rareza más alta por lo menos» = **Ancestral** (posición 11 de las 12 rarezas de DEC-028), con probabilidad de **Atemporal** (12, la máxima) si el equipo aprueba el rango *Ancestral–Atemporal*. Se mantiene el color y el trato especial `Herencia` para la pieza del legado; no entra en el reparto de rarezas de las casas ni se puede vender ni entregar al Cronómetro. **No se crean nombres de marcas reales** (DEC-031).

**Arte de la caja y el NPC:** se pueden generar con **ForgeGUI** (INFRA-009) tras aprobar alcance y coste, usar búsqueda gratuita primero y validar el lote con `python game/tools/forgegui.py`; el NPC puede reutilizar un modelo del pueblo si no se quiere asset nuevo.

---

## 2. Casas: 5 piezas, muebles y 30 segundos (Propuesta)

### 2.1 Aclaración del encargo

El jugador **no eligió un tope de 3 piezas por casa**: el encargo aclarado es que **en cada casa siempre aparecen 5 piezas**, repartidas de forma **amplia y distinta** (no siempre en los mismos puntos), dentro de **armarios, gavetas, estufas y otros muebles**, y que el jugador tiene **30 s** para buscar y agarrar las que su capacidad le permita. La **capacidad de carga** (§3) es lo que limita cuántas puede llevarse sin volver a la base; tope **3 free-to-play**.

### 2.2 Reglas propuestas

| Regla | Propuesta | Justificación |
|---|---|---|
| Piezas por casa | **5 siempre**, por casa y por zona | Da ritmo de saqueo y hace que valga la pena entrar aunque ya se haya llevado piezas |
| Ubicación | **Amplia y distinta en cada renovación**: se eligen 5 contenedores entre armarios, gavetas, estufas, alacenas, cajones… de la casa | Evita memorizear 5 puntos fijos; obliga a registrar la casa en 30 s |
| Interacción | Acercarse al mueble y **mantener pulsado** (mismo sistema `holdTime` actual: 0,3 s + 0,1 s por rareza) | Reutiliza el sistema vigente y no añade un minijuego nuevo |
| Tiempo | **30 s** por entrada a la casa, con cuenta atrás visible y aviso a los 20 s | Es el «tiempo limitado» pedido; obliga a ser rápido sin convertirlo en estrés injusto |
| Dueño | Despierta al **cumplirse los 30 s** (o al detectar al jugador si se decide mantener partly el sigilo) | Hoy `OWNER_WAKE_SECONDS = 15`; con 30 s de búsqueda, 15 s haría imposible recorrer la casa |
| Renovación | Las 5 piezas se re-sortean entre contenedores **al reiniciar la zona** (cada 5 min, `RACE_RESET_SECONDS = 300`) | Mantiene DEC-029: la pieza robada no reaparece sola, todas se renuevan al reiniciar la zona |
| Exclusividad y rareza | Se conservan piezas únicas por servidor, rarezas de DEC-028, reloj exclusivo de zona (DEC-031) y +1 pieza antigua por casa durante el Cronómetro | No cambia la economía ni el balance aprobado |
| Movimiento | Tope `HOUSE_WALKSPEED = 40` dentro de casas | Ya está calibrado para registrar muebles con comodidad |

**Nota técnica:** `HouseService.spawnSpot` hoy crea 1 objeto robable por `spot` en posiciones fijas y `HouseService.resetAll` los renueva. La propuesta pasa a **5 spots por casa con contenedor aleatorio** en cada `resetAll`, añadiendo mobiliario como puntos interactivos. Número de casas por zona y presupuesto de piezas/servidor quedan sin cambiar salvo por el factor ×5 por casa (a validar en prueba de rendimiento).

---

## 3. Capacidad de carga: máximo 3 free-to-play (Propuesta que modifica DEC-027)

### 3.1 Situación vigente

- `Config.BASE_CARRY = 1` → **3 mejoras con monedas** (`GameData.Upgrades.carry`: `maxLevel = 3`, `baseCost = 100`, `growth = 10`, `step = 1`, precios 100 / 1.000 / 10.000) → **hasta 4 objetos por viaje** (DEC-027 aprobada).
- La **mochila** es aparte: fija en 60 piezas, solo ampliable con el pase de Robux `bigBackpack` (+20 espacios, 119 Robux; DEC-027).
- El puesto «Mochila y Carga» es donde se compra la mejora de carga (DEC-026, en parte reemplazada por DEC-027).

### 3.2 Lo que pide el equipo

> «Es molesto que solo pueda llevarse 1 pieza y tenga que salir del camino para tenerla en el inventario; el apartado de mejoras debe permitir agarrar más piezas dentro de la casa y **llevarse hasta 3, que sería el máximo posible free-to-play**.»

### 3.3 Propuesta concreta

| Nivel de mejora | Precio (monedas) | Piezas por viaje |
|---|---|---|
| 0 (inicio) | — | 1 |
| 1 | 100 | 2 |
| 2 | 1.000 | **3 (tope free-to-play)** |

- `GameData.Upgrades.carry.maxLevel` pasaría de **3 a 2**, manteniendo `baseCost = 100`, `growth = 10`, `step = 1` y el texto «+1 objeto robado por viaje (máximo 3)».
- **El 4.º objeto por viaje queda como decisión abierta:** (a) eliminarlo por completo, o (b) ofrecerlo como **pase opcional de Robux** distinto de `bigBackpack` (que sigue siendo solo de mochila). No se reutiliza `bigBackpack` sin aprobación porque cambiaría su descripción y precio.
- La mochila de 60 piezas y el pase `bigBackpack` **no cambian**.
- **Impacto:** modifica **DEC-027** (pasar de «3 mejoras, 1→4» a «2 mejoras, 1→3 F2P»). Requiere nueva decisión en [[Registro-de-Decisiones]] y actualizar `game/README.md`, `Lista-de-Sistemas.md` y `Resumen-de-Diseno-y-Jugabilidad.md` cuando sus rutas estén libres.

---

## 4. Aviso global de pieza ultra rara: 3 s y compacto (Propuesta que modifica DEC-029)

### 4.1 Situación vigente

- `Config.ANNOUNCE_MIN_RARITY = 6` (**Mítico**, rareza 6 de 12) → el equipo confirmó **mantener Mítico+**.
- `Config.ANNOUNCE_SECONDS = 6`.
- `HouseService.spawnSpot` dispara un `Net.announce({kind="rarePart", ...})` **por pieza**.
- `Ui.onAnnounce` → `showBanner`, que usa un `banner.token`: **cada aviso nuevo sustituye al anterior**. Si aparecen varias piezas raras a la vez, el jugador solo ve la última y no se entera del resto.

### 4.2 Propuesta (confirmada por el equipo: Mítico+)

- **Duración: 3 s** (`ANNOUNCE_SECONDS = 3`) para todos los avisos de `rarePart`; los avisos de carrera (cierre/apertura) conservan su duración.
- **Un solo banner agrupado**, sin sobrescribir ni saturar la pantalla, con tamaño contenido y legible en móvil:

| Caso | Título | Subtítulo |
|---|---|---|
| 1 pieza | `¡PIEZA MÍTICA!` (o el `message` de su rareza) | `Espiral de Oro · en Casa 2 (zona 3)` |
| 2 piezas | `¡2 PIEZAS RARAS!` | `Espiral de Oro + Corona de Zafiro · zona 3` |
| 3 o más | `¡N PIEZAS RARAS!` | `2 nombres + «y N−2 más» · zona 3` |

- Si las piezas son de rarezas distintas, el título usa la **mayor** y se enumeran hasta 2 nombres con el contador `×N`; el color del banner es el de la rareza máxima y se mantiene el efecto arcoíris de **Atemporal**.
- **Agrupación en el servidor:** `HouseService.resetAll` (y cualquier proceso que genere varias piezas raras en el mismo instante) acumula los avisos y envía **un solo `Net.announce`** con la lista; `showBanner` deja de sustituir avisos de `rarePart` y solo respeta los de carrera.
- **Justificación:** con 5 piezas por casa y 12 zonas renovándose a la vez, los avisos simultáneos serían constantes; un banner único de 3 s informa de todo sin tapar la pantalla ni agotar al jugador. Mantiene la emoción de DEC-029 y solo cambia duración y presentación.

---

## 5. Tabla de impacto frente a lo vigente

| Tema | Vigente (aprobado / código) | Propuesta | Tipo de cambio |
|---|---|---|---|
| Abandono e intro | DEV-011: padres se van de niño, llega a los 18 a la ciudad; 4 frases en `IntroStory` | Abandono **al entrar** en el pueblo/lobby; 4 frases nuevas; caja, observación y NPC | Cambio narrativo y de cinemática → **requiere aprobación** |
| Pieza inicial | 1 de 3 variantes, rareza `Herencia` (protegida) | 1 de 3 variantes, caja de alta calidad, rareza **Ancestral o Atemporal** | Cambio de rareza/escenografía → **requiere aprobación** |
| Piezas por casa | 1 objeto robable por `spot`, posiciones fijas | **5 piezas siempre**, contenedores amplios y distintos cada renovación | Cambio de gameplay/world → **requiere aprobación** |
| Tiempo en casa | Dueño despierta a los **15 s** | **30 s** de búsqueda, dueño a los 30 s, aviso a los 20 s | Cambio de regla → **requiere aprobación** |
| Carga por viaje | **DEC-027:** 1→4 con 3 mejoras de monedas | **1→3 con 2 mejoras** (tope F2P); 4.º a decidir | **Modifica DEC-027** → nueva decisión |
| Aviso de rareza | **DEC-029:** Mítico+, **6 s**, 1 banner por pieza (se sobrescriben) | **Mítico+, 3 s**, 1 banner agrupado y compacto | **Modifica DEC-029** → nueva decisión |
| Mochila y economía | 60 piezas, `bigBackpack` +20, precios ×10, 12 rarezas | **Sin cambios** | — |

---

## 6. Plan de implementación por fases (solo tras aprobación)

| Fase | Trabajo | Requiere |
|---|---|---|
| **0 · Aprobación** | Zadiel y Jhonn aceptan o ajustan §1–§4; se registra una **DEC-033** (o la que corresponda) en [[Registro-de-Decisiones]] y se actualiza Backlog | OK de ambos; liberar rutas de ART-018 y ART-019 |
| **1 · Guion y cinemática** | `GameData.IntroStory` + `LegacyPieces` (rareza), `Intro.luau` (caja, observación, botón, cámara), `ActionService.claimLegacy`, NPC guía + flecha en `WorldService.luau`, arreglar el aviso preexistente `Intro.luau:33` | Reserva `game/src/**`; arte de caja/NPC (ForgeGUI opcional, tras OK de coste) |
| **2 · Casas y carga** | `HouseService.luau` (5 spots/contenedores aleatorios, temporizador 30 s, dueño), `Config.luau`, `GameData.Upgrades.carry`, `PlayerLogic` / `PlotService` (mejora 1→3), `Ui.luau` (cuenta atrás y selector de mueble) | Reserva `game/src/**`; decisión sobre el 4.º slot |
| **3 · Aviso compacto** | `HouseService` (agrupar `rarePart`), `Config.ANNOUNCE_SECONDS = 3`, `Ui.showBanner`/`onAnnounce` (formato 1 / 2 / ×N) | Reserva `game/src/**` |
| **4 · Pruebas** | `python game/tools/build.py --check`; nueva sección de [[Plan-de-Pruebas]]: cinemática con jugador nuevo (R-005), 5 piezas/30 s, carga 1→3, avisos de 1 y de varias piezas en PC y móvil; cargar en Studio y probar en Play **sin publicar** | Studio en PC de desarrollo / MacBook de Zadiel (DEC-021); DataStores activados |
| **5 · Cierre documental** | Actualizar [[Resumen-de-Diseno-y-Jugabilidad]], [[GDD]], [[Diseño-del-Mundo]], [[Lista-de-Sistemas]], [[Registro-de-Decisiones]], [[Changelog]], `game/README.md` | Rutas libres |

**Dependencias y bloqueos al 2026-12-23:** ART-018 («En desarrollo») y ART-019 («En revisión») mantienen reservadas `Ui.luau`, `WorldService.luau`, `PlotService.luau`, `BossService.luau`, `PetService.luau`, `Vfx.luau`, `Registro-de-Decisiones.md`, `Plan-de-Pruebas.md` y otras rutas. Esta propuesta **no las ha tocado**.

---

## 7. Puntos exactos que Zadiel y Jhonn deben decidir

1. **Textos de la cinemática** del §1.2 y duración de los beats (¿6/6/4/5 s o más rápido?).
2. **Rareza de la caja:** ¿Ancestral fija, o rango Ancestral–Atemporal como propone «la segunda rareza más alta por lo menos»?
3. **NPC:** ¿quién es y qué aspecto tiene (reutilizar un modelo del pueblo o generar uno nuevo con ForgeGUI)?
4. **30 s en casa:** ¿dueño despierta exactamente a los 30 s, o aviso a los 20 s y expulsión a los 30 s?
5. **4.º objeto de carga:** ¿se elimina o pasa a un pase de Robux nuevo? (El tope free-to-play de **3** ya está acordado por el equipo.)
6. **Aviso Mítico+:** confirmado umbral y duración de **3 s**; confirmar el formato agrupado §4.2.
7. **Aprobación formal** para modificar DEC-027 y DEC-029 y registrar la nueva decisión.

## 8. Fuentes y enlaces

[[Resumen-de-Diseno-y-Jugabilidad]] · [[GDD]] · [[Diseño-del-Mundo]] · [[Lista-de-Sistemas]] · [[Registro-de-Decisiones]] · [[Backlog]] · [[Plan-de-Pruebas]] · [[ForgeGUI]] · `game/src/StarterPlayer/StarterPlayerScripts/Client/Intro.luau` · `game/src/ReplicatedStorage/Shared/GameData.luau` · `game/src/ReplicatedStorage/Shared/Config.luau` · `game/src/ServerScriptService/Server/Services/HouseService.luau` · `game/src/StarterPlayer/StarterPlayerScripts/Client/Ui.luau`
