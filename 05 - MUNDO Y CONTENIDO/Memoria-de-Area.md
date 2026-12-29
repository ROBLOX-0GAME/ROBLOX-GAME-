# Memoria de área — Narrativa y arte

> Memoria inicial basada en el formulario y la idea organizada. Las propuestas no son decisiones aprobadas. Mantén esta nota compacta, con enlaces.

## Notas canónicas

[[05 - MUNDO Y CONTENIDO/Diseño-del-Mundo]]; [[12 - RECURSOS Y REFERENCIAS/Recursos-y-Referencias]]
- Registro: [[10 - DECISIONES DEL EQUIPO/Registro-de-Decisiones]]

## Respuestas directas y datos base

- Propuesta de historia: abandono familiar, superación, éxito con humildad y ayuda a la familia.
- Estilo propuesto de simulator Roblox clásico con modelos/animaciones detallados.

## Pendientes concretos

- Personajes, lugares, tono final y derechos de assets.

## Decisiones aprobadas del área

- Añade una decisión solo tras aprobación humana y registro canónico.

## Memoria reciente

- 2026-12-27 · DEC-032 aprobada (Jhonn y Zadiel; DEC-020); [[Registro-de-Decisiones]] DEC-032 pasa a **Aprobada**. Los 6 scripts de [[Backlog]] ART-019 se integraron en [[ART-030]]; la carga en la place y la prueba §35 en Play siguen pendientes. ART-019 reabierto («En desarrollo» en [[ACTIVE_TASKS]]).
- 2026-12-23 · DOC-006 (Jhonn y Zadiel; Claude Cuenta A): reserva de **ART-018** liberada («Cancelada» en [[ACTIVE_TASKS]]) por decisión de Jhonn, **sin dar el trabajo por terminado**. Quedan pendientes la revisión de los bocetos del Lunamaster y del reloj de bolsillo por Jhonn, el contrato §7.3, los iconos `ico_pz_*`/`ico_calibre_*`, láminas `vfx_*`, 14 sonidos nuevos y su integración con [[ForgeGUI]] tras autorizar coste/permisos; requiere nueva reserva. Fuente: [[Backlog]] DOC-006 y [[Pipeline-de-Arte]] §10.
- 2026-12-23 · DOC-004 (Jhonn y Zadiel; Claude Cuenta A): propuesta abierta [[Propuesta-Arranque-y-Casas]] para cambiar la cinemática de entrada (abandono en el pueblo, caja y NPC) y las casas (**5 piezas** en muebles variables y **30 s**); **no aprobada ni implementada**. Enlaces: [[Resumen-de-Diseno-y-Jugabilidad]] §5, [[Backlog]] DOC-004.
- 2026-11-20 · ART-015 (Zadiel): los 13 modelos de ART-014 están en `ReplicatedStorage/Assets` (18/18 *Approved*, IDs en `ids_roblox.md`). `WorldService` coloca la torre en la plaza y la decoración propia de cada zona, con respaldo al genérico. Sin probar en Play ni guardar.
- 2026-12-12 · ART-019 (Jhonn y Zadiel): renovación visual dopamínica de la lobby (autorizada `DEC-032`). Base en tono pizarra con tarima central, radios luminosos hacia los 6 plots, halo de aparición, pasarela con chevrones animados hacia el portal de salida, pads y emblemas 3D sobre estaciones y marcos/pads en cada plot (fuera de `AssetLibrary.dress` para mantenerse visibles). Pasa `build.py`; pendiente de probar en Studio.
- 2026-11-20 · ART-014 (Zadiel): propuesta de identidad por zona (DEC-025, propuesta). Nombres, puertas, límites y requisitos no cambian.
  - Z1: tendedero.
  - Z2: álamo y barriles.
  - Z3: árbol redondo, seto y buzón.
  - Z4: ciprés, fuente y topiario.
  - Z5: palmera, estatua de reloj y farol dorado.
  - Torre de reloj como punto focal de la plaza.
  - Modelos en `art/export/modelos/`, sin subir aún. Reparto por zona en [[UI-UX]] §12.5.
- 2026-11-20 · ART-001: estilo visual propuesto: low-poly colorido tipo simulador de Roblox, que se detallará a mano. [[Pipeline-de-Arte]].
- Al cerrar tareas, anota decisión/estado, fecha, responsable, fuente y enlaces. Resume; no copies conversaciones.

**Inicio:** 2026-11-19. **Actualización:** al cerrar una tarea del área.

