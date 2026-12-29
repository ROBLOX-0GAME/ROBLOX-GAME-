# 📍 ESTADO DEL PROYECTO — BUILD A WATCH!

> Actualización de la beta interna, 28 de diciembre de 2026. Fuentes [[Backlog]], [[Registro-de-Decisiones]], [[Plan-de-Pruebas]] y el árbol Rojo. Los cierres técnicos mantienen las revisiones humanas indicadas.

## 1. En una frase

Build a Watch está guardado sin publicar en Studio, con 118 pruebas correctas en escritorio y móvil simulado. La validación con dos cuentas, los dispositivos físicos y las compras reales siguen abiertos.

## 2. Datos clave

| Dato | Valor |
|---|---|
| Place oficial | **84500108687089** («Reloj creation oficial 1»), universo **10778093657** |
| Dueño | Jhonn (**Lubu465**); Zadiel (**zadiel799**) colabora en Team Create |
| Versión guardada | Guardado en Studio el 28 de diciembre, versión 114. **Sin publicar** |
| Repositorio | `ROBLOX-0GAME/ROBLOX-GAME-` (**público**), rama `main`, flujo directo (DEC-009) |
| Equipo | Zadiel y Jhonn deciden y revisan todo (DEC-020); Cuenta B sin asignar |
| Código | `game/src` (85 scripts Luau con Rojo). `default.project.json` apunta a la place oficial |
| Arte | `art/` (Blender, Material Maker, Krita, Audacity) + **ForgeGUI** ([[ForgeGUI]], INFRA-009) |
| Arranque de sesión | `.claude/PROMPT_DE_ARRANQUE.md` (DOC-005, histórico del 23 de diciembre. Ver esta nota para las prioridades actuales) |

## 3. Qué es el juego

Simulador de Roblox de **fabricar relojes de lujo ficticios** (sin marcas ni logos reales, DEC-031):
- **12 zonas** (DEC-024) cada vez más ricas, con casas vigiladas y piezas únicas por servidor; para entrar hace falta velocidad. Si el dueño de la casa te atrapa, pierdes el botín.
- **18 relojes** (12 rarezas, DEC-028) que se arman con 4 clases de pieza en la mesa del plot, se venden o se exhiben en vitrinas con ingreso pasivo.
- Progresión por velocidad (mejoras, caminadora, mascotas, pases), jefe cooperativo (**Cronómetro Maestro**), historia inicial con la pieza del legado, tutorial y ruleta diaria.
- Detalle canónico en [[Resumen-de-Diseno-y-Jugabilidad]]; cifras aprobadas en [[Registro-de-Decisiones]].

## 4. Integraciones guardadas en Studio

- ART-020 a ART-030. Escena del legado, taller, 48 casas, ciudad, compañeros con mallas y estelas, premios animados y respaldo de rendimiento. DEC-032 autorizada para integrar y probar. DEC-033 aplicada a la búsqueda, la carga y los avisos.
- DEV-028 y DEV-029. Guía del primer reloj, mesa, venta, vitrina, persecución por las puertas y cobertura.
- UI-010 y DEC-034. HUD compacto, rueda vinculada al premio del servidor, mochila común por compañero, desmontaje con receta guardada y ajuste de marcha en la base. Ver [[UI-UX]].
- DEV-030 y DEV-031. Consulta de precios, reglas de artículos aleatorios, reintento de recibos y primera partida. Los guiones iniciales se mantienen. La recuperación de piezas no afecta a los relojes antiguos sin receta.

- DEV-032. Avance de entrenamiento por sesión, tiempos de acceso y comparación de mejoras. Ver [[Economia-y-Progresion]].

- DEV-033. Comparación y cambio de relojes en vitrinas. 180 simulaciones en [[Economia-y-Progresion]], sin modificar los multiplicadores.

## 5. Pruebas realizadas

DEV-036 integra un taller independiente con cuatro marcos visibles. Se verificaron 90 recetas con datos temporales.

DEV-035 añade brújula, guía de escape e historial de cinco entregas con tiempos por pieza.

DEV-034 incorpora rutas desde Carga, regreso guiado y aviso de cierre. Se verificaron 48 puertas y cinco recorridos. Ver [[Economia-y-Progresion]].

QA-002 confirmó una sola entrega por objeto en copias de las 48 casas con dos perfiles de servidor y comprobó el reinicio del Cronómetro. El detalle de cada ensayo y sus límites está en [[Plan-de-Pruebas]]. Se consultaron 23 artículos sin comprar. Se simularon inventarios, recibos, bloqueo de sesión y primer ingreso. No se modificaron permisos. La compilación estática de game/tools/build.py --check comprueba 265 dependencias y avisa de la carga dinámica de PlayerModule en Intro.

