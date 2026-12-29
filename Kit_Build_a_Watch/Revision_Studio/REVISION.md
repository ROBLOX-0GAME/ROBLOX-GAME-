# Build a Watch! · Inspección previa a ART-036

**28 de diciembre · place 84500108687089 · universo 10778093657 · versión 118 · main 21f0a2e.** Una instancia MCP, «Creación oficial del reloj 1», abierta en Play. Comparación de las 85 fuentes de game/src frente a Edit, sin diferencias al normalizar finales de línea. No se detuvo Play ni se movió la cámara durante el diagnóstico. El kit se trató como referencia.

![Taller visto desde la caminadora](Studio_118.jpg)

## Evidencia y alcance

- [Inventario](Inventario.json) contiene los árboles resumidos por servicio, clases, atributos sin valores personales, etiquetas funcionales, remotos y anclajes. En cada anclaje se indican ruta, función, X, Y, Z y componentes X/Z de la mirada. [Mapa](Mapa.json) contiene pivotes completos de modelos, activadores y recursos de reloj. Son instantáneas y el botín puede variar durante Play.
- Workspace de Edit tenía 9 descendientes. Server generó 9.573 y Client mostró 13.476. En el cliente había 2.899 MeshPart, 4.513 Part y 311 ProximityPrompt. Hay seis parcelas, cinco mostradores públicos, seis mesas y seis paneles, 12 barreras SpeedGate y cuatro casas por zona. Los 24 objetos de Plaza.blend pertenecen a la maqueta. No se midieron triángulos del juego en esta fase.
- Vista disponible del taller y HUD de entrenamiento a 1452 × 810. Performance.client informó 60 FPS, p95 de 18,3 ms y 1.917 MB en una ventana. Streaming desactivado. No extrapolar a teléfonos.
- Quedan para pruebas controladas la caminata, el reverso, laterales, tomas altas, intersecciones de postes, control físico, móviles, confirmaciones y recortes del nombre más largo. Se identificaron las ventanas por jerarquía y fuentes sin activarlas en la partida del usuario.

## Equivalencias y controladores

Rutas relativas a game/src. Cliente en StarterPlayer/StarterPlayerScripts/Client, servidor en ServerScriptService/Server/Services y compartidos en ReplicatedStorage/Shared.

| Control anterior | Destino que debe conservar | Ruta y condición |
|---|---|---|
| B o Y | Mochila | Ui.toggleBackpack y BackpackModal. No capturar al escribir. |
| V o dial | Marcha en la base | SpeedHudController, setSetting. No altera la progresión. |
| P | Premios | Ui.renderRewards, RewardService. Disponibilidad por estado. |
| R | Ruleta | DailyWheelModal. El servidor decide el resultado. |
| M | Tienda Robux | RobuxShopModal, MarketPrices y Commerce. Precios y restricciones reales. |
| O | Ajustes | Ui.renderSettings. Conservar repetición de historia. |
| G o L3 | Rutas | RoutesModal y RoutePlan. Respetar acceso y cierre. |
| Monedas, nivel, XP, velocidad y carga | Estado | WatchHud recibe PlayerLogic.buildView mediante Main y Remotes.State. |
| Cierre, objetivo y guía | Banda superior | Ui.watchRace, updateGuide, WatchHud y RaceService. El cierre precede a la misión. |
| Mesa y panel | Fabricación y vitrinas | WorkshopModal y Ui, ActionService exige proximidad. |
| Puestos | Venta, compras, carga, mascotas y jefe | WorldService, PlotService, BossService, PetService. Remotes.OpenPanel y Action. |
| Salir del menú | Cierre y retorno de foco | ModalController, Escape o botón B de mando. |

La base funcional nace en WorldService y PlotService. HouseService y RaceService crean las búsquedas y reinicios. City, Atelier, Interiors, Districts, Companions y Vfx añaden acabado local. StarterGui no explica el HUD. Ui.init construye PlayerGui.BuildAWatchUI, con FondoModal, Menu, Avisos, workshop, routes, spin, robux, backpack, Marcha, speed, Dock, Estado, Objetivo, Entrenamiento, CuentaAtras y AvisoGlobal. BetaRace es de pruebas. Los canales funcionales son Action, State, OpenPanel, Sound, Notify y Announce.

## Catálogo y continuidad

[Catálogo para la demo](Catalogo_relojes.json). Dieciocho IDs únicos, seis generales y doce exclusivos. Se extrajeron identificador, nombre exacto y valor base común sin bonificaciones. No hay claves de traducción individuales en GameData.Watches. La guía revisada incluye calibre y modelo. Los 18 nombres de AssetLibrary.WATCH_ASSETS corresponden a modelos en ReplicatedStorage. Los seis sufijos art006 no crean nuevos IDs. No se incluyen mascotas, piezas, dueños ni muestras del kit.

Ejemplo real. pocket corresponde a Reloj de bolsillo, base 60 y mdl_reloj_bolsillo. PlayerLogic.watchKey conserva ID, rareza y piezas ajenas en pocket|1|0. parseWatchKey admite el ID antiguo. watchInfo añade la rareza y describe las mezclas. La mezcla totalmente ajena se rotula como genérica y puede ocultar el nombre original. Mostrar también la identidad del modelo en el detalle sin alterar la clave. PlayerLogic.display transfiere a museum y conserva recetas. PlotService.refresh resuelve el modelo y el letrero. Tras retirar, BackpackModal debe mantener la selección por clave. ActionService.sell exige shop y usa PlayerLogic.sell. El precio efectivo depende de la variante y el multiplicador. El premio de misión es independiente.

## Prioridades por página de la guía original