- 2026-12-25 · ART-020 · Zadiel / revisión de Jhonn · Cuenta A. Propuesta para [[Propuesta-Arranque-y-Casas]] §1.3, por solicitud de Zadiel de usar Blender y ForgeGUI. Modelado original en [Blender](../art/blender/fuentes/CajaLegado.blend) con [vista previa](../art/referencias/CajaLegado.png). Referencia de color y herrajes en el catálogo ForgeGUI, Chest (515f250f). Apertura de 72 cuadros a 24 fps con Corona de Zafiro Real como ejemplo. DOC-004 sigue abierta. Sin importación a Studio. Ver [[Backlog]] ART-020.

- 2026-12-25 · ART-021 · Zadiel / revisión de Jhonn · Cuenta A. Por solicitud de Zadiel, [escena editable](../art/blender/fuentes/PlazaLegado.blend), [vídeo](../art/referencias/PlazaLegado.mp4) y [render](../art/referencias/PlazaLegado.png). Para [[Propuesta-Arranque-y-Casas]] §1.3 se propone una relojera con gafas y bufanda que señala la salida tras abrirse la caja de ART-020. Se reutilizó el estuche y se modelaron en Blender la guía y la plaza. Las búsquedas gratuitas de ForgeGUI no dieron coincidencias para los elementos nuevos. DOC-004 sigue abierta, sin cambios de juego. Ver [[Backlog]].

- 2026-12-25 · ART-023 · Zadiel, Cuenta A / revisión de Jhonn. Por encargo visual de Zadiel se propuso un barrio de relojerías con fachadas de color, faroles, toldos y esfera de suelo alrededor de la torre. [Taller editable](../art/blender/fuentes/TallerPlaza.blend) y generador art/blender/scripts/atelier.py. Consulta gratuita a ForgeGUI, sin importar modelos externos. Guardado v68 en Studio sin publicar. El diseño se muestra localmente en Play. Pendiente revisión humana; DEC-032 ya autorizada. Ver [[Backlog]] y [[Plan-de-Pruebas]] §38.

