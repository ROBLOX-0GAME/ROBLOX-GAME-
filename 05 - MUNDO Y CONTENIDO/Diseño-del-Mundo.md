# 🌍 DISEÑO DEL MUNDO

> Reordenada en **DOC-003 (2026-12-23)** a partir del código y del [[Registro-de-Decisiones]].
> Nota canónica: [[Resumen-de-Diseno-y-Jugabilidad]]. **Aprobado** = decisión humana del Registro; **Propuesta** = pendiente de OK de Zadiel y Jhonn (DEC-020).

## 1. Propósito

Documentar la estructura real del mundo de **BUILD A WATCH!**: base, zonas, estaciones, dueños, jefe, dirección visual y expansión pendiente.

## 2. Concepto del mundo

- **Nombre del mundo:** Ciudad de la relojería (nombre de trabajo; **no hay nombre canónico aprobado**).
- **Temática / ambientación:** relojería de lujo y taller fantástico, donde los relojes valen fortunas y se roban piezas en casas vigiladas.
- **Estilo visual:** **Aprobado** low-poly colorido con paleta común (DEC-016), relojes y piezas PBR (DEC-018) e iluminación `Future` + bloom suave (DEC-022). **Propuestas** aplicadas en código a falta de aprobación: DEC-025 (carbón, marfil, latón, oro, cian; carteles por contexto).
- **Aprobada con cambios aplicados en código:** DEC-032 («Taller de Relojería Vibrante», plaza escalada, chevones, pads, emblemas 3D, marcos de plot por dueño; ART-019 integrado en ART-030).
- **Narrativa principal (propuesta, DEV-011):** huérfano con pasión relojera que a los 18 años llega a la ciudad, recibe una Pieza del Legado y busca superarse y ayudar a su familia. Tono: superación y éxito con humildad.

## 3. Estructura geográfica

### Regiones

Dos grandes ámbitos: **Base segura (media luna)** y **Ruta de las 12 zonas de carreras**, ambas en la place oficial **84500108687089** (universo **10778093657**, sin publicar). El mundo de **100T** es expansión futura, no implementada.

### Base (media luna)

- **6 plots** personales: mesa de armado, caminadora y vitrinas con ingreso pasivo.
- **Muro frontal con 6 estaciones:** Tienda, Criadero, Museo, Cronómetro, Mochila y Carga.
- **Torre de reloj** en la plaza central y **portal de Salida**; Animaciones y ajustes en el HUD.
- Presentación actual en `main`: DEC-032 (autorizada, integrada en ART-030) y estética base (DEC-025, propuesta).

### Las 12 zonas (DEC-024, aprobada) y reloj exclusivo (DEC-031, aprobada)

| Zona | Velocidad | Reloj exclusivo | Zona | Velocidad | Reloj exclusivo |
|---|---|---|---|---|---|
| 1 | 100 | Omigo Lunamaster | 7 | 200M | Roble Real |
| 2 | 1K | Santo | 8 | 2,8B | Gran Bang |
| 3 | 10K | Reverso | 9 | 40B | RM 11 |
| 4 | 100K | Daytuna | 10 | 560B | Tourbillon |
| 5 | 1M | Overseas | 11 | 7,5T | Granmaestro |
| 6 | 14M | Náutil | 12 | 99,9T | Astronomía |

Cada zona es un **35 % más larga** que la anterior y contiene casas vigiladas con **piezas únicas por servidor**; las zonas lejanas dan rarezas más altas. Además existen **6 relojes generales** (bolsillo, pulsera, cronógrafo, Legado, real de rubí y millonario): **18 relojes × 4 piezas**, modelados y montados (ART-018). Los nombres se inspiran en la alta relojería **sin marcas, logos ni textos reales**; si Roblox advierte de propiedad intelectual, la salida acordada es sustituirlos por nombres originales (recomendación en DEC-031).

## 4. Exploración