1. **Páginas 4, 17, 26 y 27.** La captura muestra tres bonos cerca de la cara. Vfx.updateOwnership permite varios nombres distintos a la vez. Priorizar el compañero seleccionado. Dos rutas de aviso en Ui pueden coexistir, sin reproducción visual del cierre en esta toma. Unificar. 269K es velocidad de progreso, como 9,2B en la captura. El dial y V abren marcha en base y el valor en u/s refleja movimiento físico.
2. **Páginas 6 y 20–23.** La carga en tránsito tiene su límite propio y consume espacio de mochila. Config.BASE_BACKPACK vale 60 antes del pase. PlayerLogic.partCount excluye la herencia protegida. Los relojes fabricados no son carga en mano. Selección estable, detalle, búsqueda normalizada y venta presencial. Verificar Philippon Gran Maestro Campana y fichas genéricas.
3. **Páginas 10–16.** Centro en (0, 0, -70), mostradores a Z 8. Usar anclajes reales. Barrio Obrero es zona 2 y Mansiones zona 4, 100K. Verificar el soporte en recorrido. Conservar puertas, NPC y todos los umbrales.
4. **Páginas 29–33.** Usar la auditoría de Blender solo para objetos exportados. No inferir aprobación artística, compatibilidad física ni publicación a partir de esta inspección.

Documento anterior conservado. [Nueva edición de la guía](Remodelacion_Build_a_Watch_verificada.pdf). Las páginas de diseño son objetivos. El registro de esta revisión describe exclusivamente la versión 118.

## Implementación posterior autorizada · ART-036 · 29 de diciembre

El diagnóstico anterior se completó antes de editar el juego. [Anexo visual de ocho páginas](Capturas_ART036.pdf) con la toma inicial y las vistas de la remodelación. Los encuadres de frente, salida, aéreo y mercado se adaptaron a Z −70 y a la perspectiva de Studio. Los ensayos de mochila utilizan datos temporales. La toma frontal y las pruebas de teléfono preceden al último paseo de los puestos.

Studio informó guardado 125 para la place 84500108687089, sin publicar. La sesión abierta siguió devolviendo PlaceVersion 118. Se cotejaron 89 fuentes de Edit con game/src. La revisión estática verificó 273 dependencias y mantiene el aviso del require dinámico de Intro. El kit y los perfiles quedan fuera del repositorio.

- Suite en Play de escritorio y teléfono simulado con 119 correctas y cero fallidas. El último ajuste del paseo se comprobó en escritorio. B, V, P, R, M, O y G abrieron sus ventanas. Tras reaparecer quedó una sola BuildAWatchUI. El foco programático de Relojes funcionó.
- Configuraciones de Studio 1920 × 1080, 1366 × 768 y 1024 × 768 con áreas de cámara de 1919 × 1079, 1365 × 768 y 1023 × 768. Ningún botón visible del HUD fuera del área en esos muestreos. Mochila también medida en las dos menores. iPhone simulado a 844 × 390, área 719 × 368. Orientación LandscapeSensor.
- Mochila vacía de relojes en el perfil de Play. Con datos aislados, 60 piezas, 20 relojes en 19 variantes, coincidencia sin tildes, cero resultados y recuperación de la lista. En móvil se abrió la ficha y se invocó la guía simulada. Doble pulsación sobre desmontaje y confirmación con respuesta fallida tras 1,5 s produjo una llamada y permitió reintentar. Sin venta remota ni cargo.
- PlayerLogic en memoria exhibió, retiró y vendió pocket por 60. Repetición rechazada sin segundo pago, mejora de vitrina y reconciliación tras serializar. Dos clientes locales distinguieron cada uno 4 bordes propios, 4 ajenos y 16 libres, con anillo y señal propios. QA-003 pasó 10 rondas, 5 depósitos, 2 réplicas VIP y mascota y salida de cliente.
- En una sesión temporal sin guardado de perfil, HouseService identificó 48 interiores. Entrada por traslado en una casa, cierre abreviado en copia de RaceService, retorno a base, sustitución de botín y reapertura. Se retiraron los scripts de ensayo. Las 223 piezas de PlazaViva tenían desactivados contacto, colisión y consulta.
- A 1452 × 810, v118 marcó 60 FPS, p95 de 18,3 ms y 1.917 MB. La última sesión marcó 58 FPS, 29,3 ms y 2.784 MB. La memoria corresponde a Studio tras varias sesiones. Otra muestra de calidad 21 dio 44,4 FPS con PlazaViva, 44,7 sin ella y 44,5 al reponerla. Repetir en frío con la misma cámara antes de atribuir la diferencia.
- Falta reconexión persistente real, recorrido manual completo, comparación de todos los encuadres, dispositivos y mando físicos y aprobación visual humana. Sin compras, créditos ni publicación.

### Diferencias y reversión

Se conservan las mallas de personajes, mascotas y coleccionables existentes. Se ajustaron decoración y visibilidad de bonos. No se generaron variantes pagadas. Para una futura tanda de arte, usar [el encargo del kit](../BuildAWatch/05_Codex/Guia_ForgeGUI.md) para marcos escalables y variantes de piezas y calibres. Conservar la silueta y la transparencia de los PNG y SVG. No subir nada sin autorización. [Auditoría de Blender](../../art/remodelacion/auditoria_final.csv). Los triángulos miden la referencia, sin colisión en el cliente decorativo.

Para revertir, reservar las mismas rutas, proteger cambios posteriores y revertir el commit 826335f en main con git revert. Sincronizar las fuentes recuperadas por un solo método y cotejarlas con el respaldo local de game/src y game/default.project.json en %TEMP%/BuildAWatch-118-21f0a2e.zip. Si se usa el historial de Studio, comparar la versión 118 antes de restaurarla como borrador para evitar perder otros cambios. Repetir Play y guardar sin publicar. No se requiere migración de perfiles.
