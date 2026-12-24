
# 🎨 PIPELINE DE ARTE — BUILD A WATCH!

> Creado en ART-001 (2026-11-20). **Zadiel y Jhonn deciden y revisan todo**, también dirección visual y assets (DEC-020; Cuenta B sin asignar). Desde INFRA-009 (2026-12-23) el pipeline se complementa con **[[ForgeGUI]]**. Todo lo que aquí aparece es **propuesta** hasta que el equipo lo apruebe ([[Registro-de-Decisiones]]); las referencias a «Cuenta B» o a la MacBook sin Studio quedan superadas por DEC-020 y DEC-021.

## 1. Herramientas

| Herramienta | Versión instalada (PC de Jhonn · MacBook de Zadiel) | Uso |
|---|---|---|
| Blender | 5.3 · 5.3 (Apple Silicon) | Modelado 3D low-poly, exportación FBX. Admite scripts: Claude genera modelos base con Python. |
| Krita | instalada | Paleta, texturas pintadas, iconos de la interfaz y arte 2D. |
| Material Maker | 1.8 (portable, en el Escritorio) · 1.8 (`/Applications`, binario universal) | Materiales procedurales (metal, madera, cristal) cuando se pase a más detalle. |
| Audacity | 4 | Edición de efectos de sonido y música. |
| Roblox Studio | PC Windows de desarrollo y MacBook de Zadiel (DEC-021) | Importar modelos (3D Importer), subir texturas y audio (Asset Manager), probar en Play y guardar la place. |
| ForgeGUI | integrada en INFRA-009 (`.mcp.json` / plugin `mcp@forgegui`) | Generar y preparar modelos, GUI, VFX y audio de Roblox; **búsqueda gratuita primero**, validar con `game/tools/forgegui.py` antes de Studio. Sin claves en el repo ni gasto sin OK. |
| Substance 3D Painter | no instalado | Mencionado en la idea original; Material Maker cubre su papel por ahora. |

## 2. Estilo visual (propuesta)

- **Low-poly colorido tipo simulador de Roblox:** formas simples, sombreado plano y colores saturados de una paleta común.
- Primero se hacen modelos base (por script o a mano) y después se detallan a mano con las herramientas.
- **Una sola textura de paleta** (`art/texturas/export/tex_paleta.png`, 256×256, 16 colores en celdas de 64 px). Cada cara del modelo apunta con sus UV al centro de una celda. Así hay un único material para todo y la paleta se retoca en Krita sin rehacer los modelos.
- Paleta inicial: negro, gris oscuro, gris, blanco, madera, madera oscura, dorado, bronce, rojo, naranja, verde, verde oscuro, azul, azul oscuro, morado y cian. Los valores exactos están en `art/blender/scripts/arte_comun.py`.
- **Sin marcas reales:** las marcas de relojería son inspiración, no permiso de uso (memoria del área 12).

## 3. Carpeta `art/` (fuentes y exportaciones, en Git)

```
art/
  blender/scripts/   generadores Python (arte_comun.py, generar_todo.py, vista_previa.py)
  blender/fuentes/   .blend de cada modelo
  export/modelos/    .fbx listos para Roblox
  export/vistas/     imágenes de vista previa (para revisar sin abrir Blender)
  texturas/fuentes/  .kra (Krita) y .ptex (Material Maker)
  texturas/export/   .png listos para Roblox (tex_paleta.png, iconos)
  audio/fuentes/     proyectos .aup3 (Audacity)
  audio/export/      .ogg o .mp3 listos para Roblox
  referencias/       imágenes de referencia con su licencia anotada
```

Según DEC-001, **Roblox Studio guarda los assets ya importados en la place** y Git guarda las fuentes y exportaciones de `art/`.

## 4. Formatos, escala y límites

