# 🎮 VISIÓN GENERAL DEL JUEGO

> Reordenada en **DOC-003 (2026-12-23)** a partir de lo implementado y del [[Registro-de-Decisiones]].
> Nota canónica de diseño, contexto y jugabilidad: [[Resumen-de-Diseno-y-Jugabilidad]]. **«Aprobado»** = decisión humana del Registro; **«Propuesta»** = pendiente de OK de Zadiel y Jhonn (DEC-020). Esta nota no aprueba nada.

## 1. Identidad del proyecto

- **Nombre del juego:** BUILD A WATCH!
- **Género:** Simulador de progresión y robo por zonas (propuesta de encuadre; el formulario inicial dejó «Pendiente de definir»).
- **Plataforma:** Roblox · **Público objetivo:** público general.
- **Place oficial:** **84500108687089** («Reloj creation oficial 1»), universo **10778093657**, **sin publicar**; dueño Jhonn (`Lubu465`), Zadiel (`zadiel799`) en Team Create.
- **Estado:** En desarrollo; código en `game/src` (27 scripts Rojo), última versión guardada documentada **37** (2026-11-21). ART-019 aún no está cargada en la place.

## 2. Concepto principal

Obtener materiales y piezas, armar relojes de lujo en un taller propio y progresar corriendo por zonas cada vez más veloces hasta convertirse en el mejor relojero de la ciudad. **Aprobado** en sus reglas jugables por DEC-024, DEC-027, DEC-028 y DEC-031.

## 3. Fantasía del jugador

Empezar con **75 de velocidad** y una **Pieza del Legado** irremplazable, robar piezas únicas en casas de alta relojería, armar los 18 relojes del catálogo, exhibirlos en vitrinas que generan ingresos y superar el tope de 99,9T de velocidad. Superación, éxito con humildad y esfuerzo compartido en el jefe cooperativo. *La cinemática y el canon narrativo son propuesta* (DEV-011): huérfano que hereda la pasión relojera y a los 18 años llega a la ciudad de los relojes para ayudar a su familia.

## 4. Pilares fundamentales

1. **Velocidad como eje de progresión:** abre zonas y define el ritmo; es una estadística entrenable, no solo WalkSpeed (DEC-027).
2. **Robo con tensión:** piezas únicas por servidor, dueños que duermen y despiertan, botín que se pierde si atrapan al jugador.
3. **Artesanía con identidad:** 4 clases de pieza por reloj, mesa guiada, 12 rarezas y penalización por piezas mezcladas (DEC-028).
4. **Plot propio y economía viva:** vitrinas con ingreso pasivo y offline, mejoras, mascotas y hitos diarios (DEC-027, DEC-030).
5. **Presentación legible y vibrante:** low-poly + PBR (DEC-016, DEC-018), iluminación (DEC-022) y feedback inmediato; la dirección «Taller de Relojería Vibrante» (DEC-032, **autorizada**; DEC-025, **propuesta**).

> Estos cinco pilares se redactan a partir del código y el Registro; **la lista oficial de pilares del formulario sigue pendiente de aprobación formal** en esta nota.

## 5. Experiencia de juego

- **Exploración:** base en media luna con 6 plots, portal de Salida y **12 zonas** de carreras (DEC-024), con casas vigiladas y relojes exclusivos (DEC-031).
- **Combate / tensión:** sin sistema de combate de jugador; la amenaza son los **dueños de las casas** y el **Cronómetro Maestro** (jefe cooperativo de reparación, DEV-004).
- **Progresión:** caminadora (30 niveles ×2), pases de entrenamiento, mascotas, 18 relojes, 12 rarezas y 12 umbrales de velocidad hasta 99,9T.
- **Cooperación:** jefe Cronómetro Maestro, piezas antiguas compartidas y aviso global de piezas Míticas o superiores.
- **Rejugabilidad:** renovación de piezas cada 5 min, ruleta diaria, premios por tiempo, cápsulas de mascotas e ingreso offline.

## 6. Diferenciación

La combinación de **simulador de velocidad con robo de piezas de relojería** y **armado artesanal con vitrinas productivas**, en un entorno low-poly/PBR de lectura rápida y catálogo propio sin marcas reales (DEC-031). La identidad narrativa y visual definitiva aún requiere aprobación de DEC-025; DEC-032 ya está **autorizada**.

## 7. Objetivos del proyecto

### Corto plazo
- Cerrar **INFRA-009** (ForgeGUI: decisión de plugin vs `.mcp.json`, API key propia y comprobación gratuita).
- Cerrar **ART-018** (iconos, VFX y audio pendientes de subida/permisos e integración) y **ART-019 / DEC-032** (carga en place, pruebas §35 en PC y móvil; DEC-032 ya autorizada).
- Revisar **DEC-023** (Zadiel), activar DataStores (API Services) y completar pruebas de compra y servidor real.

### Medio plazo
- Publicar la experiencia **solo con OK explícito de Jhonn y Zadiel**, tras la batería completa en Play y servidor real.
- Balancear los pases altos (DEC-023) y consolidar documentación desactualizada (`Estado-del-Proyecto.md`, `game/README.md`).

### Largo plazo
- **Propuestas sin tarea aprobada:** Renacer, mundo nuevo a partir de 100T, música `mus_base`/`mus_persecucion` y revisión de dueños R15.

## 8. Principios de diseño

- La experiencia del jugador es prioritaria; la progresión tiene objetivos claros y conectados.
- El servidor decide todo lo importante: estado, robos, economía, compras y guardado.
- Rendimiento y legibilidad desde el principio (HUD multiplataforma, ajuste de efectos).
- Las decisiones importantes se documentan en [[Registro-de-Decisiones]] y las dudas se presentan como propuesta, nunca como canon.
- **Preguntar antes de actuar**: confirmar rutas, alcance y coste antes de editar, generar con ForgeGUI o publicar (`.claude/PROMPT_DE_ARRANQUE.md`).

## 9. Documentos relacionados

[[Resumen-de-Diseno-y-Jugabilidad]] · [[Dashboard]] · [[GDD]] · [[Diseño-del-Mundo]] · [[Lista-de-Sistemas]] · [[Economia-y-Progresion]] · [[Registro-de-Decisiones]] · [[ForgeGUI]]

---

**Estado del documento:** Reordenado sobre la implementación real; pilares y narrativa pendientes de aprobación formal.
**Última revisión:** 2026-12-23 (DOC-003)
