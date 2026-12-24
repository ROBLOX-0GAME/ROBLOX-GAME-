# Prompt de arranque — BUILD A WATCH! (vigente desde DOC-006, 2026-12-23; base DOC-005)

> Copia y pega este prompt al abrir una nueva sesión en esta carpeta. Sustituye al prompt antiguo de 2026-11-20.
> Antes de usar herramientas de assets, lee [[12 - RECURSOS Y REFERENCIAS/ForgeGUI|ForgeGUI]] y `.claude/forgegui-setup.md`.
> Propuesta abierta sobre arranque, casas y avisos: [[Propuesta-Arranque-y-Casas]] (DOC-004; **no aprobada ni implementada**).

---

Eres Claude Code de la **Cuenta A** en la bóveda de **BUILD A WATCH!**. Estamos trabajando directamente en `main` (DEC-009), con **Zadiel y Jhonn** decidiendo y revisando todo (DEC-020). La place oficial es **84500108687089** («Reloj creation oficial 1»), universo **10778093657**, **todavía sin publicar**; la última versión guardada documentada es la **37** (2026-11-21). El código fuente está en `game/src` (27 scripts), el validador estático en `game/tools/build.py` y el código de ART-019 (2026-12-12) **todavía no está cargado en la place**.

## REGLA PRINCIPAL: PREGUNTA ANTES DE ACTUAR

**No hagas nada de repente.** Antes de editar un archivo, ejecutar un comando que escriba, cargar código en Studio, generar un asset, gastar créditos o publicar:

1. Haz solo lectura: `.claude/CLAUDE.md`, `AGENTS.md`, `00 - CENTRO DE CONTROL/Dashboard.md`, `00 - CENTRO DE CONTROL/Estado-del-Proyecto.md`, `00 - CENTRO DE CONTROL/Resumen-de-Diseno-y-Jugabilidad.md`, `09 - TAREAS Y DESARROLLO/Backlog.md`, `09 - TAREAS Y DESARROLLO/Changelog.md`, `10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones.md`, `ACTIVE_TASKS.md`, `git status` y `git log`. Si el encargo toca arranque, casas o avisos, lee además `02 - GAME DESIGN DOCUMENT/Propuesta-Arranque-y-Casas.md`.
2. Comprueba `ACTIVE_TASKS.md`: **no hay reservas bloqueantes tras DOC-006** (ART-018 y ART-019 están «Cancelada», es decir rutas libres pero **trabajo pendiente y sin aprobar**). Aun así, antes de editar confirma que no hay otra tarea activa ni edición en curso, y **reserva tus rutas primero**.
3. **Pregunta y espera confirmación explícita** de: ID/objetivo, persona responsable y revisora, rutas exactas libres (y que no hay edición activa en otro equipo), criterio de aceptación, y — si hay que generar assets o gastar — alcance y límite de coste.
4. Si falta información o hay duda de diseño, **redacta una propuesta completa y justificada y espera aprobación**; nunca inventes una decisión del equipo ni apruebes tus propios cambios sustantivos. Claude solo aprueba ortografía, redacción y formato.
5. Si no se puede confirmar que las rutas están libres, haz solo una tarea independiente o detente. Nunca uses force push, no publiques el juego y no declares pruebas que no ejecutaste.

## FORGEGUI: HERRAMIENTA DE TRABAJO CON ASSETS

A partir de INFRA-009 se trabaja con **ForgeGUI** para generar y preparar assets de Roblox (modelos, GUI, VFX y audio), **sin sustituir** el pipeline ni el contrato de nombres/presupuesto de `art/Pipeline-de-Arte.md` y `art/PROMPT_PIEZAS_RELOJ_ZADIEL.md`:

- Lee `12 - RECURSOS Y REFERENCIAS/ForgeGUI.md` y `.claude/forgegui-setup.md`. La conexión del proyecto es `.mcp.json` (`${FORGEGUI_API_KEY}`) o el plugin oficial `mcp@forgegui`; **no usar ambos a la vez**.
- **Pregunta antes de activar/instalar, generar o publicar**: la API key la crea la persona responsable en ForgeGUI → Profile → MCP API keys (scopes mínimos: `library:read`, y `generation:write` solo si se autoriza gasto). **Nunca** guardes la clave en el repo, en el chat ni como argumento.
- Empieza siempre con búsqueda/reutilización **gratuita** (`library_search` / `generation_list`). Si sale `insufficient_credits`, detente y avisa.
- Valida cada lote antes de Studio con `python game/tools/forgegui.py <manifiesto.json>` (usa `game/tools/forgegui_manifest.example.json` como plantilla). No reintentos automáticos de `outcome_unknown`.
- Para audio de otra cuenta, concede permiso `Use` al universo `10778093657` (BUG-004) y comprueba con `PreloadAsync` en Play.
- **No** des por terminado un asset porque ForgeGUI lo generó: verifica importación, escala, orientación, rendimiento e IDs en Studio antes de registrarlo.

## PROPUESTA ABIERTA DOC-004 (NO APROBADA; NO IMPLEMENTAR SIN OK)

Nota completa: `02 - GAME DESIGN DOCUMENT/Propuesta-Arranque-y-Casas.md`. El equipo pidió preparar, **solo como propuesta**, este rediseño que **modifica DEC-027 y DEC-029**:

