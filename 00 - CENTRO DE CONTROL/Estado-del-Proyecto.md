# 📍 ESTADO DEL PROYECTO — BUILD A WATCH!

> Foto del proyecto actualizada el **2026-12-23** en **DOC-006** a partir de [[Resumen-de-Diseno-y-Jugabilidad]], [[Dashboard]], [[Backlog]], [[Changelog]], [[Registro-de-Decisiones]] y `game/src`. Sustituye la foto antigua del 2026-11-20 (INFRA-004), que describía la versión 9 y un error de `Ui.luau` ya corregido. Esta nota **no aprueba nada**: las decisiones siguen su estado en el Registro y las pruebas aquí citadas son las ejecutadas y documentadas en [[Plan-de-Pruebas]].

## 1. En una frase

El juego está implementado en `game/src` (**27 scripts**) y la place oficial tiene la **versión 37 guardada sin publicar**; las pruebas automáticas en Play llegaron a **53/53** (versión 35), pero **los cambios posteriores de ART-019 no están cargados en la place** y siguen pendientes DataStores, compra real, servidor con segunda cuenta y la aprobación de varias decisiones y de la propuesta [[Propuesta-Arranque-y-Casas]] (DOC-004).

## 2. Datos clave

| Dato | Valor |
|---|---|
| Place oficial | **84500108687089** («Reloj creation oficial 1»), universo **10778093657** |
| Dueño | Jhonn (**Lubu465**); Zadiel (**zadiel799**) colabora en Team Create |
| Versión guardada | **37** (2026-11-21, ART-016). **Sin publicar** |
| Repositorio | `ROBLOX-0GAME/ROBLOX-GAME-` (**público**), rama `main`, flujo directo (DEC-009) |
| Equipo | Zadiel y Jhonn deciden y revisan todo (DEC-020); Cuenta B sin asignar |
| Código | `game/src` (27 scripts Luau, Rojo 7.7.1); `default.project.json` mantiene `servePlaceIds` vacío |
| Arte | `art/` (Blender, Material Maker, Krita, Audacity) + **ForgeGUI** ([[ForgeGUI]], INFRA-009) |
| Arranque de sesión | `.claude/PROMPT_DE_ARRANQUE.md` (DOC-005: 11 pendientes en orden, ForgeGUI y «pregunta antes de actuar») |

## 3. Qué es el juego

Simulador de Roblox de **fabricar relojes de lujo ficticios** (sin marcas ni logos reales, DEC-031):
- **12 zonas** (DEC-024) cada vez más ricas, con casas vigiladas y piezas únicas por servidor; para entrar hace falta velocidad. Si el dueño de la casa te atrapa, pierdes el botín.
- **18 relojes** (12 rarezas, DEC-028) que se arman con 4 clases de pieza en la mesa del plot, se venden o se exhiben en vitrinas con ingreso pasivo.
- Progresión por velocidad (mejoras, caminadora, mascotas, pases), jefe cooperativo (**Cronómetro Maestro**), historia inicial con la pieza del legado, tutorial y ruleta diaria.
- Detalle canónico en [[Resumen-de-Diseno-y-Jugabilidad]]; cifras aprobadas en [[Registro-de-Decisiones]].

## 4. Lo que está hecho