| Tipo | Formato | Reglas |
|---|---|---|
| Modelo | FBX (una malla por pieza) | **1 unidad de Blender = 1 stud.** Origen en la base, centrado. Sombreado plano. Pocos triángulos: el objetivo low-poly es menos de 1.000 por objeto (Roblox admite muchos más por malla; comprobar el límite vigente en el Creator Hub). |
| Textura | PNG | Máximo 1024×1024 (Roblox reduce lo que sea mayor). En low-poly basta con la paleta de 256×256. |
| Icono de la interfaz | PNG con transparencia | 256×256, en Krita. |
| Audio | OGG o MP3 | Efectos cortos (menos de 2 s), volumen normalizado en Audacity. Comprobar los límites de subida vigentes en el Creator Hub. |

**Nombres:** `mdl_` modelo, `tex_` textura, `ico_` icono, `sfx_` efecto, `mus_` música. En minúsculas, sin tildes ni espacios. Ejemplos: `mdl_caminadora.fbx`, `sfx_robar.ogg`.

## 5. Flujo de trabajo

1. **Modelo base:** ejecuta los generadores desde la raíz del repositorio.
   ```
   # Windows
   "C:\Program Files\Blender Foundation\Blender 5.3\blender.exe" --background --factory-startup --python art/blender/scripts/generar_todo.py
   # macOS
   /Applications/Blender.app/Contents/MacOS/Blender --background --factory-startup --python art/blender/scripts/generar_todo.py
   ```
   Desde ART-006, `generar_todo.py` **no** regenera los relojes (los hace `relojes_detallados.py`, ver «Materiales PBR de los relojes»); solo lo hace si se piden por nombre.
   O modela a mano en Blender respetando la escala y la paleta.
2. **Vista previa:** con `vista_previa.py` (mismo comando) se generan `art/export/vistas/*.png`, para revisar en Obsidian o GitHub.
3. **Detallar a mano** en Blender, Krita y Material Maker. Guarda la fuente en `art/` y vuelve a exportar.
4. **Importar en Studio:** abre la place oficial → **3D Importer** → elige el FBX → unidad **Stud** → importar. Sube `tex_paleta.png` (Asset Manager) y ponla como `TextureID` del MeshPart. Guarda el modelo en **`ReplicatedStorage/Assets/`** (crea la carpeta `Assets`) con su nombre exacto (`mdl_caminadora`). Va en ReplicatedStorage porque el cliente también usa algunos, como la pieza del legado.
5. **Conectado al juego (DEV-014, `AssetLibrary`):** al pulsar Play, cada servicio busca su modelo en `ReplicatedStorage/Assets`.
   - Si **existe**, lo coloca sobre la pieza provisional (base con base, centrado) y oculta la pieza, que conserva colisiones, avisos y lógica.
   - Si **no existe**, se queda la pieza provisional. El juego nunca se rompe por un asset que falte.
   - **Orientación:** el frente del asset debe mirar hacia su LookVector (−Z en Studio). Si al importarlo quedó girado, añade al asset el atributo numérico **`GiroY`** (grados, por ejemplo 180) y no hay que tocar código.
   - **Decoración:** árboles, farolas, bancas, vallas, rocas, cajas, carteles de zona, postes de las puertas y el arco de salida aparecen solos al importar sus modelos.
   - **Dueños de las casas:** crea en Studio un personaje R15 (Avatar → Build Rig y ropa o accesorios **originales**) y guárdalo como `npc_dueno_z1` … `npc_dueno_z5` (o `npc_dueno` para todas las zonas). Debe tener `Humanoid` y `HumanoidRootPart`.
   - **Sonidos:** sube cada `art/audio/export/sfx_*.ogg` y pega su ID en `Config.SOUND_IDS` (por ejemplo `robar = 1234567890`). **Iconos:** sube cada `ico_*.png` y pega su ID en `Config.ICON_IDS`. Con 0 no suenan ni se muestran.
6. **Registrar** el asset en la lista (§7) y en el [[Changelog]], con autor y licencia si aplica.

