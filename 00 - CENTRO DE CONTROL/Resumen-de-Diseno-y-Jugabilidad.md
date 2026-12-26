# 🎮 DISEÑO, CONTEXTO Y JUGABILIDAD — BUILD A WATCH!

> Nota canónica reordenada en **DOC-003 (2026-12-23)** y alineada en **DOC-006** a partir de lo implementado, el [[Registro-de-Decisiones]], el [[Backlog]] y `game/src`.
> **Convención:** «**Aprobado**» = decisión humana aprobada en el Registro; «**Propuesta**» = dirección aplicada o redactada por Claude que aún requiere OK de Zadiel y Jhonn (DEC-020). Esta nota **no aprueba nada**.
> Detalle histórico: [[GDD]] §15, [[Backlog]], [[Plan-de-Pruebas]] y `art/PROMPT_PIEZAS_RELOJ_ZADIEL.md`.

---

## 1. Contexto e identidad

| Dato | Valor |
|---|---|
| Nombre | **BUILD A WATCH!** |
| Género / plataforma | Simulador de progresión y robo por zonas en **Roblox**; público general |
| Place oficial | **84500108687089** («Reloj creation oficial 1»), universo **10778093657**, **sin publicar** |
| Dueño / colaborador | Jhonn (`Lubu465`) · Zadiel (`zadiel799`) en Team Create |
| Equipo | Zadiel y Jhonn deciden y revisan **todo** (DEC-020, aprobada); Cuenta B sin asignar |
| Código | `game/src` (27 scripts Luau, Rojo 7.7.1); última place guardada documentada: **versión 37** |
| Herramienta de assets | **ForgeGUI** integrada en INFRA-009 ([[ForgeGUI]]), sujeta a aprobación de coste y permisos |

**Premisa (narrativa propuesta, DEV-011):** el jugador queda huérfano, crece con una pasión por la relojería y al cumplir 18 años llega a una ciudad donde los relojes valen fortunas; recibe una **Pieza del Legado** (Espiral Celestial, Corona de Zafiro Real o Rotor de Diamantes Arcoíris, al azar) y busca superarse y ayudar a su familia. Tono: superación, éxito con humildad. *Los textos de la cinemática y el canon narrativo siguen como propuesta.*
**Fantasía del jugador:** empezar con 75 de velocidad y una pieza irremplazable, robar piezas de relojes de lujo en casas vigiladas, armar relojes cada vez más raros, exhibirlos en un plot propio y convertirse en el mejor relojero de la ciudad.

### Pilares (aclarados a partir de lo implementado; pendientes de aprobación formal de [[Vision-General]])

1. **Velocidad como eje de progresión:** abre zonas y define el ritmo; es una estadística, no solo WalkSpeed.
2. **Robo de riesgo/recompensa:** piezas únicas por servidor, dueños que duermen y despiertan, botín que se pierde si te atrapan.
3. **Artesanía con identidad:** 4 clases de pieza por reloj, mesa guiada, rareza y valor que recompensan la combinación correcta.
4. **Plot propio y economía viva:** vitrinas con ingreso pasivo, mejoras, mascotas y hitos diarios que hacen volver.
5. **Presentación legible y vibrante:** low-poly + PBR, HUD multiplataforma y feedback visual inmediato.

---

## 2. Bucle de juego (orden real de juego)