### 4.1 Organización, gobierno y herramientas
- **Bóveda Obsidian** con 13 áreas, memorias de área, [[Backlog]], [[Changelog]] y [[Registro-de-Decisiones]].
- **Reservas** en [[ACTIVE_TASKS]] con hook local (INFRA-001) y Obsidian Git cada 5 min (INFRA-002, DEC-009). Tras DOC-006 **no hay reservas bloqueantes**: ART-018 y ART-019 pasaron a «Cancelada» para liberar rutas, sin dar por terminado ni aprobado su trabajo.
- **Equipo:** Zadiel y Jhonn (INFRA-003, DEC-020); MacBook de Zadiel válida para todo el proyecto (DEC-021).
- **ForgeGUI (INFRA-009):** nota canónica [[ForgeGUI]], guía `.claude/forgegui-setup.md`, `.mcp.json` con `${FORGEGUI_API_KEY}` y validador `game/tools/forgegui.py` (probado con ejemplo válido y manifiesto malicioso). **Sin claves en el repo ni generaciones de pago.**
- **Prompt de arranque (DOC-003 → DOC-005):** `.claude/PROMPT_DE_ARRANQUE.md` ordena los pendientes, incluye ForgeGUI y la regla de preguntar antes de actuar, y marca [[Propuesta-Arranque-y-Casas]] como propuesta abierta.

### 4.2 Código del juego
- **DEV-001…027:** base técnica (DataStore con bloqueo de sesión, remotos seguros), robo por zonas con dueños y persecución, taller, tienda, museo, jefe, tutorial, plot propio, mascotas, ruleta, HUD multiplataforma, capacidad de carga, 12 zonas, 12 rarezas, 18 relojes, mejoras y pases. Reglas puras en `PlayerLogic` con pruebas en `game/src/ServerScriptService/Server/Tests/PlayerLogic.spec.luau`.
- **ART-015/ART-016:** identidad visual «taller de relojería fantástico» y HUD pulido, probados en Play (53/53, [[Plan-de-Pruebas]] §34) y guardados en versión 37.
- **ART-019 (en `main`, sin cargar en la place):** 6 scripts con la renovación visual dopamínica (propuesta DEC-032), validados solo con `build.py`. Pendiente de decisión, carga en Studio y prueba §35.

### 4.3 Arte
- **ART-001…011:** pipeline low-poly y PBR, 11 materiales de Material Maker, paleta común, iconos y sonidos base, script de subida.
- **ART-008:** 20 modelos PBR y 43 mapas subidos e importados en la place oficial (IDs en `art/texturas/ids_roblox.md`).
- **ART-012…017:** 13 modelos de identidad visual para las zonas, probados y guardados en la place.
- **ART-018 (reserva liberada):** bocetos del Lunamaster y del reloj de bolsillo en `art/referencias/`; **pendiente** la revisión de Jhonn, el contrato §7.3, iconos, `vfx_*` y 14 sonidos nuevos, y su integración con ForgeGUI.

## 5. Lo comprobado de verdad (no solo en papel)

| Comprobación | Resultado | Cuándo |
|---|---|---|
| `python game/tools/build.py --check` | ✅ Sin errores (27 scripts, 113 `require`; 1 aviso preexistente) | DOC-003/005 |
| Compilación local con Rojo 7.7.1 | ✅ Correcta | ART-019 / DOC-003 |
| Validador `game/tools/forgegui.py` | ✅ 3 assets válidos → 0 errores; manifiesto malicioso → 9 errores | INFRA-009 |
| Play: pruebas automáticas | ✅ **53/53** en la place guardada (versión 35) | ART-016 / [[Plan-de-Pruebas]] §34 |
| Place = `game/src` de `main` | ⚠️ **No** incluye los 6 scripts de ART-019 (versión 37 sigue en la place) | 2026-12-23 |
| Prueba en servidor real con otra cuenta | ⏳ No hecha | — |
| API key en GitHub | ✅ **No hay ninguna** en archivos ni historial (repo público) | INFRA-004/009 |

## 6. Lo que falta, por prioridad

### 🔴 Bloquea la fase online
1. **DataStores:** activar *Enable Studio Access to API Services* en Studio; sin esto el juego va en «Modo de prueba» y no guarda.
2. **Cargar y probar ART-019 / DEC-032:** si Jhonn y Zadiel aprueban la renovación visual, cargar los 6 scripts de `main` en la place, ejecutar [[Plan-de-Pruebas]] §35 en Play (PC y móvil), comprobar 53/53 y guardar **sin publicar**. Hoy solo pasa `build.py`.
3. **DOC-004 (propuesta abierta):** decidir los 7 puntos de [[Propuesta-Arranque-y-Casas]] (cinemática con abandono + caja + NPC, 5 piezas/casa en 30 s, carga F2P hasta 3 y aviso Mítico+ de 3 s) y registrar la decisión nueva antes de programar; modifica DEC-027 y DEC-029.

