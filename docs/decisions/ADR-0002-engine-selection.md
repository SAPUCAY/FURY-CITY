# ADR-0002: Selección del motor de videojuegos

- Estado: Proposed
- Fecha: 2026-11-29
- Responsables: Equipo FURY CITY

## Contexto

FURY CITY necesita un motor capaz de soportar un mundo abierto urbano, vehículos, tráfico, personajes, simulación y desarrollo colaborativo.

La elección tendrá consecuencias importantes sobre las herramientas, los lenguajes, los recursos y la arquitectura de implementación.

## Candidatos

- Unreal Engine 5.
- Godot 4.
- Unity 6.
- Open 3D Engine.

## Decisión

Todavía no se selecciona un motor.

Se realizará una evaluación técnica comparativa utilizando los criterios y pruebas definidos en:

docs/architecture/ENGINE-EVALUATION.md

## Consecuencias

- La arquitectura conceptual seguirá siendo independiente del motor.
- No se introducirán dependencias específicas prematuramente.
- Los prototipos deberán utilizar escenarios comparables.
- La decisión definitiva deberá actualizar este ADR y documentar sus fundamentos.

## Condición para aprobar

La selección requiere una evaluación documentada y evidencia obtenida mediante pruebas.
