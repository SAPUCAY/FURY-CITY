# ADR-0001: Principios de arquitectura y separación del motor

- Estado: Accepted
- Alcance: Arquitectura general
- Fecha: 2026-11-29

## Contexto

FURY CITY será un proyecto colaborativo de mundo abierto. El motor de videojuegos todavía no ha sido seleccionado.

Elegir prematuramente una tecnología podría limitar la arquitectura, los formatos de datos y la participación de colaboradores.

## Alternativas

1. Diseñar todo directamente alrededor de un motor desde el inicio.
2. Mantener independientes los datos, documentación, herramientas y lógica que razonablemente puedan separarse del motor.
3. Desarrollar simultáneamente implementaciones completas para varios motores.

## Decisión

Adoptar la segunda alternativa.

Se mantendrá una arquitectura conceptual modular y se evitará acoplar prematuramente los datos geográficos, herramientas y reglas de dominio a un motor específico.

No se desarrollarán implementaciones completas para varios motores como objetivo inicial.

## Consecuencias

Ventajas:
- Mayor flexibilidad para evaluar motores.
- Mejor separación de responsabilidades.
- Reutilización potencial de datos y herramientas.

Limitaciones:
- La integración final seguirá necesitando decisiones específicas del motor.
- La abstracción excesiva debe evitarse.
- Algunas funcionalidades no podrán ser independientes del motor.

## Próximo paso

Evaluar motores mediante criterios técnicos, prototipos y pruebas comparables antes de tomar una decisión definitiva.
