# G1 · Modelo conceptual · README de entrega (Producto 1)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | G1-P1 — Planeación del análisis y diagrama de casos de uso |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Proyecto formativo | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Fecha de última actualización | 2026-11-27 |
| Plazo de entrega | Sábado 28 de noviembre de 2026, 6:00 a. m. |

## 2. Qué reutilicé del trabajo del año y qué actualicé

| Artefacto | Origen reutilizado | Qué ajusté frente al insumo anterior |
|---|---|---|
| Base de requisitos (`00-insumo-srs-sab.md`) | `SRS-SAB-001` v1.1 y levantamiento de semana 16 (`KEAS.txt`) | Actualicé completamente a la versión revisada **`SRS-SAB-001` v2.3 (27/11/2026)**: 3 roles reales (`Aprendiz`, `Instructor`, `Superadmin`), `100 RF`, `40 RNF`, `29 RN`, `30 CU`, verificación facial/WebAuthn + código manual y nuevos módulos de horarios, ambientes, competencias y novedades. |
| Caracterización y metodología (`01-caracterizacion-y-metodologia.md`) | Plantilla de análisis y caracterización previa | Ajusté los 4 criterios de análisis a la realidad de v2.3 (parámetros pendientes de piloto como código manual `60 s`, ventana `60 s` y proveedor facial) manteniendo Scrum justificado frente a Cascada, RUP y XP. |
| Matriz RF ↔ CU (`03-matriz-requisito-caso-de-uso.md`) | Matriz anterior de 54 RF | Amplié y verifiqué la cobertura al **100 % de los `100 RF`** (`RF-SAB-001..100`) sobre los `30` casos de uso y los `7` módulos, separando los `40 RNF`. |
| Diagrama UML de casos de uso (`04-diagrama-casos-de-uso.*`) | Diagrama previo de 4 actores | Redibujé el diagrama (`.drawio` + `.svg`) con los 3 actores primarios reales heredando de `Usuario`, 3 actores secundarios reales (`Servicio de Cotejo Facial`, `Autenticador WebAuthn`, `Servidor SMTP / Reloj NTP`) y las relaciones `«include»`/`«extend»` justificadas. |

## 3. Entregables de esta carpeta

- [x] Insumo base consolidado: [00-insumo-srs-sab.md](./00-insumo-srs-sab.md)
- [x] Caracterización y selección de metodología: [01-caracterizacion-y-metodologia.md](./01-caracterizacion-y-metodologia.md)
- [x] Plan de actividades de análisis (8 actividades): [02-plan-actividades-analisis.md](./02-plan-actividades-analisis.md)
- [x] Matriz de 100 RF ↔ 30 CU y 40 RNF separados: [03-matriz-requisito-caso-de-uso.md](./03-matriz-requisito-caso-de-uso.md)
- [x] Diagrama UML de casos de uso: [04-diagrama-casos-de-uso.svg](./04-diagrama-casos-de-uso.svg) · Fuente editable: [04-diagrama-casos-de-uso.drawio](./04-diagrama-casos-de-uso.drawio)
- [x] Especificación de actores y relaciones: [04-especificacion-relaciones-cu.md](./04-especificacion-relaciones-cu.md)

## 4. Uso de herramientas de IA (declaración)

| Herramienta | Para qué se usó | Artefactos apoyados | Cómo se verificó |
|---|---|---|---|
| Asistente IA (Antigravity / Gemini) | Revisión de coherencia entre la versión previa (v1.1) y `SRS-SAB-001` v2.3, estructuración de la matriz de 100 RF y generación del diagrama `.drawio`/`.svg`. | Todos los archivos de G1-P1 | Verifiqué manualmente que los 100 RF, 40 RNF, 29 RN, 3 roles y exclusiones coincidan exactamente con `SRS-SAB-001` v2.3, sin inventar funcionalidades. |

## 5. Declaración de autoría y privacidad

Declaro que este producto refleja el proyecto formativo real del Equipo SAB (Ficha `3413974`), que las adaptaciones y decisiones técnicas fueron revisadas y comprendidas para sustentación oral, y que no se publicaron datos personales reales en este repositorio público.

Usuario de GitHub: `@Stivenn-lgtm` · Fecha: `2026-11-27`