- 2026-12-25 · ART-024 · Zadiel / revisión Jhonn · Cuenta A. Por solicitud de Zadiel de continuar la mejora visual, [catálogo de casas](../art/blender/fuentes/CasasZonas.blend) modelado en Blender, sin modelos externos tras consulta gratuita de ForgeGUI. Ejecutar blender -b -P art/blender/scripts/districts.py desde la raíz para regenerar el catálogo y DistrictsGeometry. Districts.client.luau muestra fachadas, interiores y entorno por proximidad solo en Studio. Mantiene los modelos originales a distancia y retira detalles lejanos. Propuesta en v70, sin publicar ni cambiar reglas de casas. Ver [[Backlog]] y [[Plan-de-Pruebas]] §39.
- 2026-12-26 · ART-025 · Zadiel / revisión Jhonn · Cuenta A. Las cinco referencias de c458abc inspiran el paso de juguetes de cuerda a guardianes de cristal. [Render](../art/referencias/MascotasRelojeras.png) y [fuente](../art/blender/fuentes/MascotasRelojeras.blend). Regenerar con blender -b -P art/blender/scripts/companions.py desde la raíz. ForgeGUI no encontró componentes compatibles. Companions.client.luau usa primitivas sin biseles en Studio para las mascotas del jugador local y tres muestras del Criadero. En simulación, las nueve siguieron anclas móviles, ocultaron la malla de prueba y se retiraron al quitar el ancla. El mostrador pasó de tres modelos a cero a distancia. Sin cambios en GameData ni PetService. Propuesta sin publicar, pendiente revisión visual y prueba con inventario real y móvil. Ver [[Backlog]] ART-025.
- 2026-12-26 · ART-026 · Zadiel / revisión Jhonn · Cuenta A. Por petición de Zadiel y referencias de c458abc, [catálogo Blender](../art/referencias/MascotasRelojeras.png) actualizado con mecanismos dorsales y detalles por especie. Companions.client.luau aumenta la escala local de 0,76 a 0,95 y conserva 0,88 en el mostrador. Usa piezas curvas porque EditableMesh está deshabilitado. ForgeGUI no encontró partículas compatibles y se usaron destellos de Roblox. Pruebas con anclas locales en Studio para [[Backlog]] ART-026. Las nueve pasaron de cero a una o dos estelas al moverse y volvieron a cero en reposo. Verificados el Criadero y las vistas frontal y dorsal en PC. Propuesta sin publicar. Pendiente medir en móvil con tres mascotas y validar con inventario real.
- 2026-12-26 · ART-027 · Zadiel / revisión Jhonn · Cuenta A. Tras activar Zadiel EditableMesh, se verificó CreateMeshPartAsync en cliente. [Blender](../art/blender/fuentes/MascotasRelojeras.blend) y [render](../art/referencias/MascotasRelojeras.png) regenerados con companions.py. ForgeGUI sin resultados para steampunk. Companions.client.luau comparte siete geometrías exportadas y conserva el respaldo de piezas. El Criadero tiene medallones y reloj decorativo. Pruebas en Studio con anclas simuladas para las nueve variantes, respaldo sin memoria simulado 9/9, 53 pruebas automáticas sin fallos en PC y simulador iPhone 17 Pro. Tres anclas a la vez activaron seis estelas y se retiraron limpiamente. Se restauró el dispositivo predeterminado. Propuesta local de Studio, sin publicar. Ver [[Backlog]] ART-027. Falta probar en dispositivo físico y con inventario real.
- 2026-12-26 · ART-028 · Zadiel / revisión Jhonn · Cuenta A. Por petición de extender el estilo de las referencias de c458abc a todo el mapa, [fuente Blender](../art/blender/fuentes/CiudadRelojera.blend) y [lámina](../art/referencias/CiudadRelojera.png) generadas con blender -b -P art/blender/scripts/world_finish.py. Requiere MascotasRelojeras.blend de ART-027. Consulta de ForgeGUI sin resultados para clock tower. City.client.luau comparte las siete mallas de Companions para evitar agotar la memoria de EditableMesh. Carga por distancia y presentación de las cuatro cápsulas en el menú. En PC el recorrido de cámara registró 5 puestos, 6 talleres, 12 accesos, 48 casas, plaza, 21 hitos observados y final. 53 pruebas correctas en cada sesión de PC y de iPhone 17 Pro simulado. Se comprobaron las cuatro cápsulas y el ajuste de rótulos, y en simulación tres mascotas activaron seis estelas. Restaurado el dispositivo predeterminado. Solo Studio, sin publicar. Faltan revisión artística y rendimiento en móvil físico con varios jugadores. Ver [[Backlog]] ART-028.
- 2026-12-26 · [[Backlog]] ART-029 · Zadiel / revisión Jhonn · Cuenta A. La escena local Scenery reutiliza las siete mallas de Companions. Las 48 casas ganan vitrinas, iluminación y jardineras de engranajes. El dueño de respaldo lleva gafas y delantal y mueve las extremidades según su desplazamiento. Los modelos personalizados conservan su aspecto. [Render](../art/referencias/RelojeriaEnMovimiento.png) y [archivo Blender](../art/blender/fuentes/RelojeriaEnMovimiento.blend), generados con art/blender/scripts/rewards.py. ForgeGUI se consultó sin importar assets. Música de plaza y persecución propuesta en art/audio/export. Los [30 recursos](../art/referencias/RecursosPendientes.json) siguen sin ID directo en Config. Sin publicación ni aprobación artística.

- 2026-12-26 · [[Backlog]] ART-030 · Zadiel y revisión de Jhonn · Cuenta A. [Cuatro muebles](../art/referencias/Mobiliario.png) y [fuente Blender](../art/blender/fuentes/Mobiliario.blend) con perfiles de MascotasRelojeras. Regenerar desde la raíz con blender -b -P art/blender/scripts/interiors.py. Ocho ubicaciones por casa y cinco piezas. La torre tiene cuatro pares de agujas. Ciudad, escenarios y acompañantes preparados para ejecución fuera de Studio. El cliente limita la decoración por distancia y reduce los efectos según rendimiento. ForgeGUI no devolvió resultados para steampunk ni panel. Roblox no autorizó directorios de subida. Sin importar recursos externos.

- 2026-12-26 · [[Backlog]] DEV-028 · Cuenta A · Zadiel y revisión de Jhonn. HouseService identifica la clase y zona de las piezas normales. La guía prioriza las clases pendientes en casas accesibles con existencias. Las piezas antiguas se excluyen de la búsqueda de marcos. Sin cambios de probabilidades ni distribución.

- 2026-12-26 · [[Backlog]] DEV-029 · Cuenta A · Zadiel y revisión de Jhonn. Los dueños navegan con MoveTo y solicitan una ruta si encuentran una barrera. Verificado el paso por puertas para perseguir hasta otra casa. Sin cambios de distribución ni de velocidad.

