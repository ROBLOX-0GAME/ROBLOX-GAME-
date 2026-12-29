

## ART-014 (2026-11-20, Zadiel; revisor Jhonn)

- **Auditoría visual:**
  - En la salida se superponen 3 rótulos con el modelo del cartel.
  - Hay demasiados `BillboardGui` visibles a la vez (vitrinas, casas, estaciones y puertas).
  - Las rarezas casi no se distinguen al estar puesto el modelo: solo queda la `PointLight`.
  - No hay efectos en fabricar, vender, subir de nivel ni abrir cápsulas.
  - El HUD tiene paneles grandes y 5 botones azules sin icono.
  - Ya están: `UIScale`, mando y táctil, iconos y sonidos con ID (DEV-018) y DEC-022.
- **Propuesta DEC-025 (pendiente de pasar al Registro; DEV-019 lo tenía reservado):** dirección visual «taller de relojería fantástico».
  - Paleta de acentos: madera cálida, carbón `#1E1F26`, marfil `#F2F0EA`, latón `#C27B3A`, oro `#F2C14E` y cian `#5BD5E0`. Son colores de la paleta actual, no hay ninguno nuevo.
  - Carteles por contexto, efectos breves solo en el cliente, brillo por rareza a partir de Raro, HUD compacto con iconos e identidad propia por zona.
  - Se conservan DEC-016, DEC-018 y DEC-022.
  - Detalle en [[UI-UX]] §12.
- **Pendiente:** ART-015 (aplicar [[UI-UX]] §12 en `game/src` y subir a Studio los modelos e iconos de ART-014).

- 2026-11-20 · ART-015 (Zadiel): [[UI-UX]] §12 aplicado en `game/src` (`0b92ac5`) como propuesta DEC-025, con `Client/Vfx.luau` nuevo. Pasa `build.py` y `rojo build`. Falta cargarlo completo en la place, probarlo en Play y guardar.
- 2026-11-20 · ART-015 cerrada: cargado en la place y probado en Play (Plan de Pruebas §26). Place guardada en la versión 21, sin publicar. DEC-025 pendiente de aprobación.
- 2026-11-21 · ART-016 (Zadiel): [[UI-UX]] §12 terminado en `game/src` y probado en Play (53/53, Plan de Pruebas §34). Nuevo ajuste «Efectos visuales» (`effects`).
- 2026-12-12 · ART-019 (Jhonn y Zadiel): renovación visual de la lobby y feedback en cliente (autorizada `DEC-032`, [[UI-UX]] §12.7). Carteles en tarjeta, tarima/pasarela/portal/pads/emblemas en `WorldService` y `PlotService`, popups de monedas/velocidad/nivel y animaciones de lobby en `Vfx.luau`, y gradientes + rebote elástico + pulso en contadores en `Ui.luau`. Pasa `build.py` (27 scripts, 113 `require`, 0 errores); pendiente de prueba en Play en Studio.
- 2026-12-23 · DOC-006 (Jhonn y Zadiel; Claude Cuenta A): reserva de **ART-019** liberada («Cancelada» en [[ACTIVE_TASKS]]) por decisión de Jhonn. Los 6 scripts siguen en `main` **sin cargar en la place**; `DEC-032` **sí está autorizada** y sus 6 scripts se integraron en [[ART-030]]; [[Plan-de-Pruebas]] §35 sigue pendiente de ejecutar en Play. Fuente: [[Backlog]] DOC-006, [[Estado-del-Proyecto]].
- 2026-12-23 · DOC-004 (Jhonn y Zadiel; Claude Cuenta A): propuesta abierta [[Propuesta-Arranque-y-Casas]]: aviso global **Mítico+ compacto y agrupado de 3 s** (hoy 6 s y se sobrescriben), cuenta atrás de **30 s** en casas y cinemática con caja/NPC. Modifica DEC-029 y DEC-027; **no aprobada ni implementada**.

- 2026-12-25 · ART-022 · Zadiel / revisión Jhonn. Por solicitud de Zadiel, retirada la reproducción de Corte Lunar y adaptada ART-021 a Studio en la place oficial (guardado v65, sin publicar). Para regenerar LegacyGeometry desde la raíz usar Blender en segundo plano con -b -P art/blender/scripts/export_legacy.py. Vista previa local de 944 primitivas y 13 pistas, con salida anticipada y repetición desde Ajustes. Los perfiles con introducción terminada ven el avance una vez por sesión de Studio. La plaza de Blender se muestra en un ViewportFrame temporal. Mantener DOC-004 como propuesta. Ver [[Backlog]] y [[Plan-de-Pruebas]] §37.