> **Place oficial:** **84500108687089** («Reloj creation oficial 1», universo 10778093657, dueño Jhonn; zadiel799 colabora en Team Create). La place que genera `build.py` o Rojo solo contiene código; los modelos se guardan en la place oficial, en `ReplicatedStorage/Assets`. Desde ART-008 están dentro los 20 modelos PBR (relojes, piezas robables, legado y cápsulas); IDs en `art/texturas/ids_roblox.md`. `servePlaceIds` sigue vacío: activarlo es una tarea de código aparte.

### Notas de importación (ART-002)

- **Orientación:** en Blender, el **frente** de cada modelo (puertas, carteles, pantallas) mira hacia **−Y**. En Studio se rota el modelo para que el frente mire hacia donde mira su pieza provisional.
- **Casas huecas:** son una sola malla con interior. En Studio, pon el MeshPart con `CollisionFidelity = PreciseConvexDecomposition` para poder entrar por la puerta. Si no basta, sepáralas en paredes en Blender.
- **Piezas robables, vitrinas y decoración pequeña:** `CanCollide = false`, igual que las piezas provisionales.
- **Revisión rápida:** `vista_previa.py` genera `art/export/vistas/_hoja_contactos.png` con todos los modelos en una imagen.

### Materiales PBR de los relojes (ART-006, propuesta)

Los 6 relojes dejan la textura de paleta y usan **materiales PBR** (metal, cristal, esmalte, cuero y gemas), sin perder la forma low-poly ni el sombreado plano. El resto de modelos sigue con la paleta.

**1. Materiales (Material Maker 1.8).** `art/blender/scripts/materiales_pbr.py` escribe un proyecto por material (`art/texturas/fuentes/mm_<material>.ptex`), lo exporta con Material Maker por línea de comandos (`--export-material`, 512 px) y deja 4 mapas por material en `art/texturas/export/`:

| Material | Uso | Rugosidad | Metálico |
|---|---|---|---|
| `metal_oro_pulido` | Cajas, coronas y asas de oro | 0,12–0,22 | 1 |
| `metal_oro_cepillado` | Biseles y esfera del Real (vetas finas) | 0,30–0,45 | 1 |
| `metal_acero` | Pulsera y cronógrafo, índices | 0,26–0,40 | 1 |
| `cristal_zafiro` | Cristal (azulado, liso) | 0,02–0,06 | 0 |
| `esmalte_blanco`, `esmalte_negro`, `esmalte_azul` | Esferas, números romanos y agujas | 0,08–0,16 | 0 |
| `cuero_correa` | Correa de la pulsera (grano) | 0,55–0,80 | 0 |
| `gema_rubi`, `gema_diamante`, `gema_zafiro` | Gemas talladas (facetas en el normal) | 0,01–0,08 | 0 |

Archivos de cada material: `tex_<material>_color.png`, `_normal.png` (espacio tangente, convención OpenGL, la de Roblox), `_rugosidad.png` y `_metalico.png`. Los `.ptex` se pueden abrir y retocar en Material Maker; después se exporta con `-- sin_ptex` para no sobrescribirlos.

**2. Modelos (Blender).** `art/blender/scripts/relojes_detallados.py` construye cada reloj con caja, tapa, bisel, esfera, índices o números romanos, agujas a las 10:10, cristal, corona y gemas talladas. Une las piezas **por material** (una malla por material, con el nombre del material), desenvuelve las UV con *Smart UV Project* y exporta a `art/export/modelos/` con el **mismo nombre** de antes. El `.blend` queda en `art/blender/fuentes/` con los materiales enlazados por ruta relativa.