### UI-010 · 2026-12-26
Atelier conserva el mundo y deja el HUD a WatchHud. Interiors desplaza el temporizador. Blender incorpora referencias, retratos de MascotasRelojeras e iconos de piezas existentes al atlas de UIAssets. Fuente [[Registro-de-Decisiones#DEC-034 — Interfaz y recuperación de piezas|DEC-034]], Zadiel, Cuenta A. Revisa Jhonn. Guardado en Studio sin publicación.

### DEV-034 · Rutas de botín · 2026-12-26

WorldService y HouseService consultan RoutePlan para el trazado existente. Las 48 puertas coinciden con las dos filas por zona. Ver [[Plan-de-Pruebas]].

### ART-019 · Cierre técnico del 28 de diciembre de 2026
Zadiel y Jhonn, Cuenta A. Se verificaron las seis fuentes de DEC-032 en Studio y se ejecutó [[Plan-de-Pruebas]] §35 en PC, móvil simulado y dos clientes. En Vfx se corrige la actualización del aro y sus partículas al cambiar las preferencias. Studio versión 118, sin publicar. La valoración artística final corresponde a Zadiel y Jhonn.

### ART-036 · Remodelación de Build a Watch! · 2026-12-29

El cliente genera PlazaViva a partir de las medidas y colores de Plaza.blend. La moneda se centra en Z −70, con seis rutas de color, talleres numerados, toldos de cinco puestos, pista de salida y meta. Districts aplica acentos y jardineras a las doce zonas, con remates en Mansiones. Se conservan las colisiones y pivotes del servidor. El despertador es decoración, sin entrada en GameData.

El modelo editable competía por memoria con las mascotas y los iconos. Se usa la versión en piezas nativas por defecto. La alternativa reducida de Blender queda desactivada. En art/remodelacion, el CSV mide las 24 mallas de referencia y el GLB contiene solo el reloj. El máximo de la escena de autor es 4.316 triángulos por objeto. Fuente local de diseño en el kit del equipo. Revisión artística de Zadiel y Jhonn abierta.

### ART-037 · Relojería y Criadero · 2026-12-29

Atelier añade campanario, torres con tres alturas, toldos coordinados y número a los seis talleres. EggDisplay instala cuatro modelos tridimensionales en el mostrador del Criadero. No intervienen en la física. F, el control táctil o ButtonX abren la ficha correspondiente. Los controles del servidor y la tienda original conservan la decisión de compra. Fuente en GameData.Eggs y WorldService. Revisión visual de Jhonn abierta.
- 2026-12-29 · ART-038 · Zadiel / revisión Jhonn · Cuenta A. A petición de Zadiel, se generaron dos referencias conceptuales coherentes con `MascotasRelojeras.png`: [Pets_Todas_Rarezas.png](../art/referencias/Pets_Todas_Rarezas.png), catálogo de 12 mascotas correspondientes a `GameData.Rarities`, y [Huevos_Mascotas.png](../art/referencias/Huevos_Mascotas.png), cuatro cápsulas inspiradas en `GameData.Eggs`. Propuestas visuales, no aprobadas como canon. Se entregó prompt de efectos y partículas por chat. Sin cambios en game/src ni en Studio. Fuente: solicitud de Zadiel y GameData.luau.

### ART-039 · Plaza marfil · 2026-12-29

Zadiel eligió la opción B de la comparativa. Plaza.client aplica mármol marfil a la base con juntas, aros dorados y caminos turquesa a los seis talleres y cinco puestos. Se mantienen pista roja y señalización de servicios. Revisión de Jhonn abierta. Ver [[Plan-de-Pruebas]].


### ART-040 · Criadero v2 · 2026-12-29

Zadiel · Cuenta A · revisión de Jhonn. Según PROMPT_PETS_CODEX.txt, Catalogo_Pets.pdf y Coleccion.json v2, se prepararon 48 mascotas y ocho huevos con dos niveles de detalle en [art/pets-v2](../art/pets-v2/Informe.html). El juego conserva los nueve ID y sus bonos. Solo cat, phoenix y titan coinciden con P01, P11 y P13. La rareza vigente del gato es Poco común y la del titán es Mítico. Las demás 45 propuestas se prueban en la galería de Studio. Las apariencias H01, H07, H05 y H08 sobre Latón, Plata, Oro y Cósmica son una propuesta visual para revisión, sin cambios de probabilidades. Ver [vínculos](../art/pets-v2/Vinculos.csv) y [[Plan-de-Pruebas]].