### Ensayos del 28 de diciembre

Dos clientes simulados completaron diez rondas, cinco depósitos, replicación de mascota y atributo VIP y salida de un cliente. Cien ciclos de reconexión en memoria y 23 precios de una región. Colección de 18 relojes en el visor de armado, montaje animado, taller y presentación de la historia. Guion alternativo y entrenamiento de prueba apagados. Material promocional en `art/promo`. Ver [[11 - TESTING Y BUGS/Memoria-de-Area]] para resultados y límites.

## 6. Pendientes

Beta con personas, dispositivos físicos, persistencia en servicio, medición de rutas largas, analíticas tras publicación autorizada por el equipo, validación regional y 16 IDs de audio. La simulación anterior cubre solo una parte de los siguientes escenarios.


1. Verificar con dos cuentas la visibilidad de mascotas ajenas, la etiqueta VIP, competencia por la misma pieza, persecución y persistencia al reconectar. Probar primera cuenta real y dispositivos físicos.
2. Revisar con Zadiel y Jhonn los bocetos de ART-018, el guion, la caja y el NPC, DEC-025 y el balance de pases altos DEC-023. Evaluar los saldos anteriores sin procedencia en perfiles con recibos.
3. Validar el destino de los recursos antes de subirlos, cotizaciones de otras regiones y, con autorización independiente, una compra real. No modificar permisos ni publicar.

## 7. Seguridad: claves y credenciales

- **No se guarda ninguna clave en GitHub** (repo público): ni `ROBLOX_API_KEY` ni `FORGEGUI_API_KEY`; en `.mcp.json` se usa `${FORGEGUI_API_KEY}`.
- Si un script de subida la necesita, va **solo en variable de entorno local** o como **secreto cifrado de GitHub Actions** (`gh secret set`), nunca en un archivo.
- Si una clave se pegó en un chat o sitio compartido, revócala y crea una nueva en create.roblox.com → Open Cloud → API Keys con la caducidad más corta posible.

## 8. Siguiente prueba recomendada

Dos jugadores intentan recoger la misma pieza. Comprobar que solo uno obtiene el botín y que el otro mantiene su carga y temporizador. Repetir al coincidir con el reinicio de zona y comprobar la persistencia de las piezas ya depositadas.

## Archivo de DOC-006, 23 de diciembre de 2026

