# Arquitectura de software

## 1. Objetivo

Construir un videojuego de mundo abierto urbano, modular y ampliable, inspirado en Buenos Aires y su área metropolitana.

La arquitectura debe permitir desarrollar y probar sistemas de forma independiente, facilitar la colaboración y evitar dependencias innecesarias entre componentes.

## 2. Principios

- Modularidad: cada sistema tendrá responsabilidades delimitadas.
- Separación de responsabilidades: lógica, datos, presentación y herramientas no deben mezclarse arbitrariamente.
- Independencia del motor: preservar la lógica y los datos que puedan mantenerse independientes del motor.
- Interoperabilidad: utilizar formatos documentados y ampliamente compatibles.
- Trazabilidad: documentar decisiones, fuentes y cambios.
- Escalabilidad: permitir incorporar nuevos sistemas y territorios.

## 3. Capas conceptuales

### World Data Layer
Geografía, calles, parcelas, edificios, distritos, terreno y datos ambientales.

### Game Domain Core
Entidades, eventos, reglas del mundo, personajes, vehículos, misiones, economía y simulación.

### Engine Integration
Renderizado, física, audio, controles, navegación y carga de recursos. Su implementación dependerá del motor seleccionado.

### Player Experience
Interfaz, interacción, misiones, progresión y experiencia de juego.

### Development Tools
Herramientas de importación, conversión, validación, construcción y pruebas.

## 4. Sistemas funcionales propuestos

- World: territorio y estructura del mundo.
- Road: calles, intersecciones y red vial.
- Environment: clima, iluminación y ambiente.
- Player: jugador e interacción.
- Character: personajes y comportamiento.
- Vehicle: vehículos y conducción.
- Traffic: circulación y transporte.
- AI: inteligencia artificial.
- Police: seguridad y respuesta policial.
- Mission: misiones y eventos.
- Economy: economía y recursos.
- UI: interfaz.
- Audio: sonido.
- Save: partidas y persistencia.
- Mod: soporte futuro para modificaciones.

Estos nombres representan áreas funcionales propuestas, no módulos implementados.

## 5. Dependencias

Los sistemas deben comunicarse mediante interfaces y eventos definidos.

Ejemplos:
- Traffic utiliza información de Road y Vehicle.
- Mission puede generar eventos del Game Core.
- UI presenta información, pero no debe controlar directamente las reglas del mundo.
- Engine Integration implementa servicios utilizados por los sistemas que los necesiten.

Evitar dependencias circulares.

## 6. Estructura del repositorio

- docs/: documentación y decisiones.
- data/: datos y esquemas.
- assets/: recursos gráficos y audiovisuales.
- src/: código fuente.
- tools/: herramientas de desarrollo.
- tests/: pruebas.
- scripts/: automatización.

## 7. Decisiones pendientes

- Motor de videojuegos.
- Lenguaje y arquitectura de ejecución.
- Motor de física.
- Sistema de streaming del mundo.
- Estrategia de construcción y distribución.
- Herramientas de colaboración para assets.

Cada decisión importante deberá registrarse en docs/decisions/.

## 8. Estado

Arquitectura conceptual inicial. No representa una implementación tecnológica definitiva.
