
# 💰 ECONOMÍA Y PROGRESIÓN

## 1. Propósito

Definir la economía del juego, los recursos, las recompensas y los mecanismos de progresión del jugador.

## 2. Monedas y recursos

### Monedas principales
- Nombre: Pendiente de definir.
- Obtención: Pendiente.
- Utilización: Pendiente.

### Monedas secundarias
Pendiente de definir.

### Recursos especiales
Pendiente de definir.

## 3. Fuentes de ingresos

- Derrotar enemigos.
- Completar misiones.
- Derrotar jefes.
- Participar en eventos.
- Descubrir lugares.
- Completar desafíos.

Estas son posibilidades iniciales, no decisiones aprobadas.

## 4. Gastos del jugador

- Comprar objetos.
- Adquirir equipamiento.
- Mejorar habilidades.
- Fabricar objetos.
- Desbloquear contenido.

Pendiente de diseñar.

## 5. Tiendas y comerciantes

Para cada tienda documentaremos:

- Nombre.
- Ubicación.
- Artículos disponibles.
- Precios.
- Requisitos.
- Moneda utilizada.

## 6. Progresión del jugador

### Sistema de niveles
- Nivel inicial.
- Nivel máximo.
- Experiencia necesaria.
- Curva de progresión.

Pendiente de definir.

### Estadísticas
- Vida.
- Ataque.
- Defensa.
- Velocidad.
- Otros atributos.

Pendiente de definir.

### Desbloqueos
Documentar habilidades, zonas, objetos y funcionalidades que se desbloqueen mediante progresión.

## 7. Equipamiento y mejoras

- Armas.
- Armaduras.
- Accesorios.
- Rarezas.
- Mejoras.
- Atributos.

Pendiente de diseñar.

## 8. Recompensas

- Recompensas de misiones.
- Recompensas de enemigos.
- Recompensas de jefes.
- Recompensas de eventos.
- Recompensas especiales.

## 9. Balance económico

Principios:

- Evitar inflación excesiva.
- Mantener una progresión equilibrada.
- Evitar recompensas desproporcionadas.
- Establecer fuentes y usos claros para cada recurso.
- Evitar ventajas injustas derivadas de la monetización.

## 10. Monetización

Pendiente de definir.

Toda monetización deberá respetar las políticas de Roblox y evitar prácticas engañosas o injustas.

## 11. Métricas de progresión

- Tiempo necesario para subir de nivel.
- Tiempo para conseguir equipamiento.
- Ingresos y gastos.
- Ritmo de desbloqueos.
- Equilibrio de recompensas.

## Medición de DEV-032 · 26 de diciembre de 2026

La referencia al tope de 30 en DEC-023 es histórica. La implementación posterior usa 75 de velocidad inicial, 0,5 por segundo, 30 niveles que duplican la tasa, un límite de entrenamiento de 10¹⁵ y un requisito final de 99,9 × 10¹². Se combina el mayor pase de entrenamiento con la caminadora. La marcha en la plaza es independiente. No se han cambiado los precios, los requisitos ni los multiplicadores.

### Recorrido de comparación

Ensayo en memoria con PlayerLogic, TrainingProgress y el catálogo de main. Para aislar el entrenamiento se empieza sin compras de mejoras y se añaden las monedas base de 30 objetos de la zona recién alcanzada antes de entrenar para la siguiente. Se compra cada mejora de caminadora asequible hasta agotar ese presupuesto. Se conserva el cambio. No se incluyen tiempos de viaje, venta de relojes, objetivos, vitrinas, mascotas, Turbo, Corredor VIP ni premios. Cada fila indica horas, minutos y segundos acumulados de entrenamiento. Los escenarios de pases son simulaciones.

| Zona abierta | Nivel | Sin pase | ×64 | ×512 |
|---|---:|---:|---:|---:|
| 1 | 0 | 00:00:50 | 00:00:01 | 00:00:01 |
| 2 | 1 | 00:15:50 | 00:00:15 | 00:00:03 |
| 3 | 4 | 00:34:35 | 00:00:33 | 00:00:06 |
| 4 | 6 | 01:21:28 | 00:01:17 | 00:00:12 |
| 5 | 9 | 02:20:04 | 00:02:12 | 00:00:19 |
| 6 | 12 | 04:05:52 | 00:03:52 | 00:00:32 |
| 7 | 14 | 10:24:17 | 00:09:47 | 00:01:17 |
| 8 | 17 | 21:25:30 | 00:20:07 | 00:02:35 |
| 9 | 19 | 60:50:37 | 00:57:05 | 00:07:13 |
| 10 | 22 | 129:43:13 | 02:01:40 | 00:15:18 |
| 11 | 24 | 359:31:46 | 05:37:07 | 00:42:14 |
| 12 | 27 | 741:59:34 | 11:35:41 | 01:27:04 |

Los tres escenarios llegan al nivel 27 y gastan 258.236.707.495 monedas. El salto de la zona 11 a la 12 consume más de la mitad del tiempo de entrenamiento de todo este recorrido sin pase. El resultado depende de cuánto se reinvierte en mejoras. No es una estimación de duración de una partida real.

### Comparación manteniendo fijo el nivel desde el inicio

| Nivel | Coste acumulado | Segundos hasta zona 12 sin pase | Con ×64 | Con ×512 |
|---|---:|---:|---:|---:|
| 0 | 0 | 199.799.999.999.850 | 3.121.874.999.998 | 390.234.375.000 |
| 10 | 265.937 | 195.117.187.500 | 3.048.706.055 | 381.088.257 |
| 20 | 884.586.497 | 190.544.129 | 2.977.253 | 372.157 |
| 30 | 2.941.477.497.262 | 186.079 | 2.908 | 364 |

**Recomendación para Zadiel y Jhonn.** Medir los ingresos de vitrinas y las ventas de una sesión representativa al entrar en las zonas 10 y 11 antes de decidir si hacen falta cambios. El límite actual ya permite alcanzar las doce zonas. Subirlo por sí solo no reduce los tiempos de acceso. La revisión de DEC-023 sigue abierta.

## 12. Documentos relacionados

- [[Dashboard]]
- [[GDD]]
- [[Lista-de-Sistemas]]
- [[Diseño-del-Mundo]]
- [[UI-UX]]
- [[Multiplayer]]
- [[Registro-de-Decisiones]]
- [[Backlog]]

---

**Estado:** Borrador inicial  
**Aprobación:** Pendiente del equipo