1. **Base segura (media luna, 6 plots, estaciones y portal de Salida).** Cinemática inicial → recoger la **pieza del legado** (`claimLegacy`, marca `introDone = true`) → tutorial. El jugador elige su velocidad de carrera con la barra del HUD (máximo 50 en la base). *[[Propuesta-Arranque-y-Casas]] (DOC-004) propone cambiar esta cinemática y sigue sin aprobarse.*
2. **Entrenar y prepararse.** Caminadora del plot (30 niveles, ×2 por nivel; DEC-027), pases de multiplicador ×2–×512 (DEC-023) y mascotas. Las puertas de cada zona exigen la velocidad estadística correspondiente.
3. **Salir a correr por 12 zonas.** Cada zona es un 35 % más larga que la anterior y tiene casas con piezas únicas en el servidor; las zonas lejanas dan rarezas más altas (DEC-028/029).
4. **Robar con tensión.** Mantener el botón frente a la pieza; el **dueño duerme** y se despierta si pasas 30 s dentro de la casa. Si te atrapan, pierdes el botín; si vuelves a la base, se guarda. Cada **5 min** se cierra la zona de carreras (30 s de cuenta atrás), todos vuelven con el botín guardado, se renuevan las piezas y se reabre a los 10 s.
5. **Armar en la mesa del plot.** Cuatro marcos verdes en orden **Caja → Calibre → Esfera → Manecillas**; piezas ordenadas por reloj o por rareza. Cada pieza de otro reloj resta **1 rareza y un 25 %** de valor, ingreso y suerte (DEC-028). Calibres: cuarzo, mecánico y automático (solo cambian el aspecto).
6. **Vender o exhibir.** Venta en la Tienda o exhibición en vitrinas del plot (de 4 a 12 con mejoras), que generan **ingreso pasivo** cada 30 s y aportan suerte; al entrar se paga **ganancia offline** (hasta 4 h para todos, 8 h con VIP, al 50 % del ingreso; DEC-030).
7. **Mejorar y coleccionar.** Solo dos mejoras con monedas: **vitrinas** y **carga por viaje** (1 → 3 piezas), empezando en 100 y ×10 por nivel; mochila fija en 60 piezas salvo pase de Robux (DEC-027). Cápsulas de mascotas, ruleta diaria, premios por tiempo y pases/productos opcionales.
8. **Cooperar y repetir.** Jefe cooperativo **Cronómetro Maestro**: durante la avería salen 7 tipos de piezas antiguas (1 por casa), se entregan para repararlo y sumar puntos. Aviso global al servidor cuando aparece una pieza **Mítica o superior**. Meta a largo plazo: alcanzar **99,9T** de velocidad para abrir un mundo nuevo a **100T** (aún sin implementar).

---

## 3. Mundo y contenido

### Base y estaciones
Base en media luna con **6 plots** (cada uno con mesa de armado, caminadora y vitrinas), muro frontal con estaciones (Tienda, Criadero, Museo, Cronómetro, Mochila y Carga), torre de reloj en la plaza y portal de Salida.

### Las 12 zonas (DEC-024, aprobada) y su reloj exclusivo (DEC-031, aprobada)

| Zona | Velocidad | Reloj exclusivo (nombre interpretado) | Zona | Velocidad | Reloj exclusivo (nombre interpretado) |
|---|---|---|---|---|---|
| 1 | 100 | Omigo Lunamaster | 7 | 200M | Roble Real |
| 2 | 1K | Santo | 8 | 2,8B | Gran Bang |
| 3 | 10K | Reverso | 9 | 40B | RM 11 |
| 4 | 100K | Daytuna | 10 | 560B | Tourbillon |
| 5 | 1M | Overseas | 11 | 7,5T | Granmaestro |
| 6 | 14M | Náutil | 12 | 99,9T | Astronomía |

Además de los 12 exclusivos hay **6 relojes generales** (bolsillo, pulsera, cronógrafo, Legado, real de rubí y millonario): **18 relojes** con 4 piezas cada uno, modelados y montados en Studio (ART-018). Velocidad física con curva y tope (zona 5 = 85, zona 12 = 150; casas = 40). Los nombres y diseños se inspiran en la alta relojería **sin marcas, logos ni textos reales**; si Roblox advierte de propiedad intelectual, la salida acordada es sustituirlos por nombres originales (recomendación registrada en DEC-031, no cambia la decisión).

### Dirección visual (qué es canon y qué no)

- **Aprobado:** low-poly colorido con paleta común (DEC-016), relojes y piezas PBR (DEC-018), iluminación `Future` + bloom suave (DEC-022).
- **Propuestas aplicadas en código a falta de aprobación:** DEC-025 («taller de relojería fantástico»: carbón, marfil, latón, oro, cian; carteles por contexto y efectos breves) y **DEC-032** («Taller de Relojería Vibrante»: plaza escalonada, chevrones animados, pads y emblemas 3D, marcos de plot por dueño, popups y HUD con gradientes; ART-019, pendiente de cargar en la place y probar en Play).

---

## 4. Sistemas, reglas y economía

