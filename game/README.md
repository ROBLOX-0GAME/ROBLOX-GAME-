# Código Roblox con Rojo

Código fuente de BUILD A WATCH! (mecánicas, DEV-001 a DEV-027 y arte aplicado hasta ART-019). **Place oficial:** `84500108687089` («Reloj creation oficial 1»), universo `10778093657`, **versión 37 guardada y sin publicar**. Git guarda el código y la configuración; Roblox Studio conserva el place, el mundo y los assets. Los 6 scripts de ART-019 están en `main` pero **todavía no están cargados en la place** (DEC-032 pendiente de aprobación y prueba §35).

## Coordinación de edición entre los dos Claude Code

La configuración compartida `.claude/settings.json` ejecuta un control antes de las herramientas Edit/Write. Se trabaja directamente en `main` (DEC-009). El hook bloquea ediciones fuera de la reserva de tu tarea o sobre rutas ocupadas por otra tarea. Primero registra la tarea en el [[09 - TAREAS Y DESARROLLO/Backlog]] y [[ACTIVE_TASKS|ACTIVE_TASKS]], sube la reserva a `main` y escribe su ID en `.claude/tarea-activa`.

Este control actúa sobre Edit/Write de Claude Code. No bloquea programas externos ni comandos Bash que escriban archivos. En la PC Windows se necesita Git for Windows con Bash y Python 3.10 o posterior para que el hook funcione. No se debe usar un editor externo para evadir una reserva. Desde **DOC-006 (2026-12-23)** no hay reservas bloqueantes: ART-018 y ART-019 pasaron a «Cancelada» para liberar sus rutas sin dar por terminado ni aprobado su trabajo.

[[00 - CENTRO DE CONTROL/Dashboard|Dashboard]] · [[OWNERS|Propiedad de áreas]] · [[ACTIVE_TASKS|Reservas activas]]

## Sincronización con Rojo (place ya creada)

`default.project.json` declara `servePlaceIds` como una lista vacía de forma intencionada: Rojo solo sincroniza en vivo con IDs enumerados, así que **no conectes el plugin a ningún place** sin antes añadir el ID aprobado `84500108687089` en una tarea de código. Mientras tanto, la construcción local del scaffold sigue disponible y el código se carga en Studio de forma manual, revisando el destino antes de aceptar cambios.

Para activar la sincronización en vivo:
1. Añade `84500108687089` a `servePlaceIds` en `default.project.json` y súbelo a `main`.
2. Clona o actualiza el repositorio en la PC Windows destinada al desarrollo o en la MacBook de Zadiel (DEC-021).
3. Instala Rokit y ejecuta `rokit install` desde `game/`.
4. Instala el plugin con `rojo plugin install`.
5. Construye con `rojo build default.project.json --output build/ROBLOX-GAME.rbxlx`.
6. Abre el place correcto en Roblox Studio.
7. Ejecuta `rojo serve default.project.json` y conecta el plugin local de Rojo.
8. Revisa el destino y la previsualización de cambios antes de aceptar la sincronización.

El servidor local de Rojo y Roblox Studio deben ejecutarse en la misma PC para usar localhost. GitHub almacena el repositorio, pero no mantiene abierta esa conexión local. **Nunca guardes desde Studio sin haber copiado antes los cambios a `game/src`**, y no publiques la experiencia sin OK de Jhonn y Zadiel.

## Estructura

- `src/ReplicatedStorage/Shared`: `Config` (cifras de balance y técnicas; ver [[Registro-de-Decisiones]] para qué está aprobado), `GameData` (12 rarezas, 18 relojes, 12 zonas, piezas, mascotas, caminadoras y pases), `PlayerLogic` (reglas puras y probadas).
- `src/ServerScriptService/Server`: `Main` y `Services` (datos, mundo, casas y dueños, acciones, museo, jefe, mascotas, entrenamiento, Robux, remotos), además de `Tests`.
- `src/StarterPlayer/StarterPlayerScripts/Client`: `Main`, `Intro`, `Ui` y `Vfx` (HUD, cinemática y menús; Zadiel y Jhonn deciden y revisan todo según DEC-020).
- `tools/build.py`: revisión estática (`--check`) y place local sin Rojo.
- `tools/forgegui.py`: validador local de manifiestos de ForgeGUI (sin llamar a la API ni publicar).
- `build/`: salida local de place, ignorada por Git.