- ART-022 · v65 · En teclado, mantener F para recoger el legado evita compartir E con la caminadora. El aviso nativo sigue disponible para el resto de entradas.

- 2026-12-25 · ART-023 · Propuesta para revisión de Zadiel y Jhonn. Atelier.client.luau ajusta controles existentes, con atajos en escritorio y dos columnas en táctil. Objetivo bajo el estado en móvil para despejar el centro. Solo en Studio v68. Ver [[Plan-de-Pruebas]] §38.
- 2026-12-26 · [[Backlog]] ART-029 · Zadiel / revisión Jhonn · Cuenta A. Showcase presenta cápsulas y relojes en 3D durante un máximo de 2,85 segundos con opción de omitir. Usa la respuesta del servidor y permite que la siguiente presentación reemplace la anterior. En el iPhone simulado se revisaron Dragón del Tiempo y Omigo Lunamaster. Solo Studio. Queda probar el toque en móvil físico.

- 2026-12-26 · [[Backlog]] ART-030 · Zadiel y revisión de Jhonn · Cuenta A. Integración de la interfaz de DEC-032. Temporizador sincronizado con el servidor, aviso de diez segundos restantes y banner agrupado de tres segundos. Rótulos compactos y sin duplicar nombres de mascotas. La escena del legado se muestra en el primer inicio o al repetir la historia. En Studio se puede solicitar la previsualización mediante el atributo PrevisualizarIntro de Workspace. Revisión artística pendiente.

- 2026-12-26 · [[Backlog]] DEV-028 · Cuenta A · Zadiel y revisión de Jhonn. La mesa sugiere el modelo con más clases distintas y ofrece completar marcos respetando los elegidos. Prioriza el mismo modelo y, entre equivalentes, usa la menor rareza. El jugador revisa y confirma. Los precios de venta y las rentas de vitrina reflejan los bonos actuales.

- 2026-12-26 · [[Backlog]] DEV-029 · Cuenta A · Zadiel y revisión de Jhonn. TiempoDeBusqueda muestra alerta de despertar y proximidad del dueño que persigue al jugador. Una segunda casa conserva su cuenta atrás. Los mensajes distinguen captura en la calle, expulsión y botín en riesgo perdido.