- **Ruta principal:** base → puerta de zona según velocidad estadística → casas → vuelta a la base con el botín.
- **Ritmo:** cada **5 min** se cierra la zona de carreras (30 s de cuenta atrás), todos vuelven con el botín guardado, se renuevan las piezas y se reabre a los 10 s.
- **Elementos interactivos:** piezas en casas, mesa de armado, vitrinas, caminadora, estaciones, portal de Salida y piezas antiguas durante la avería del Cronómetro.
- **Lugares secretos y rutas secundarias:** pendientes de diseñar; no están implementados.

## 5. NPC y personajes

- **Dueños de las casas:** duermen y se despiertan si el jugador pasa más de 15 s dentro de la casa; atrapan al ladrón y le quitan el botín (regla implementada, canon narrativo por definir).
- **Cronómetro Maestro:** jefe cooperativo de reparación (§6).
- **Comerciantes / NPC de misiones:** las estaciones del muro frontal y el tutorial cumplen hoy esa función; personajes con nombre, diálogo e historia propia **pendientes de definir**.

## 6. Enemigos y jefes

No hay enemigos normales ni combate entre jugadores. La amenaza son los **dueños de las casas** y el **Cronómetro Maestro**: durante la avería salen **7 tipos de piezas antiguas** (1 por casa), se entregan para repararlo y sumar puntos; las piezas **Míticas o superiores** disparan un aviso global al servidor. Falta probar `HouseService.resetAll` y el reinicio de zona coincidiendo con la avería.

## 7. Misiones y actividades

- Cinemática inicial, Pieza del Legado aleatoria y tutorial (DEV-011; pendiente de probar con jugador nuevo, R-005).
- Objetivos de progresión implícitos: desbloquear las 12 zonas, armar los 18 relojes, mejorar vitrinas y carga, coleccionar mascotas.
- Actividades recurrentes: renovación cada 5 min, ruleta diaria, premios por tiempo, Cronómetro Maestro e ingreso pasivo/offline.
- **Misiones principales/secundarias con diálogo y recompensas propias:** pendientes de diseñar.

## 8. Ambientación y dirección artística

- Paleta y estilo: ver §2 y [[Pipeline-de-Arte]]. Contrato de piezas y modelos en `art/PROMPT_PIEZAS_RELOJ_ZADIEL.md`.
- Assets: 18 FBX `rlj_*` y 72 piezas `pz_*` ya subidos y montados (ART-018); pendientes de subir/permisos e integrar: iconos `ico_pz_*`/`ico_calibre_*`, 7 `vfx_*` y 14 sonidos nuevos (permiso `Use` para `10778093657`, BUG-004).
- **ForgeGUI** (INFRA-009, [[ForgeGUI]]) se usa para generar assets nuevos solo con aprobación de coste y tras `python game/tools/forgegui.py`, sin romper el contrato de nombres ni presupuestos.
- Música `mus_base` / `mus_persecucion`: **propuesta sin implementar**.

## 9. Diseño técnico del mundo

- Código de mundo en `game/src`: `WorldService.luau`, `HouseService.luau`, `PlotService.luau`, `BossService.luau` y catálogo en `GameData.luau`.
- Servidor autoritativo: piezas únicas por servidor, cierre/reapertura de zonas, dueños y botín; cliente dibuja HUD y efectos.
- Optimización y streaming: geometría low-poly y PBR montada; rendimiento aún por validar en Play con ART-019 (§35) y en servidor real.

## 10. Expansión del mundo

Sin implementar ni aprobar: **Renacer**, **mundo nuevo a partir de 100T de velocidad**, música propia, dueños R15, lugares secretos y NPC con historia. Requieren propuesta completa y tarea propia.

## 11. Documentos relacionados

[[Resumen-de-Diseno-y-Jugabilidad]] · [[Dashboard]] · [[Vision-General]] · [[GDD]] · [[Lista-de-Sistemas]] · [[Arquitectura-General]] · [[Economia-y-Progresion]] · [[UI-UX]] · [[Pipeline-de-Arte]] · [[ForgeGUI]] · [[Backlog]] · [[Registro-de-Decisiones]]

---

**Estado:** Reordenado sobre la implementación real (DOC-003).
**Aprobación:** Las decisiones aprobadas se citan por ID; el resto son propuestas o contenido pendiente.