> [!example]- Estado histórico previo a las integraciones posteriores. Las prioridades vigentes están en la sección 6.
> ## 4. Lo que está hecho
>
> ### 4.1 Organización, gobierno y herramientas
> - **Bóveda Obsidian** con 13 áreas, memorias de área, [[Backlog]], [[Changelog]] y [[Registro-de-Decisiones]].
> - **Reservas** en [[ACTIVE_TASKS]] con hook local (INFRA-001) y Obsidian Git cada 5 min (INFRA-002, DEC-009). Tras DOC-006 **no hay reservas bloqueantes**: ART-018 y ART-019 pasaron a «Cancelada» para liberar rutas, sin dar por terminado ni aprobado su trabajo.
> - **Equipo:** Zadiel y Jhonn (INFRA-003, DEC-020); MacBook de Zadiel válida para todo el proyecto (DEC-021).
> - **ForgeGUI (INFRA-009):** nota canónica [[ForgeGUI]], guía `.claude/forgegui-setup.md`, `.mcp.json` con `${FORGEGUI_API_KEY}` y validador `game/tools/forgegui.py` (probado con ejemplo válido y manifiesto malicioso). **Sin claves en el repo ni generaciones de pago.**
> - **Prompt de arranque (DOC-003 → DOC-005):** `.claude/PROMPT_DE_ARRANQUE.md` ordena los pendientes, incluye ForgeGUI y la regla de preguntar antes de actuar, y marca [[Propuesta-Arranque-y-Casas]] como propuesta abierta.
>
> ### 4.2 Código del juego
> - **DEV-001…027:** base técnica (DataStore con bloqueo de sesión, remotos seguros), robo por zonas con dueños y persecución, taller, tienda, museo, jefe, tutorial, plot propio, mascotas, ruleta, HUD multiplataforma, capacidad de carga, 12 zonas, 12 rarezas, 18 relojes, mejoras y pases. Reglas puras en `PlayerLogic` con pruebas en `game/src/ServerScriptService/Server/Tests/PlayerLogic.spec.luau`.
> - **ART-015/ART-016:** identidad visual «taller de relojería fantástico» y HUD pulido, probados en Play (53/53, [[Plan-de-Pruebas]] §34) y guardados en versión 37.
> - **ART-019 (en `main`, sin cargar en la place):** 6 scripts con la renovación visual dopamínica (autorizada DEC-032), validados solo con `build.py`. Pendiente de carga en Studio y prueba §35.
>
> ### 4.3 Arte
> - **ART-001…011:** pipeline low-poly y PBR, 11 materiales de Material Maker, paleta común, iconos y sonidos base, script de subida.
> - **ART-008:** 20 modelos PBR y 43 mapas subidos e importados en la place oficial (IDs en `art/texturas/ids_roblox.md`).
> - **ART-012…017:** 13 modelos de identidad visual para las zonas, probados y guardados en la place.
> - **ART-018 (reserva liberada):** bocetos del Lunamaster y del reloj de bolsillo en `art/referencias/`; **pendiente** la revisión de Jhonn, el contrato §7.3, iconos, `vfx_*` y 14 sonidos nuevos, y su integración con ForgeGUI.
>
> ## 5. Lo comprobado de verdad (no solo en papel)
>
> | Comprobación | Resultado | Cuándo |
> |---|---|---|
> | `python game/tools/build.py --check` | ✅ Sin errores (27 scripts, 113 `require`; 1 aviso preexistente) | DOC-003/005 |
> | Compilación local con Rojo 7.7.1 | ✅ Correcta | ART-019 / DOC-003 |
> | Validador `game/tools/forgegui.py` | ✅ 3 assets válidos → 0 errores; manifiesto malicioso → 9 errores | INFRA-009 |
> | Play: pruebas automáticas | ✅ **53/53** en la place guardada (versión 35) | ART-016 / [[Plan-de-Pruebas]] §34 |
> | Place = `game/src` de `main` | ⚠️ **No** incluye los 6 scripts de ART-019 (versión 37 sigue en la place) | 2026-12-23 |
> | Prueba en servidor real con otra cuenta | ⏳ No hecha | — |
> | API key en GitHub | ✅ **No hay ninguna** en archivos ni historial (repo público) | INFRA-004/009 |
>
> ## 6. Lo que falta, por prioridad
>
> ### 🔴 Bloquea la fase online
> 1. **DataStores:** activar *Enable Studio Access to API Services* en Studio; sin esto el juego va en «Modo de prueba» y no guarda.
> 2. **Cargar y probar ART-019 / DEC-032:** cargar los 6 scripts de `main` en la place, ejecutar [[Plan-de-Pruebas]] §35 en Play (PC y móvil), comprobar 53/53 y guardar **sin publicar**. Hoy solo pasa `build.py` (la integración de los cambios está hecha en [[Backlog]] ART-030).
> 3. **DOC-004 (propuesta abierta):** decidir los 7 puntos de [[Propuesta-Arranque-y-Casas]] (cinemática con abandono + caja + NPC, 5 piezas/casa en 30 s, carga F2P hasta 3 y aviso Mítico+ de 3 s) y registrar la decisión nueva antes de programar; modifica DEC-027 y DEC-029.
>
> ### 🟠 Pendiente de aprobación (Zadiel y Jhonn, DEC-020)
> 4. **DEC-025** (identidad «taller de relojería fantástico», ya aplicada en código) y **revisión de Zadiel de DEC-023** (precios y pases de entrenamiento, decidida por Jhonn). Registrar en [[Registro-de-Decisiones]].
> 5. **ForgeGUI:** decidir plugin oficial vs `.mcp.json`, crear la API key con scopes mínimos y probar `library_search` gratis; cualquier generación de pago o importación requiere OK explícito.
>
> ### 🟡 Pruebas y configuración pendientes
> 6. **Compra real** de un pase/producto con otra cuenta y rellenar `Config.GAMEPASS_IDS` / `PRODUCT_IDS` / `SOUND_IDS` / `ICON_IDS` con los IDs reales.
> 7. **Servidor real con segunda cuenta:** texturas y guardado; ocultar nombres de mascotas ajenas (2 clientes) y `[VIP]` visible en el chat.
> 8. **Pruebas de juego sin cubrir:** cinemática inicial con jugador nuevo (R-005; si se aprueba DOC-004, la nueva), mesa de armado en pantalla, aviso de piezas Míticas, piezas antiguas durante el Cronómetro y reinicio de zona coincidiendo con la avería (`HouseService.resetAll`).
> 9. **Balance de pases altos (DEC-023):** subir `Config.MAX_TRAINED` y preparar zonas/mundo siguiente para que rindan los pases ×64–×512.
> 10. **Horizonte (solo propuestas):** Renacer, mundo nuevo a partir de 100T, música `mus_base`/`mus_persecucion` y revisión de dueños R15.
>
> ### ⚪ Publicación
> 11. **Publicar** (File → Publish): **solo con OK explícito de Jhonn y Zadiel**. Claude nunca publica, usa force push ni cambia permisos.
>