### UI-010 · 2026-12-26
Dock de iconos y ventanas separadas. En táctil de poca altura el dock usa dos columnas para liberar el salto. UIAssets conserva el respaldo de Config. Contratos y regeneración en [[UI-UX]]. Fuente [[Registro-de-Decisiones#DEC-034 — Interfaz y recuperación de piezas|DEC-034]], Zadiel, Cuenta A. Revisa Jhonn. Guardado en Studio sin publicación.

### DEV-030 · 26 de diciembre de 2026
Cotizaciones por jugador en tienda y ruleta. El criadero deriva las compras de Robux a la ficha con probabilidades. Fuente DEV-030, seguimiento de UI-010. Zadiel, Cuenta A. Revisa Jhonn. Ver [[UI-UX]] y [[Plan-de-Pruebas]].

### DEV-031 · Primera partida · 2026-12-26
Intro conserva la narración y la escena de Blender. Continuar, Saltar y recogida con F, RB o botón táctil. La pieza se ancla a Aparicion. El HUD suspende la apertura de menús durante la historia. Fuente [[Backlog]], [[Registro-de-Decisiones]] y comprobaciones de Studio. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-032 · Caminadora · 2026-12-26
El HUD indica zona, requisito, progreso desde el umbral anterior y tiempo a la tasa actual. Parar usa Action con stopTraining e id vacío. El plot permite comparar tiempos antes de mejorar. Fuente [[Backlog]] y [[Plan-de-Pruebas]]. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-033 · Vitrinas y progresión · 2026-12-26
Pestañas Vitrinas y Mejoras. Con todas las vitrinas ocupadas se compara primero con el reloj de menor ingreso. Anterior y Siguiente cambian el candidato. Se muestran ingreso por minuto y suerte proyectada. La tienda también indica la tasa de vitrina. Fuente [[Backlog]] y [[Plan-de-Pruebas]]. Zadiel, Cuenta A. Revisa Jhonn.

### DEV-034 · Rutas de botín · 2026-12-26

RoutesModal y WatchHud usan el arte de UI-010. Carga abre las doce rutas con toque, G o L3. Cada tarjeta muestra monedas estimadas por pieza y tiempo desde la base hasta la primera fila y vuelta, o la velocidad mínima para acceder. El oro avisa si el cierre podría alcanzarte. Con la mochila o carga llena la guía indica la salida y el regreso. Quitar ruta restaura el objetivo habitual. La preferencia de guía y el legado tienen prioridad. Fuente [[UI-UX]]. Pendiente revisión de Jhonn y validación de mando físico.

### DEV-035 · Brújula y resumen de viajes · 2026-12-26

Arte de Blender en BrujulaRuta.blend, route_compass.py y UICompassArt. Referencia ui6.jpeg. La búsqueda gratuita en ForgeGUI no devolvió una brújula. Flecha alternativa si falla EditableImage. Ver [[UI-UX]].

### DEV-036 · Taller visual · 2026-12-26

UIAssets y UICaliberArt incluyen los calibres mecánico, automático y de cuarzo empaquetados en Blender por caliber_icons.py. La búsqueda gratuita de ForgeGUI no aportó un recurso adicional. Se usaron las tres imágenes del repositorio sin subirlas. Ver [[UI-UX]].

- 2026-12-27 · DEC-032 aprobada (Jhonn y Zadiel; DEC-020); [[Registro-de-Decisiones]] DEC-032 pasa a **Aprobada**. Los 6 scripts de [[Backlog]] ART-019 se integraron en [[ART-030]]; [[Plan-de-Pruebas]] §35 sigue pendiente de ejecutar en Play.

### ART-019 · Cierre técnico del 28 de diciembre de 2026
Zadiel y Jhonn, Cuenta A. Se verificaron las seis fuentes de DEC-032 en Studio y se ejecutó [[Plan-de-Pruebas]] §35 en PC, móvil simulado y dos clientes. En Vfx se corrige la actualización del aro y sus partículas al cambiar las preferencias. Studio versión 118, sin publicar. La valoración artística final corresponde a Zadiel y Jhonn.

### ART-036 · Remodelación de Build a Watch! · 2026-12-29

La mochila prioriza Relojes, separa las cantidades de piezas y carga, busca por nombre y ordena por nombre o valor. Mantiene selección por clave. El vendedor exige proximidad y el desmontaje exige receta y confirmación. El cliente integra 24 iconos locales. El objetivo muestra el cierre con prioridad. Se ocultan los nombres de compañeros salvo el seleccionado a corta distancia. Las capturas e informe se conservan solo en el kit de Zadiel. Ver [[UI-UX]] y [[Plan-de-Pruebas]]. Revisión visual de Jhonn pendiente.

### ART-037 · Relojería y Criadero · 2026-12-29

Cinco PNG de ForgeGUI en art/ART-037 y el pase del kit se empaquetan en RGBA4444 a 128 px. El archivo Wheel.png contiene el reloj usado para Clock. PrizeDial dibuja la ruleta de 384 px según SpinPrizes. El saldo de ForgeGUI terminó antes de generar el sexto recurso. Las consultas de catálogo no dieron coincidencias. Ver [[UI-UX]] y [[Plan-de-Pruebas]].


### ART-040 · Criadero v2 · 2026-12-29

Desde el criadero de Studio, F abre el expositor más próximo y Galería v2 permite inspeccionar 8 × 6 fichas, rotación, cuatro estados y lotes de tres sin premios. En juego se usan exclusivamente los resultados de ActionService y los datos de GameData. La mochila admite búsqueda, filtro de equipadas y retratos 3D. Aperturas de 0,75 y 0,35 s con salto y modo reducido de 120 ms. Se reutilizaron Clock y Gift de ForgeGUI mediante Kit. Fuente PROMPT_PETS_CODEX.txt y Coleccion.json v2. Zadiel y Jhonn revisan escala y acabado en [la comparativa](../art/pets-v2/Informe.html). Ver [[Plan-de-Pruebas]].