| Sistema             | Regla vigente                                                                                                        | Estado                                                              |
| ------------------- | -------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Rarezas             | **12**: Común → Atemporal (Mítico+ dispara aviso global)                                                             | DEC-028 aprobada                                                    |
| Piezas              | 4 clases × 18 relojes; 7 piezas antiguas solo durante el Cronómetro                                                  | DEC-028/031 aprobadas                                               |
| Mejoras con monedas | Vitrinas (4→12, 8 niveles) y Carga (1→3, 3 niveles); 100 y ×10; sin mejoras de velocidad, salto ni suerte            | DEC-027 aprobada                                                    |
| Entrenamiento       | 30 niveles de caminadora ×2, calibrados con el mejor reloj (1.500T–1.950T)                                           | DEC-027 aprobada                                                    |
| Mascotas            | Bonus de velocidad y monedas extra (¼ de su bonus de velocidad); 9 tipos + Mascota Suprema                           | DEC-027 aprobada                                                    |
| Monetización        | 15 pases (6 básicos + Dinero ×2 + 9 de entrenamiento ×2–×512) y 7 productos; IDs reales en `Config`                  | DEC-023 decidida por Jhonn, en revisión de Zadiel; DEC-030 aprobada |
| VIP / offline       | VIP: premios ×1,43, etiqueta `[VIP]` dorada, offline 8 h; todos: offline 4 h al 50 %                                 | DEC-030 aprobada                                                    |
| Persistencia        | DataStore `BuildAWatch_PlayerData_v1` con bloqueo de sesión, autoguardado y recibos de compra                        | Implementado; **falta activar API Services en Studio**              |
| Seguridad / red     | El servidor decide todo; remotos `State`, `Notify`, `OpenPanel`, `Action`, `Sound`, `Announce`; límite de peticiones | Implementado                                                        |
| Controles           | Teclado, mando y táctil; HUD con `UIScale`, ajuste «Efectos visuales» y panel plegable                               | Implementado                                                        |

**ForgeGUI** (INFRA-009) se usa para generar/preparar assets nuevos **respetando** este contrato (`pz_<reloj>_<clase>`, `mdl_reloj_*`, presupuesto de triángulos, permisos `Use` de audio). Ver [[ForgeGUI]] y `.claude/forgegui-setup.md`; nunca gastar créditos ni publicar sin OK de Zadiel y Jhonn.

---

## 5. Qué NO está aprobado todavía (para no presentarlo como canon)

- **[[Propuesta-Arranque-y-Casas]] (DOC-004):** guion/cinemática de arranque, **5 piezas por casa en 30 s**, **carga free-to-play hasta 3** (modifica DEC-027) y **aviso Mítico+ compacto de 3 s** (modifica DEC-029). Abierta con 7 puntos para Zadiel y Jhonn; **no aprobada ni implementada**.
- **DEC-025** y **DEC-032** (dirección visual): aplicadas en código, pendientes de aprobación; ART-019 tiene la reserva liberada (DOC-006) y sus 6 scripts siguen sin cargarse en la place ni probarse en Play.
- **DEC-023** (precios y pases): decidida por Jhonn, pendiente de revisión de Zadiel; `MAX_TRAINED` limita hoy los pases altos.
- **Cifras de balance** de DEC-003 a DEC-015 y la narrativa/personajes: propuestas documentales; lo jugable hoy se rige por las decisiones aprobadas arriba.
- **ART-018** (piezas, iconos, `vfx_*` y 14 sonidos nuevos): reserva liberada en DOC-006; bocetos pendientes de revisión de Jhonn y contrato §7.3 sin completar.
- **Renacer, mundo de 100T, música propia y dueños R15:** idea para fases futuras, sin tarea aprobada.
- **Reglas de reservas y flujo antiguo** que aún aparecen en notas iniciales (ramas `task/*`, Cuenta B con Michael y Einell, «place todavía no existe»): quedan **superadas** por DEC-009, DEC-020 y DEC-021.

---

## 6. Fuentes y enlaces

[[Dashboard]] · [[Propuesta-Arranque-y-Casas]] · [[Vision-General]] · [[GDD]] · [[Lista-de-Sistemas]] · [[Diseño-del-Mundo]] · [[UI-UX]] · [[Economia-y-Progresion]] · [[Registro-de-Decisiones]] · [[Backlog]] · [[Changelog]] · [[Plan-de-Pruebas]] · [[ForgeGUI]] · [[Estado-del-Proyecto]] · `.claude/PROMPT_DE_ARRANQUE.md`

### ART-030 · Búsqueda en casas
[[Registro-de-Decisiones]] DEC-033. Cinco piezas en muebles distintos por casa en cada renovación. Aviso a los 20 s y despertar a los 30 s. Las dos mejoras de carga cuestan 100 y 1.000 monedas. Se conserva el espacio adicional de perfiles antiguos. El aviso Mítico+ dura tres segundos y agrupa hallazgos.