| Reloj | Triángulos | Mallas (MeshParts) |
|---|---|---|
| `mdl_reloj_bolsillo` | 1.456 | oro pulido, oro cepillado, esmalte blanco/negro/azul, cristal |
| `mdl_reloj_pulsera` | 960 | acero, esmalte azul, cuero, cristal |
| `mdl_reloj_cronografo` | 1.376 | acero, esmalte azul/blanco/negro, cristal |
| `mdl_reloj_legado` | 1.538 | oro pulido/cepillado, esmalte blanco/negro/azul, zafiros, cristal |
| `mdl_reloj_real` | 1.566 | oro pulido/cepillado, esmalte negro, rubíes, cristal |
| `mdl_reloj_millonario` | 2.090 | oro pulido, esmalte negro, diamantes, cristal |

**3. Vistas previas.** `vista_previa.py` renderiza con **EEVEE** (cielo en degradado y luz de estudio) los `.blend` marcados con `render_pbr`; el resto sigue con Workbench. También actualiza la hoja de contactos.

**Comandos** (desde la raíz del repositorio; en Windows cambia la ruta de Blender por `"C:\Program Files\Blender Foundation\Blender 5.3\blender.exe"`):
```
/Applications/Blender.app/Contents/MacOS/Blender --background --factory-startup --python art/blender/scripts/materiales_pbr.py
/Applications/Blender.app/Contents/MacOS/Blender --background --factory-startup --python art/blender/scripts/relojes_detallados.py
/Applications/Blender.app/Contents/MacOS/Blender --background --factory-startup --python art/blender/scripts/vista_previa.py
```
`materiales_pbr.py` busca Material Maker en `/Applications` (macOS) o en `Escritorio/material_maker*` (Windows); si está en otro sitio, indica su ruta en la variable de entorno `MATERIAL_MAKER`.

**4. Montarlos en Roblox Studio (PC Windows).**
1. **3D Importer** → `mdl_reloj_<nombre>.fbx` → unidad **Stud**. Se importa como un **Model** con un MeshPart por material (`metal_oro_pulido`, `cristal_zafiro`…). Guárdalo en `ReplicatedStorage/Assets` con su nombre exacto (`mdl_reloj_bolsillo`). `AssetLibrary` ya acepta Models.
2. Sube con el **Asset Manager** los 4 mapas de cada material usado (`art/texturas/export/tex_<material>_*.png`). Se suben una vez y se reutilizan en todos los relojes.
3. En cada MeshPart: borra el `TextureID` si lo trae y añade un **`SurfaceAppearance`** con `ColorMap` = `_color`, `NormalMap` = `_normal`, `RoughnessMap` = `_rugosidad` y `MetalnessMap` = `_metalico`. Truco: monta un `SurfaceAppearance` por material una vez y cópialo a los MeshParts con el mismo nombre.
4. **Cristal:** en el MeshPart `cristal_zafiro`, sube `Transparency` (entre 0,8 y 0,9, ajústalo a ojo) para que se vea la esfera. Metales, esmaltes, cuero y gemas no necesitan más ajustes: el aspecto lo da el `SurfaceAppearance`.
5. Comprueba la orientación (frente hacia −Z en Studio); si sale girado, usa el atributo `GiroY` (§5).

### Materiales PBR de piezas, legado y cápsulas (ART-009, DEC-018 aprobada)

`art/blender/scripts/piezas_detalladas.py` reutiliza las funciones de `relojes_detallados.py` (que ya no se ejecuta al importarlo) y exporta 14 modelos con una malla por material, con los **mismos nombres, medidas, origen y frente** que los modelos base. `generar_todo.py` ya no los sobrescribe salvo que se pidan por nombre.

Materiales nuevos (`materiales_pbr.py -- metal_laton metal_plata esmalte_cosmico` genera solo esos):

| Material | Uso | Rugosidad | Metálico |
|---|---|---|---|
| `metal_laton` | Cápsula de latón, engranaje | 0,18–0,30 | 1 |
| `metal_plata` | Cápsula de plata, rotor y marco del legado, base del cristal | 0,10–0,20 | 1 |
| `esmalte_cosmico` | Cápsula Cósmica (morado y cian) | 0,08–0,16 | 0 |

