# ⚙️ LISTA DE SISTEMAS DEL JUEGO

> Reordenada en **DOC-003 (2026-12-23)** según lo implementado en `game/src` y el [[Registro-de-Decisiones]].
> Nota canónica: [[Resumen-de-Diseno-y-Jugabilidad]]. **Aprobado** = decisión humana del Registro; **Propuesta** = pendiente de OK de Zadiel y Jhonn.

## 1. Propósito

Organizar los sistemas funcionales de **BUILD A WATCH!**, su estado real de implementación y sus dependencias, conectándolos con la [[Arquitectura-General]] y el [[Backlog]].

## 2. Sistemas principales (estado real, no borrador)

| # | Sistema | Qué hace hoy | Estado |
|---|---|---|---|
| 2.1 | **Movimiento y control** | Velocidad como estadística entrenable y con pases/mascotas; WalkSpeed con curva y tope (zona 5 = 85, zona 12 = 150, casas = 40); teclado, mando y táctil | Implementado (DEC-023 en revisión de Zadiel) |
| 2.2 | **Robo y dueños** | Mantener botón frente a la pieza; dueño duerme y despierta a los 30 s dentro de la casa; si atrapan se pierde el botín | Implementado (propuesta de reglas DEV-003/004) |
| 2.3 | **Zonas y reinicio** | 12 zonas con umbral de velocidad y piezas únicas por servidor; cierre cada 5 min (30 s de aviso), botín guardado, renovación y reapertura a los 10 s | **Aprobado** (DEC-024, DEC-028) |
| 2.4 | **Mesa de armado** | 4 marcos en orden Caja → Calibre → Esfera → Manecillas; calibres cuarzo, mecánico y automático; pieza ajena resta 1 rareza y 25 % de valor/ingreso/suerte | **Aprobado** (DEC-028, DEC-031) |
| 2.5 | **Catálogo y rarezas** | 18 relojes × 4 piezas, 12 rarezas (Común → Atemporal), 7 piezas antiguas solo durante el Cronómetro; aviso global si aparece Mítica+ | **Aprobado** (DEC-028, DEC-031); integración visual/asset de ART-018 en curso |
| 2.6 | **Vitrinas e ingreso pasivo** | 4→12 vitrinas por plot; ingreso cada 30 s y aporte de suerte; ganancia offline hasta 4 h (8 h VIP) al 50 % | **Aprobado** (DEC-027, DEC-030) |
| 2.7 | **Mejoras y carga** | Solo dos mejoras con monedas: vitrinas (8 niveles) y carga por viaje 1→3 (3 niveles), 100 y ×10; mochila fija en 60 salvo pase | **Aprobado** (DEC-027) |
| 2.8 | **Entrenamiento y pases** | Caminadora de 30 niveles ×2; 15 pases (6 básicos + Dinero ×2 + 9 de entrenamiento ×2–×512) y 7 productos; IDs reales en `Config` | DEC-023 decidida por Jhonn, **revisión de Zadiel pendiente**; `MAX_TRAINED` limita hoy los pases altos |
| 2.9 | **Mascotas y cápsulas** | 9 mascotas + Mascota Suprema; bonus de velocidad y monedas extra (¼ del bonus de velocidad); cápsulas y ruleta diaria | **Aprobado** (DEC-027); nombres de mascotas ajenas pendientes de ocultar |
| 2.10 | **Jefe cooperativo** | Cronómetro Maestro: avería, 7 tipos de piezas antiguas (1 por casa), entrega para reparar y sumar puntos | Implementado; `HouseService.resetAll` sin probar |
| 2.11 | **Economía y tienda** | Venta de piezas sueltas y de relojes armados; compras con monedas, pases y productos | Implementado; compra real con otra cuenta pendiente de probar |
| 2.12 | **Guardado de datos** | DataStore `BuildAWatch_PlayerData_v1`, bloqueo de sesión, autoguardado, recibos de compra | Implementado; **falta activar *Enable Studio Access to API Services*** |
| 2.13 | **Seguridad y red** | El servidor decide todo; remotos `State`, `Notify`, `OpenPanel`, `Action`, `Sound`, `Announce`; límite de peticiones | Implementado |
| 2.14 | **Interfaz y feedback** | HUD multiplataforma con `UIScale`, barra de velocidad, panel plegable, ajuste «Efectos visuales», popups, emblemas y HUD de gradiente | Implementado; ART-019/DEC-032 **en revisión**, pendiente de cargar y probar §35 |
| 2.15 | **Narrativa y tutorial** | Cinemática inicial, Pieza del Legado aleatoria, tutorial e ingreso pasivo | Implementado; canon narrativo y R-005 sin probar con jugador nuevo |
| 2.16 | **Pipeline de assets (ForgeGUI)** | Generación/preparación de modelos, GUI, VFX y audio con validación previa `game/tools/forgegui.py` | **INFRA-009 integrada**; uso sujeto a aprobación de coste, permisos e importación |

> No hay sistema de combate entre jugadores ni de habilidades activas/pasivas tal como figuraba en el borrador inicial: la tensión proviene de los dueños de las casas y del jefe cooperativo.

## 3. Prioridades de desarrollo (orden vigente)

1. ForgeGUI: decisión plugin vs `.mcp.json`, clave propia y comprobación gratuita (INFRA-009).
2. Cerrar ART-018 y ART-019/DEC-032 (pruebas en Play PC y móvil).
3. Revisiones del Registro: DEC-023 (Zadiel), DEC-032 y DEC-025.
4. DataStores en Studio y pruebas reales de compra, servidor y cinemática con jugador nuevo.
5. Balance de pases altos y documentación desactualizada; publicación solo con OK de ambos.

## 4. Dependencias entre sistemas

- **Velocidad** → umbrales de las 12 zonas → piezas y rarezas → armado → vitrinas → ingreso pasivo/offline → mejoras y mascotas → más velocidad.
- **DataStore** depende de *Enable Studio Access to API Services*; **compras** dependen de IDs reales en `Config` y recibos.
- **ART-018** aporta modelos, iconos, VFX y audio al catálogo y al HUD; **ForgeGUI** debe respetar su contrato de nombres/presupuesto y permisos `Use` de audio (BUG-004).
- **Modo de prueba** no equivale a persistencia real: verificar siempre en servidor real.

## 5. Documentación relacionada

[[Resumen-de-Diseno-y-Jugabilidad]] · [[Dashboard]] · [[GDD]] · [[Arquitectura-General]] · [[Diseño-del-Mundo]] · [[UI-UX]] · [[Economia-y-Progresion]] · [[Multiplayer]] · [[Backlog]] · [[Registro-de-Decisiones]] · [[ForgeGUI]]

---

**Estado:** Reordenado sobre la implementación real (DOC-003).
**Aprobación:** Cifras y reglas nuevas se mantienen como propuesta hasta la aprobación del equipo.

### ART-030 · Búsqueda en casas
[[Registro-de-Decisiones]] DEC-033. Cinco piezas en muebles distintos por casa en cada renovación. Aviso a los 20 s y despertar a los 30 s. Las dos mejoras de carga cuestan 100 y 1.000 monedas. Se conserva el espacio adicional de perfiles antiguos. El aviso Mítico+ dura tres segundos y agrupa hallazgos.