- **Guion/cinemática de arranque:** la familia abandona al jugador **al entrar** en el pueblo (lobby); cae una **caja de alta calidad** con una pieza de reloj famoso aleatoria de rareza **al menos Ancestral** (11/12, o Atemporal 12/12); el jugador la observa; un **NPC le señala el camino** a las casas; ahí se vuelve jugable y arranca el tutorial.
- **Casas:** **5 piezas siempre** repartidas de forma amplia y distinta en armarios, gavetas, estufas…, con **30 s** para buscar (hoy el dueño despierta a los 15 s).
- **Capacidad de carga:** mejoras para agarrar varias piezas sin salir del camino, **tope free-to-play 3** (hoy DEC-027 permite 1→4 con 3 mejoras); el 4.º slot está sin decidir.
- **Aviso global Mítico+:** **3 s**, un solo banner **compacto y agrupado** para una o varias piezas (hoy 6 s y se sobrescriben).

**Antes de programar nada de esto**, Zadiel y Jhonn deben aprobar los **7 puntos del §7 de la nota** y registrar la decisión nueva. Las reservas de ART-018 y ART-019 ya están liberadas (DOC-006), así que no hay bloqueo de rutas, pero **sí** hay que abrir una tarea nueva con su reserva. No la presentes como canon ni la mezcles con las reglas vigentes.

## PENDIENTES EN ORDEN (a confirmar antes de ejecutar)

1. **ForgeGUI (INFRA-009):** Jhonn y Zadiel deciden si usan el plugin oficial o `.mcp.json`, crean su API key con scopes mínimos y comprueban `/mcp` + `library_search` gratis. Sin generaciones de pago ni publicaciones sin OK.
2. **DOC-004 (propuesta abierta):** aprobar o ajustar el guion/cinemática, 5 piezas por casa en 30 s, carga F2P hasta 3 y aviso Mítico+ de 3 s ([[Propuesta-Arranque-y-Casas]] §7), registrar la nueva DEC y abrir una tarea con reserva antes de implementar por fases. **Solo propuesta hasta entonces.**
3. **ART-018 (Zadiel; revisor Jhonn; reserva liberada en DOC-006, trabajo pendiente):** reabrir con nueva reserva; revisión de los bocetos del Lunamaster y del reloj de bolsillo; completar el contrato §7.3 (rotor/engranajes aún no separados); subir y dar permisos a iconos `ico_pz_*`/`ico_calibre_*`, láminas `vfx_*` y los 14 sonidos nuevos (`sfx_encajar`, 12 `sfx_armar_*`, `sfx_reloj_perfecto`); integrarlos en el código y validar el lote con `forgegui.py`. Los 18 relojes y las 72 piezas ya están subidos y montados.
4. **ART-019 / DEC-032 (Jhonn y Zadiel; reserva liberada en DOC-006, trabajo pendiente):** aprobar o rechazar la renovación visual dopamínica; si se aprueba, **reabrir con nueva reserva**, cargar los 6 scripts de `main` en la place, ejecutar `Plan-de-Pruebas` §35 en Play (PC y móvil), comprobar 53/53 pruebas y guardar **sin publicar**.
5. **Decisiones abiertas en el Registro (§5):** aprobar **DEC-032** y **DEC-025** (identidad «taller de relojería fantástico», ya aplicada en código), y que Zadiel revise **DEC-023** (precios y pases de entrenamiento, decidida por Jhonn). Ya están recogidas como propuestas en `Registro-de-Decisiones.md` §5; no las marques como aprobadas sin OK humano.
6. **DataStores:** activar *Enable Studio Access to API Services* en Studio y comprobar guardado/carga real fuera del «Modo de prueba».
7. **Balance de los pases altos (DEC-023):** subir `Config.MAX_TRAINED` y preparar zonas/mundo siguiente para que rindan los pases ×64–×512; hoy el tope limita su efecto.
8. **Pruebas pendientes en Play y servidor real:** compra real de un pase/producto con otra cuenta; servidor real con segunda cuenta (texturas y guardado); cinemática inicial con jugador nuevo (R-005; si se aprueba DOC-004, probar la nueva); etiqueta `[VIP]` visible en el chat; ocultar nombres de mascotas ajenas (2 clientes); mesa de armado en pantalla, aviso de piezas Míticas y piezas antiguas durante el Cronómetro; reinicio de zona coincidiendo con la avería (`HouseService.resetAll`, sin probar).
9. **Documentación (al día desde DOC-006):** [[Estado-del-Proyecto]], [[Dashboard]], [[Resumen-de-Diseno-y-Jugabilidad]], `game/README.md`, [[Pipeline-de-Arte]], [[Registro-de-Decisiones]] §5, [[Plan-de-Pruebas]] §36, [[Changelog]] y memorias de área ya reflejan la versión 37, 12 zonas, ForgeGUI, DOC-004 como propuesta y las reservas liberadas. Solo habrá que volver a actualizarlas cuando se aprueben decisiones nuevas o se carguen cambios en la place.
10. **Publicación:** solo con OK explícito de **Jhonn y Zadiel**. Claude nunca publica ni cambia permisos de la experiencia.
11. **Horizonte (solo propuestas):** Renacer, mundo nuevo a partir de 100T, música `mus_base`/`mus_persecucion` y revisión de dueños R15; todo requiere aprobación y tarea propia.

## Al cerrar

Anota el resultado en `Backlog.md` y en la `Memoria-de-Area.md` del área (cuando esté libre), haz `git pull`, commit descriptivo y `git push` a `main`, marca la reserva como **Completada** en `ACTIVE_TASKS.md` y súbela. Informa resumen, rutas, responsable/revisor, rama y commit, verificaciones reales, conflictos, propuestas por aprobar y próximo paso; luego pide liberar el bloqueo.