| Modelo | Triángulos | Mallas (MeshParts) |
|---|---|---|
| `mdl_pieza_engranaje` | 562 | latón, oro cepillado, acero, esmalte negro, rubí |
| `mdl_pieza_resorte` | 776 | acero |
| `mdl_pieza_tornillo` | 558 | acero, esmalte negro |
| `mdl_pieza_cristal` | 76 | cristal, plata (en Studio, `Transparency` ≈ 0,3) |
| `mdl_pieza_correa` | 188 | cuero, acero, oro pulido |
| `mdl_pieza_rubi` / `_diamante` | 70 / 66 | rubí / diamante |
| `mdl_legado_espiral` | 714 | oro pulido, plata, diamante |
| `mdl_legado_corona` | 410 | oro pulido y cepillado, zafiros |
| `mdl_legado_rotor` | 832 | plata, oro pulido, rubí, diamante, zafiro |
| `mdl_capsula_laton` / `_plata` / `_oro` | 596 c/u | metal de la cápsula, oro, esmalte blanco y negro, acero |
| `mdl_capsula_cosmica` | 668 | esmalte cósmico, plata, esmalte blanco y negro, acero, diamante |

**Windows:** Material Maker 1.8 no exporta el nodo `perlin` en esta PC (Intel UHD 630) y necesita rutas con `/`; `materiales_pbr.py` ya pasa las rutas así, reintenta y los materiales nuevos usan el ruido «nube» (`fbm2` con Perlin). Los mapas de ART-006 hechos en la Mac no se tocan.

### Importación en Studio con el MCP de Studio (ART-008)

Hecho desde la MacBook de Zadiel, con Roblox Studio y su MCP, sobre la place oficial abierta en Team Create:

1. **Subida con Open Cloud** (`open_cloud_invoke`, `POST /assets/v1/assets`) a la cuenta del colaborador que tiene abierto Studio (zadiel799):
   - 20 FBX como **Model** y 43 PNG como **Image**, todos *Approved*.
   - En Studio hace falta: *Assistant → Settings → MCP Permissions*, con `asset:read` y `asset:write` y la carpeta `art/` del repositorio aprobada para subidas.
2. **Inserción** (`insert_asset`) en `ReplicatedStorage/Assets`. Llegan como paquetes.
3. **Escala ×0,01:** el FBX llega 100 veces grande (en centímetros). Después, **anclar** las piezas y montar los `SurfaceAppearance` con el script de `art/texturas/ids_roblox.md`. Resultado: 78 montados, 0 avisos.
4. **Comprobaciones:**
   - `AssetLibrary.dress` coloca los 20 base con base y oculta la pieza provisional.
   - Los relojes miran en el sentido del plot, así que no hace falta `GiroY`.
   - `ContentProvider:PreloadAsync` en el cliente: 78 de 78 *Success*. Los assets del colaborador cargan en la experiencia del dueño.
5. **Guardado:** *Save to Roblox* (versión 9). **No** se publicó.

Lo aprendido:
- El filtro de texto puede cambiar el nombre visible de un asset (pasó con «negro»), pero el ID funciona igual.
- Los mapas metálicos de un solo color se comparten: 1 imagen blanca para todos los metales, y ninguna para los no metálicos.
- La primera `screen_capture` tras insertar sale vacía porque las mallas aún cargan; hay que repetirla.

### Arte de paleta, iconos y sonidos con el MCP (ART-013)

Mismo método que ART-008, desde la MacBook de Zadiel:

1. **Subida:** `tex_paleta` (Image), 36 FBX (Model), 8 iconos (Image) y 10 OGG (Audio), todos *Approved*. IDs en `art/texturas/ids_roblox.md`.
2. **Inserción** en `ReplicatedStorage/Assets` (llegan como paquetes), con las piezas ancladas y `TextureID` = `tex_paleta` en cada MeshPart (1 por modelo).
3. **Escala:** Studio limita un MeshPart a **2048 studs por eje**. Un FBX en centímetros de más de 20,48 studs llega reducido de forma uniforme y ×0,01 deja el modelo pequeño. El script de `ids_roblox.md` escala cada modelo hasta su medida real del FBX: 27 quedan en ×0,01 y 9 en otro factor (plot, casas, muro, cartel de salida y poste).
4. **Comprobaciones:** 47/47 pruebas, `PreloadAsync` 55/55 *Success*, `AssetLibrary.dress` viste los 27 modelos de mundo, y 30.555 triángulos y 43 *draw calls* con la cámara por defecto. La place se guardó como **versión 16**, sin publicar.
5. **Iluminación:** propuesta DEC-022, aplicada en la place (`Technology = Future` a mano).

Lo aprendido:
- Medir el FBX en Blender antes de escalar: la medida de Studio no sirve en los modelos grandes.
- Los iconos se precargan como `ImageLabel`. Pasados como texto suelto a `PreloadAsync` dan *Failure*.
- Una imagen recién aprobada puede tardar unos minutos en servirse («content representation is being generated»).
- El texto del arco provisional de la salida se mezcla con `mdl_cartel_salida` (anotado para Jhonn).

### Identidad «taller de relojería fantástico» (ART-014, propuesta DEC-025)

`art/blender/scripts/identidad_visual.py` (mismo comando que los demás; con `-- <nombres>` genera solo esos) crea modelos de paleta y los iconos de estaciones:

| Asset | Uso | Medida (ancho × alto × fondo) | Triángulos | Estado |
|---|---|---|---|---|
| `mdl_torre_reloj` | Punto focal de la plaza | 9 × 26,6 × 9 | 1.432 | Exportado, sin subir |
| `mdl_z1_tendedero` | Zona 1 | 6,3 × 4 × 1,65 | 100 | Exportado, sin subir |
| `mdl_z2_alamo`, `mdl_z2_barriles` | Zona 2 | 3 × 11,8 × 2,9 · 3,4 × 3,6 × 2,5 | 132 · 336 | Exportados, sin subir |
| `mdl_z3_arbol_redondo`, `mdl_z3_seto`, `mdl_z3_buzon` | Zona 3 (el seto también sirve en Z4 y Z5) | 5,4 × 8,2 × 5 · 8 × 2,4 × 1,6 · 1 × 4,2 × 1,6 | 168 · 24 · 64 | Exportados, sin subir |
| `mdl_z4_cipres`, `mdl_z4_fuente`, `mdl_z4_topiario` | Zona 4 | 2,6 × 10,1 × 2,6 · 7 × 4,35 × 7 · 2,1 × 5,1 × 2,1 | 48 · 284 · 182 | Exportados, sin subir |
| `mdl_z5_palmera`, `mdl_z5_estatua_reloj`, `mdl_z5_farol_dorado` | Zona 5 | 8 × 9,25 × 8,2 · 3,3 × 7,3 × 3,3 · 1,6 × 8 × 1,6 | 300 · 288 · 156 | Exportados, sin subir |
| `ico_est_taller`, `_museo`, `_tienda`, `_criadero`, `_cronometro` | Iconos de los carteles de estación | 256 × 256 | — | Exportados, sin subir |

Todos caben en 20,48 studs salvo la torre (26,6 de alto): al subirla, escálala a su medida real como en ART-013 (`ids_roblox.md`). Reparto por zona y uso en el código: [[UI-UX]] §12.

## 6. Control de recursos

Según [[Recursos-y-Referencias]] §8, todo recurso externo anota su procedencia, autor, licencia y permisos. Los assets hechos por el equipo o generados por script son propios. Las referencias externas van a `art/referencias/` con su fuente.

