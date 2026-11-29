# Evaluación de motores de videojuegos

- Proyecto: FURY CITY
- Fecha de evaluación inicial: 2026-11-29
- Estado: Investigación preliminar
- Decisión final: Pendiente

## 1. Objetivo

Seleccionar un motor adecuado para desarrollar un mundo abierto urbano inspirado en Buenos Aires y el Gran Buenos Aires.

La selección debe considerar el proyecto completo, no solamente la calidad visual.

## 2. Candidatos

### Unreal Engine 5

Ventajas potenciales:
- World Partition para gestión y streaming de mundos extensos.
- Herramientas de creación de entornos 3D.
- Ecosistema de desarrollo visual y programación en C++.
- Capacidades avanzadas de renderizado.
- Amplio ecosistema de herramientas y recursos.

Riesgos y limitaciones:
- Requisitos de hardware y tiempos de compilación.
- Complejidad de arquitectura y mantenimiento.
- Dependencia de tecnologías y herramientas específicas.
- Condiciones comerciales y de licencia que deben revisarse.

### Godot 4

Ventajas potenciales:
- Motor de código abierto bajo licencia MIT.
- Código fuente disponible.
- Arquitectura relativamente ligera.
- Flexibilidad para modificar el motor.
- Sin regalías por utilizar el motor.

Riesgos y limitaciones:
- Será necesario validar las capacidades para un mundo urbano de gran escala.
- Puede requerir desarrollo propio de herramientas y sistemas.
- Debe comprobarse la madurez de las soluciones para tráfico, vehículos y streaming.

### Unity 6

Ventajas potenciales:
- Amplio ecosistema de herramientas y extensiones.
- C# como lenguaje principal de scripting.
- Addressables para organización y carga de recursos.
- Herramientas de terreno y navegación.
- Amplia comunidad de desarrolladores.

Riesgos y limitaciones:
- Dependencia de herramientas y servicios propietarios.
- Condiciones de suscripción y elegibilidad comercial.
- Necesidad de validar la arquitectura de streaming urbano.
- La política de licencias debe revisarse antes de distribuir el juego.

### Open 3D Engine (O3DE)

Ventajas potenciales:
- Motor modular de código abierto.
- Licencia Apache 2.0 como licencia predeterminada.
- Arquitectura basada en componentes.
- Capacidades de simulación y terreno.
- Posibilidad de adaptar el código fuente.

Riesgos y limitaciones:
- Ecosistema de desarrolladores más reducido.
- Mayor complejidad potencial de configuración.
- Disponibilidad de herramientas y recursos de terceros.
- Necesidad de evaluar la facilidad de incorporación de colaboradores.

## 3. Matriz de evaluación

Cada candidato se puntuará de 1 a 5.

1 = Muy deficiente.
2 = Deficiente.
3 = Adecuado.
4 = Muy bueno.
5 = Excelente.

| Criterio | Peso |
|---|---:|
| Mundo abierto y streaming | 15 |
| Rendimiento y escalabilidad | 15 |
| Física y conducción | 15 |
| Tráfico y simulación urbana | 10 |
| IA y navegación | 10 |
| Calidad visual | 10 |
| Herramientas de desarrollo | 5 |
| Integración geográfica y datos | 5 |
| Colaboración y control de versiones | 5 |
| Accesibilidad y requisitos de hardware | 5 |
| Licencia y sostenibilidad | 5 |
| Total | 100 |

La puntuación ponderada será:

Resultado = suma de (puntuación / 5 × peso).

No se asignarán puntuaciones definitivas sin pruebas comparables.

## 4. Pruebas obligatorias

Todos los candidatos deberán implementar una prueba equivalente.

### Prueba A: Entorno urbano
- Un sector urbano representativo.
- Calles, intersecciones y edificios.
- Diferentes alturas y densidades.
- Iluminación diurna y nocturna.

### Prueba B: Mundo y streaming
- División del territorio en sectores.
- Carga y descarga de sectores.
- Transición entre áreas.
- Persistencia de entidades.

### Prueba C: Vehículos
- Vehículo terrestre controlable.
- Aceleración, frenado y dirección.
- Colisiones.
- Suspensión y comportamiento físico.
- Cámara de conducción.

### Prueba D: Tráfico
- Múltiples vehículos simultáneos.
- Intersecciones y semáforos.
- Rutas y navegación.
- Comportamiento ante obstáculos.

### Prueba E: Personajes
- Navegación peatonal.
- Detección de obstáculos.
- Interacción básica con vehículos y entorno.

### Prueba F: Geografía
- Importación de datos geográficos.
- Conversión de coordenadas.
- División territorial.
- Identificadores persistentes.
- Exportación e importación de datos.

### Prueba G: Colaboración
- Dos colaboradores trabajando en el mismo proyecto.
- Control de versiones.
- Resolución de conflictos.
- Importación de recursos.
- Reproducibilidad de una compilación.

## 5. Métricas que se deben registrar

- FPS promedio.
- 1% low FPS.
- Tiempo de carga inicial.
- Tiempo de transición entre sectores.
- Memoria RAM utilizada.
- Memoria VRAM utilizada.
- Uso de CPU y GPU.
- Tiempo de compilación.
- Tamaño de la compilación.
- Número de entidades activas.
- Número de vehículos simulados.
- Errores y fallos observados.

Las pruebas deben ejecutarse con hardware, resolución, calidad gráfica y contenido equivalentes.

## 6. Reglas de selección

- No elegir un motor exclusivamente por sus gráficos.
- No elegirlo exclusivamente por ser gratuito o de código abierto.
- No desarrollar el juego completo en varios motores.
- No confundir disponibilidad de una función con rendimiento comprobado.
- Documentar limitaciones y dependencias.
- Mantener los datos geográficos independientes del motor siempre que sea posible.

## 7. Resultado

La evaluación queda abierta.

Ningún candidato está aprobado ni descartado.

La selección se realizará después de revisar documentación, realizar prototipos y comparar resultados.
