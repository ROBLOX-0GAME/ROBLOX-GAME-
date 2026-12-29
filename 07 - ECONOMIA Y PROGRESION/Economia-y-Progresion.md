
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

## DEV-033 · Venta, vitrinas y compañero · 26 de diciembre de 2026

Se ejecutaron 120 recorridos en memoria del servidor de Studio. Para cada semilla de 1 a 30 se probaron cuatro combinaciones. Las filas muestran medianas. No se han utilizado las cuentas de jugadores como fuente de tiempos, las cifras modelan escenarios y no sesiones reales.

| Estrategia | Compañero inicial | Entrenamiento hasta zona 12 en segundos | Ahorro mediano frente a vender, misma semilla |
|---|---|---:|---:|
| Venta | Ninguno | 2.668.390,5 | — |
| Cuatro vitrinas | Ninguno | 2.665.548 | 2.540,5 s |
| Venta | Gato Engranaje | 2.425.617 | — |
| Cuatro vitrinas | Gato Engranaje | 2.423.206,5 | 2.274 s |

La estrategia de vitrinas redujo el tiempo en 30 de 30 pares con cada equipamiento. La mediana de las diferencias se calcula por semilla, por eso puede diferir de restar dos medianas. El efecto del gato domina al de las vitrinas en este escenario. En ambos grupos con exposición el nivel mediano al llegar fue 27.

### Supuestos y reproducción

- Empezar con PlayerLogic.newData y sin pases. En los grupos con mascota se equipa un Gato Engranaje desde el principio sin simular su adquisición. Los mismos números aleatorios se generan con Random.new(semilla) en cada variante.
- Para cada zona, calcular el tiempo que falta con TrainingProgress.nextZone. Pagar el ingreso de las vitrinas en intervalos de diez segundos con arrastre de fracciones y comprar tantas mejoras de caminadora como permita el saldo. Si se puede comprar una antes de abrir la zona, dividir el entrenamiento en ese momento y recalcular.
- Al llegar a cada zona del 1 al 11 se recogen 30 objetos a razón de uno cada 20 segundos. Se emplean rollPiece con suerte cero como en HouseService, stealPiece y depositLoot tras cada objeto. Se excluyen fallos de robo, tiempo de fabricación y traslados adicionales, tutorial, ruleta, desconexiones y mejoras ajenas a la caminadora.
- Al cerrar el lote se repiten Gameplay.suggestTarget, prepare y craft hasta que falte una clase. En el grupo de venta se vende cada reloj. En el de exposición se llenan las cuatro vitrinas y se sustituye el reloj menos rentable solo cuando se supera su ingreso. Los relojes restantes y las piezas sobrantes se venden. Se reinvierte el saldo. La medición termina al abrir la zona 12.

### Sensibilidad al volumen de botín

Otras 60 ejecuciones con las semillas 1 a 15, Gato Engranaje, cuatro vitrinas y lotes de 30. Las cifras son las del recorrido de entrenamiento mediano para cada cantidad. El tiempo total incluye 20 segundos por objeto en 11 zonas.

| Piezas por zona | Nivel final | Entrenamiento en segundos | Total modelado en horas |
|---:|---:|---:|---:|
| 30 | 27 | 2.422.829 | 674,8 |
| 60 | 28 | 1.211.593 | 340,2 |
| 90 | 28 | 985.995 | 279,4 |
| 120 | 29 | 614.831 | 178,1 |

**Propuesta para Zadiel y Jhonn.** Medir primero la frecuencia real de depósito y el tiempo entre mejoras de los niveles 27 a 30. El plazo estimado cambia mucho al cruzar un nivel de caminadora. Antes de alterar tasas o premios, contrastar el supuesto de 20 segundos por objeto con partidas reales en las zonas largas. Se conservan todas las cifras actuales.

### DEV-034 · Tiempo de viaje al primer par de casas

Medición del 26 de diciembre de 2026 en Studio. Cinco humanoides de prueba controlados por el servidor recorrieron en paralelo el carril desde Z = 20 hasta la altura de la primera puerta y regresaron a la base. Cada uno usó la velocidad física que corresponde al mínimo de su zona, con las barreras de velocidad excluidas para esos modelos. Una muestra por zona. El selector añade 35 studs laterales por sentido y redondea hacia arriba. Las dos últimas columnas dividen el viaje estimado entre las piezas transportadas.

| Zona | Velocidad física | Ida medida (s) | Viaje medido (s) | Con acceso lateral (s) | s/pieza con 1 | s/pieza con 3 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 31,7 | 1,43 | 2,93 | 6 | 6 | 2 |
| 6 | 94,3 | 14,73 | 29,64 | 31 | 31 | 10,3 |
| 10 | 131,7 | 40,20 | 80,65 | 81 | 81 | 27 |
| 11 | 140,9 | 51,39 | 103,06 | 104 | 104 | 34,7 |
| 12 | 150 | 65,77 | 131,83 | 132 | 132 | 44 |

El supuesto de 20 segundos por pieza de DEV-033 es optimista para los viajes completos de las últimas zonas, incluso llevando tres piezas. En la zona 12, diez viajes con tres piezas sumarían unos 22 minutos de desplazamiento frente a los 10 minutos presupuestados para 30 piezas. Faltan búsqueda, trayectos dentro de casas, persecuciones y reinicios que pueden acortar el regreso. No extrapolar a la duración total de una partida. Pendiente contrastar los depósitos reales con dos jugadores antes de proponer cambios de balance.

### DEV-035 · Medición en partida

Carga → Mis viajes muestra las últimas cinco entregas locales de la sesión. El servidor mide la salida y el depósito con el ciclo de HouseService de 0,2 s. La media suma los segundos de viajes sin cierre y divide entre las piezas de esos viajes. Los viajes vacíos y el tiempo entre salidas quedan fuera. Es una medida del viaje con entrega, no del ritmo total de progresión. Las muestras de [[Plan-de-Pruebas]] son sintéticas. Para revisar balance, comparar viajes de jugadores en la misma zona y registrar por separado fallos y tiempo en la base.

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

### DEV-037 · Medición y variante de entrenamiento · 28 de diciembre

Con tres piezas por viaje, solo el desplazamiento de DEV-034 supone 27, 34,7 y 44 segundos por pieza en las zonas 10, 11 y 12. Para 30 piezas se estiman 13,5, 17,3 y 22 minutos respectivamente. La estimación de 20 s por pieza queda por debajo del traslado mínimo de esas rutas. No incluye búsqueda, capturas, reinicios ni ventas.

La variante de Studio se activa antes de Play con el atributo booleano BetaEntrenamiento de Workspace. Por defecto está apagada. Compara 0,5 con 0,6 por segundo a ×1, de 200 a 167 segundos en ticks completos para ganar 100. También afecta a recompensas expresadas en segundos de entrenamiento. No cambia el desplazamiento al comparar dos jugadores con la misma velocidad. Requiere revisión de Zadiel y Jhonn.

Para contrastar con partidas, registrar solo zona, cantidad, segundos y si hubo cierre o mezcla. Ejecutar `python game/tools/balance.py --csv viajes.csv` con columnas `zone,count,seconds,closed,mixed`, indicadores 0 o 1. Los recorridos cerrados o mixtos se excluyen de la media por zona. En los eventos de DEV-039 dividir la suma de TripSecondsZ por la suma de TripPiecesZ de la misma zona y periodo. Comparar también los intervalos entre mejoras 27 a 30. Quedan pendientes las sesiones humanas y la revisión de DEC-023.