## 7. Lista de assets (prioridad y pieza que sustituyen)

Medidas en studs, tomadas de las piezas provisionales del código.

**Prioridad 1 — lo que más se ve**

| Asset | Sustituye a | Medida | Estado |
|---|---|---|---|
| `mdl_caminadora` | Caminadora del plot (PlotService) | 5 × 1 × 8 | ✅ En la place (ART-013): modelo 5 × 4,5 × 8 |
| `mdl_plot_suelo`, `mdl_taller`, `mdl_vitrina`, `mdl_panel_plot` | Piezas del plot | 34×40 · 14×3,5×4 · 2×2,5×2 · 4×4×2 | ✅ En la place (ART-013): 34 × 40 ✓ · taller 14 × 7 × 4 · vitrina 2,2 × 2,7 × 2,2 · panel 4 × 4,4 × 1,47 |
| `mdl_estacion_tienda`, `_robux`, `_criadero`, `_cronometro`, `_carga` | Mostradores del muro (WorldService) | 14 × 5 × 8, más techo | ✅ En la place (ART-013): 18 × 11,5 × 12,4 (cronómetro 18 × 20,3 × 13,05), más grandes que la tabla |
| `mdl_muro_frontal`, `mdl_cartel_salida` | Muro frontal | segmentos de 116 × 18 × 2 | ✅ En la place (ART-013): muro 116 × 19,2 × 2,8 · cartel 31 × 17,6 × 1,7 |
| `mdl_casa_z1` … `mdl_casa_z5`, `mdl_pedestal` | Casas por zona (HouseService) | 26 × 12 × 24 (puerta 8 × 9) | ✅ En la place (ART-013): 28 × 14–18 × 26–28, más grandes que la tabla; pedestal 2,6 × 2,15 × 2,6 |
| `mdl_pieza_engranaje`, `_resorte`, `_tornillo`, `_cristal`, `_correa`, `_rubi`, `_diamante` | Esferas robables | ≈ 1,4 | ✅ PBR (ART-009, 66–776) |
| `mdl_puerta_velocidad_poste` | Extremos de la barrera de zona (la barrera sigue siendo la pieza del código) | 2 × 2 × 40 | ✅ En la place (ART-013): 2,4 × 42,2 × 2,4 |

**Prioridad 2 — progresión y recompensas**

| Asset | Sustituye a | Estado |
|---|---|---|
| `mdl_capsula_laton` | Cápsula (Criadero, Premios) | ✅ PBR (ART-009, 596 triángulos) |
| `mdl_capsula_plata`, `_oro`, `_cosmica` | Cápsulas | ✅ PBR (ART-009: 596 / 596 / 668) |
| `mdl_reloj_bolsillo`, `_pulsera`, `_cronografo`, `_legado`, `_real`, `_millonario` | Marcadores de las vitrinas | ✅ Detallados con materiales PBR (ART-006): Model con una malla por material, 960–2.090 triángulos |
| `mdl_legado_espiral`, `_corona`, `_rotor` | Pieza luminosa de la introducción | ✅ PBR (ART-009: 714 / 410 / 832) |
| `mdl_mascota_raton`, `_gato`, `_zorro`, `_halcon`, `_dragon`, `_fenix`, `_titan`, `_senor_tiempo`, `_suprema` | Esferas de mascota (PetService) | ✅ En la place (ART-013), 0,6–2,6 studs |
| Dueños de las casas | NPC de bloques (OwnerNpc) | Pendiente: personaje R15 con skins originales «al estilo» de Roblox, sin copiar personajes reales |

**Prioridad 3 — ambiente, interfaz y sonido** (ART-004)