### 🟠 Pendiente de aprobación (Zadiel y Jhonn, DEC-020)
4. **DEC-032** (renovación visual), **DEC-025** (identidad «taller de relojería fantástico», ya aplicada en código) y **revisión de Zadiel de DEC-023** (precios y pases de entrenamiento, decidida por Jhonn). Registrar en [[Registro-de-Decisiones]].
5. **ForgeGUI:** decidir plugin oficial vs `.mcp.json`, crear la API key con scopes mínimos y probar `library_search` gratis; cualquier generación de pago o importación requiere OK explícito.

### 🟡 Pruebas y configuración pendientes
6. **Compra real** de un pase/producto con otra cuenta y rellenar `Config.GAMEPASS_IDS` / `PRODUCT_IDS` / `SOUND_IDS` / `ICON_IDS` con los IDs reales.
7. **Servidor real con segunda cuenta:** texturas y guardado; ocultar nombres de mascotas ajenas (2 clientes) y `[VIP]` visible en el chat.
8. **Pruebas de juego sin cubrir:** cinemática inicial con jugador nuevo (R-005; si se aprueba DOC-004, la nueva), mesa de armado en pantalla, aviso de piezas Míticas, piezas antiguas durante el Cronómetro y reinicio de zona coincidiendo con la avería (`HouseService.resetAll`).
9. **Balance de pases altos (DEC-023):** subir `Config.MAX_TRAINED` y preparar zonas/mundo siguiente para que rindan los pases ×64–×512.
10. **Horizonte (solo propuestas):** Renacer, mundo nuevo a partir de 100T, música `mus_base`/`mus_persecucion` y revisión de dueños R15.

### ⚪ Publicación
11. **Publicar** (File → Publish): **solo con OK explícito de Jhonn y Zadiel**. Claude nunca publica, usa force push ni cambia permisos.

## 7. Seguridad: claves y credenciales

- **No se guarda ninguna clave en GitHub** (repo público): ni `ROBLOX_API_KEY` ni `FORGEGUI_API_KEY`; en `.mcp.json` se usa `${FORGEGUI_API_KEY}`.
- Si un script de subida la necesita, va **solo en variable de entorno local** o como **secreto cifrado de GitHub Actions** (`gh secret set`), nunca en un archivo.
- Si una clave se pegó en un chat o sitio compartido, revócala y crea una nueva en create.roblox.com → Open Cloud → API Keys con la caducidad más corta posible.

## 8. Siguiente paso recomendado

1. Activar DataStores en Studio y decidir **ART-019 / DEC-032** (cargar, probar §35 y guardar sin publicar, o descartar).
2. Revisar los **7 puntos de DOC-004** y registrar la decisión que corresponda (modifica DEC-027/DEC-029).
3. Cerrar **DEC-025**, **DEC-032** y la revisión de **DEC-023** en el Registro.
4. Configurar ForgeGUI (plugin o `.mcp.json`) y decidir si se usa para la caja y el NPC de la cinemática y los assets pendientes de ART-018, con límite de coste aprobado.
5. Completar las pruebas pendientes en Play y servidor real; **publicar solo con OK de ambos**.

---

[[Dashboard]] · [[Resumen-de-Diseno-y-Jugabilidad]] · [[Backlog]] · [[Changelog]] · [[Registro-de-Decisiones]] · [[Propuesta-Arranque-y-Casas]] · [[ForgeGUI]] · [[ACTIVE_TASKS|Reservas]]