DEV-007 retiró los archivos Bootstrap y Placeholder de INFRA-001 al llegar el código real.

## Probar sin Rojo

1. `python game/tools/build.py`: revisa el código y genera `game/build/ROBLOX-GAME.rbxlx`.
2. Abre ese archivo en Roblox Studio y pulsa Play. En Output deben aparecer `[BUILD A WATCH!] Servidor iniciado.` y `[Pruebas] N correctas, 0 fallidas`.
3. Opcional: `Config.STUDIO_GRANT_ALL_PASSES = true` activa todos los pases de Robux solo en esa sesión de Studio.
4. El guardado real requiere publicar la experiencia y activar Game Settings → Security → Enable Studio Access to API Services. Sin eso el juego avisa «Modo de prueba».

Lo que se cambie dentro de Studio debe copiarse a `game/src`; si no, se pierde al recompilar.

## Mecánicas implementadas (canon en [[Resumen-de-Diseno-y-Jugabilidad]] y [[Registro-de-Decisiones]])

1. Robo por **12 zonas** (DEC-024), cada una más rica y con un reloj exclusivo (DEC-031). Para entrar hace falta velocidad; dentro de las casas el dueño duerme y despierta a los 30 s; si te atrapa, pierdes el botín. Las piezas se renuevan al reiniciar la zona cada 5 min.
2. Fabricar relojes en el Taller, venderlos en la Tienda o exhibirlos en vitrinas del plot, que dan ingreso pasivo (DEC-030).
3. Velocidad = (base + mejoras + entrenamiento en caminadoras) × mascotas × pase.
4. Jefe cooperativo: el **Cronómetro Maestro**.
5. Historia inicial con la **Pieza del Legado** y tutorial. **Propuesta abierta:** [[Propuesta-Arranque-y-Casas]] (DOC-004) plantea cambiar el guion, 5 piezas/casa en 30 s, carga F2P hasta 3 y aviso Mítico+ de 3 s; **no está aprobada ni implementada**.
6. Pases y productos con Robux; sus IDs van en `Config` y siguen en 0 hasta crearse y configurarse.

Reglas: el servidor decide todo, las reglas nuevas van en `PlayerLogic` con su prueba, y cada paso se registra en [[Changelog]].


## ForgeGUI (generación asistida de assets)

Desde INFRA-009 el proyecto trabaja también con **ForgeGUI** para generar modelos, GUI, VFX y audio de Roblox y prepararlos antes de importarlos a Studio:

- Nota canónica y límites: `12 - RECURSOS Y REFERENCIAS/ForgeGUI.md`.
- Instalación, API key y rollback: `.claude/forgegui-setup.md` · conexión del proyecto: `.mcp.json` (usa `${FORGEGUI_API_KEY}`; **no hay claves en el repo**).
- Validador local de manifiestos: `python game/tools/forgegui.py game/tools/forgegui_manifest.example.json` (comprueba place/universo, nombres, formatos, presupuesto, permisos de audio y secretos; no llama a la API ni publica).

Las generaciones de pago y la importación a la place requieren OK de Jhonn y Zadiel (DEC-020).

## Navegación en Obsidian

[[00 - CENTRO DE CONTROL/Dashboard|Dashboard]] · [[03 - ARQUITECTURA TECNICA/Arquitectura-General|Arquitectura técnica]] · [[12 - RECURSOS Y REFERENCIAS/ForgeGUI|ForgeGUI]] · [[OWNERS|Responsables]] · [[ACTIVE_TASKS|Reservas de rutas]]

### ART-030 · Búsqueda en casas
[[Registro-de-Decisiones]] DEC-033. Cinco piezas en muebles distintos por casa en cada renovación. Aviso a los 20 s y despertar a los 30 s. Las dos mejoras de carga cuestan 100 y 1.000 monedas. Se conserva el espacio adicional de perfiles antiguos. El aviso Mítico+ dura tres segundos y agrupa hallazgos.