| Asset | Uso | Estado |
|---|---|---|
| `mdl_arbol`, `mdl_arbusto`, `mdl_farola`, `mdl_banca`, `mdl_valla`, `mdl_roca`, `mdl_cartel_zona`, `mdl_caja_madera` | Ambiente de la base y de las zonas | ✅ En la place (ART-013) |
| `ico_monedas`, `ico_velocidad`, `ico_mochila`, `ico_premios`, `ico_ruleta`, `ico_robux`, `ico_ajustes`, `ico_carga` | Iconos del HUD (PNG 256×256 con transparencia, en `art/texturas/export/`) | ✅ Retocados en ART-010 (propuesta): contorno oscuro de 7 px, sombra suave, transformación «Standard» y formas nuevas en monedas, mochila, carga (cajas apiladas) y robux (gema verde original, sin parecido con el logotipo oficial). Retoque opcional en Krita (`.kra` en `art/texturas/fuentes/`) |
| `sfx_robar`, `sfx_alarma_dueno`, `sfx_atrapado`, `sfx_guardar_botin`, `sfx_comprar`, `sfx_abrir_capsula`, `sfx_ruleta`, `sfx_subir_nivel`, `sfx_entrenar` (bucle de 1 s), `sfx_boton` | Efectos (OGG en `art/audio/export/`) | ✅ Base sintetizada (`art/audio/sonidos.py` → `convertir_ogg.py`). ART-010: `sonidos.py` pule cada efecto al guardarlo (recorta el silencio final dejando 20 ms, fundidos de 3 ms al entrar y 10 ms al salir, pico a −1 dBFS y RMS máximo de −10 dB; `sfx_entrenar` queda intacto para el bucle de 1 s). Todos duran menos de 2 s (`sfx_ruleta`, 1,50 s). Audacity queda para retoques opcionales |
| `mus_base`, `mus_persecucion` | Música | Pendiente: hacerla a mano o con licencia; no se sintetiza |

**Regenerar sonido e iconos**
```
# Windows
python art/audio/sonidos.py
"C:\Program Files\Blender Foundation\Blender 5.3\blender.exe" --background --factory-startup --python art/audio/convertir_ogg.py
"C:\Program Files\Blender Foundation\Blender 5.3\blender.exe" --background --factory-startup --python art/blender/scripts/iconos.py
# macOS
python3 art/audio/sonidos.py
/Applications/Blender.app/Contents/MacOS/Blender --background --factory-startup --python art/audio/convertir_ogg.py
/Applications/Blender.app/Contents/MacOS/Blender --background --factory-startup --python art/blender/scripts/iconos.py
```

---

## 10. ForgeGUI y estado de ART-018 (DOC-006)

- **ForgeGUI (INFRA-009):** antes de generar modelos, iconos, VFX o audio nuevos, consultar [[ForgeGUI]] y `.claude/forgegui-setup.md`. Buscar y reutilizar primero de forma gratuita; validar el lote con `python game/tools/forgegui.py <manifiesto.json>` (usa `game/tools/forgegui_manifest.example.json` de plantilla); comprobar importación, escala, orientación y permisos `Use` de audio en Studio. **No** guardar `FORGEGUI_API_KEY` en el repo ni generar de pago o publicar sin OK de Zadiel y Jhonn.
- **ART-018:** los 18 relojes y las 72 piezas ya están subidos y montados en la place; siguen pendientes la revisión de los bocetos del Lunamaster y del reloj de bolsillo por Jhonn, el contrato §7.3 (rotor/engranajes separados), los iconos `ico_pz_*`/`ico_calibre_*`, láminas `vfx_*`, 14 sonidos nuevos y su integración. Su reserva fue liberada en **DOC-006** («Cancelada» en [[ACTIVE_TASKS]]): el trabajo **no** se da por terminado y requiere nueva reserva para continuar.

---

**Estado:** Propuesta (ART-001), alineada con INFRA-009 y DOC-006 · **Documentos relacionados:** [[ForgeGUI]], [[Recursos-y-Referencias]], [[Diseño-del-Mundo]], [[GDD]], [[Changelog]], [[ACTIVE_TASKS]]
