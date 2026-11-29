# Prototipo urbano de referencia

- Identificador: FC-PROTOTYPE-URBAN-001
- Versión: 1.0
- Estado: Especificación inicial
- Superficie: 1 km²
- Coordenadas: sistema local cartesiano
- Unidades: metros

## 1. Objetivo

Crear un escenario urbano común que permita comparar distintos motores de videojuegos bajo condiciones equivalentes.

El escenario es sintético. No representa una ubicación real ni utiliza datos cartográficos externos.

## 2. Territorio

- Dimensiones: 1000 x 1000 metros.
- Origen: esquina sudoeste (0,0,0).
- Eje X: este.
- Eje Y: norte.
- Eje Z: altura.
- Distribución: cuadrícula de 4 x 4 manzanas.
- Separación entre ejes viales: 250 metros.

## 3. Contenido fijo

| Elemento | Cantidad |
|---|---:|
| Intersecciones | 25 |
| Segmentos viales | 40 |
| Manzanas | 16 |
| Edificios | 64 |
| Vehículos | 50 |
| Peatones | 100 |

### Calles

- Cinco líneas de intersecciones en cada dirección.
- 40 segmentos de calle.
- Ancho de referencia: 12 m.
- Geometría y conexiones idénticas en todos los motores.

### Edificios

- Cuatro edificios por manzana.
- Huella, altura y posición registradas en el dataset.
- Geometría simplificada para la primera prueba.
- Sin interiores ni mobiliario en esta etapa.

### Vehículos

- 50 entidades.
- Posiciones iniciales determinadas por el generador.
- Dimensiones y propiedades comunes.
- Se deberá implementar movimiento y colisión en cada motor.

### Peatones

- 100 entidades.
- Posiciones iniciales determinadas por el generador.
- Navegación peatonal pendiente de implementación.

## 4. Niveles de prueba

### Nivel 0: Integración

- Importar el dataset.
- Visualizar calles y edificios.
- Comprobar escalas y coordenadas.
- Verificar identificadores.

### Nivel 1: Escenario urbano

- Renderizado de edificios.
- Iluminación diurna.
- Cámara libre.
- Colisiones básicas.

### Nivel 2: Simulación

- 50 vehículos.
- 100 peatones.
- Movimiento y navegación.
- Interacciones básicas.

### Nivel 3: Streaming

- Dividir el escenario en sectores.
- Cargar y descargar sectores.
- Comprobar persistencia de entidades.

### Nivel 4: Escalabilidad

Repetir el escenario para ampliar la carga:

- 1 km²: escenario base.
- 4 km²: cuatro escenarios equivalentes.
- 16 km²: dieciséis escenarios equivalentes.

La duplicación debe preservar identificadores únicos y posiciones coherentes.

## 5. Condiciones de comparación

Todos los motores deberán utilizar:

- El mismo dataset.
- El mismo contenido visual.
- La misma resolución.
- La misma configuración gráfica comparable.
- La misma cámara y recorrido de prueba.
- El mismo hardware.
- El mismo número de entidades.
- La misma duración de medición.

No se compararán resultados obtenidos con configuraciones diferentes como si fueran equivalentes.

## 6. Métricas

Registrar:

- FPS promedio.
- 1% low FPS.
- Tiempo de carga.
- Tiempo de transición entre sectores.
- Uso de CPU.
- Uso de GPU.
- RAM.
- VRAM.
- Número de entidades activas.
- Errores y fallos.

Realizar mediciones repetidas y registrar las condiciones de cada ejecución.

## 7. Fuera de alcance

Esta primera prueba no incluye:

- Mapa completo de Buenos Aires.
- Edificios con interiores.
- Multijugador.
- Misiones.
- Economía.
- Destrucción avanzada.
- Tráfico realista completo.
- Clima dinámico.
- Audio final.

## 8. Criterio de aceptación

Cada motor debe importar el mismo dataset y completar los niveles de prueba.

Los resultados deben documentarse antes de asignar puntuaciones definitivas en la matriz de evaluación.
