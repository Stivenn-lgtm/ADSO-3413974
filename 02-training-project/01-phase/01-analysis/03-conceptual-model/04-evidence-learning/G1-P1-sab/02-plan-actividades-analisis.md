# Plan de Actividades de Análisis y Cronograma (Scrum)
## Producto G1-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Base reutilizada y ajustada:** `03-execute/17-week/02-optional-activity/Hoja_de_Ruta_Sistema_Toma_de_Asistencias (2).md` (Fases 1 y 2 reestructuradas en un plan iterativo Scrum con prioridades, responsables, fechas reales y entregables medibles).

---

## 1. Organización Iterativa del Análisis bajo Scrum

Para mantener total coherencia con **Scrum**, las actividades de análisis no se plantean como una entrega monolítica al final, sino en **dos iteraciones cortas (Sprints de análisis)** dentro de la ventana de trabajo de la Guía 1 (21 al 28 de noviembre de 2026), con validación incremental, backlog priorizado y *Definición de Terminado (DoD)* por entregable:

- **Sprint de Análisis 1 (21 al 24 de noviembre de 2026):** Descubrimiento, caracterización, selección de metodología, interpretación del SRS, matriz RF → CU y modelado funcional de alto nivel (Diagrama de Casos de Uso).
- **Sprint de Análisis 2 (25 al 27 de noviembre de 2026):** Detalle conductual y estructural (diagramas de actividades, plantillas extendidas, modelo de dominio, MER y prototipo ajustado), verificación con lista de chequeo, corrección de hallazgos, segunda verificación e informe final de análisis.

---

## 2. Cronograma y Plan de Actividades de Análisis (8 Actividades Priorizadas)

| ID | Sprint | Prioridad | Actividad de análisis | Responsable | Fecha inicio | Fecha fin | Entregable verificable |
|---|---|---|---|---|---|---|---|
| **ACT-01** | Sprint 1 | Alta (P1) | Revisión de línea base del proyecto SAB (`SRS-SAB-001` v1.1), inventariado de avances reutilizables (`03-execute/16-week` y `17-week`) y caracterización de la solución en los 4 aspectos. | `@Stivenn-lgtm` (Analista / Product Backlog) | 2026-11-21 | 2026-11-22 | `00-insumo-srs-sab.md` y sección 1 de `01-caracterizacion-y-metodologia.md` |
| **ACT-02** | Sprint 1 | Alta (P1) | Comparación de metodologías (RUP, Scrum, XP y RAD) contra las características de SAB, selección justificada y definición del plan iterativo de análisis. | `@Stivenn-lgtm` (Analista) | 2026-11-22 | 2026-11-23 | `01-caracterizacion-y-metodologia.md` y `02-plan-actividades-analisis.md` |
| **ACT-03** | Sprint 1 | Alta (P1) | Interpretación y clasificación de los 54 RF y 24 RNF del SRS, diferenciando requisitos funcionales de atributos de calidad, y elaboración de la matriz de cobertura RF → CU. | `@Stivenn-lgtm` (Analista) | 2026-11-23 | 2026-11-24 | `03-matriz-requisito-caso-de-uso.md` (cobertura 100 % RF) |
| **ACT-04** | Sprint 1 | Alta (P1) | Modelado y ajuste del Diagrama de Casos de Uso UML (15 CU, 4 actores primarios, 1 secundario, relaciones `«include»`, `«extend»` y generalización con justificación). *Sprint 1 Review.* | `@Stivenn-lgtm` (Modelador UML) | 2026-11-24 | 2026-11-25 | `04-diagrama-casos-de-uso.drawio`, `.svg` y `04-especificacion-relaciones-cu.md` |
| **ACT-05** | Sprint 2 | Alta (P1) | Elaboración de 3 Diagramas de Actividades UML con calles y guardas completas y 4 Plantillas Extendidas de Casos de Uso críticos (`CU-06`, `CU-07`, `CU-11`, `CU-13`) sin detalles de implementación. | `@Stivenn-lgtm` (Modelador UML) | 2026-11-25 | 2026-11-26 | `01-diagramas-actividades.*` y `02-plantillas-casos-uso.md` (en G1-P2) |
| **ACT-06** | Sprint 2 | Alta (P1) | Construcción del Modelo de Dominio (12 clases conceptuales sin métodos ni FK) y del Modelo Entidad-Relación en notación pata de gallo (11 entidades, N:M resuelta y entidad débil). | `@Stivenn-lgtm` (Modelador Datos) | 2026-11-26 | 2026-11-26 | `03-modelo-dominio.*` y `04-modelo-entidad-relacion.*` (en G1-P2) |
| **ACT-07** | Sprint 2 | Media (P2) | Reutilización y ajuste del prototipo inicial (4 pantallas adaptadas desde `sena_asistencia` semana 17 eliminando GPS, incorporando huella+QR y rotulando cada pantalla con su CU). | `@Stivenn-lgtm` (Diseñador UI) | 2026-11-26 | 2026-11-27 | `05-prototipo-inicial/` (4 pantallas HTML/SVG rotuladas en G1-P2) |
| **ACT-08** | Sprint 2 | Alta (P1) | Diseño y aplicación de la Lista de Chequeo (18 criterios verificables), registro y corrección de hallazgos (≥ 6 ajustes), segunda verificación, Informe de Análisis y Matriz de Trazabilidad completa. *Sprint 2 Review y cierre.* | `@Stivenn-lgtm` (Verificador QA) | 2026-11-27 | 2026-11-28 (antes 6:00 a. m.) | `06-lista-chequeo-verificacion.md`, `07-registro-ajustes.md`, `08-informe-analisis.md`, `09-matriz-trazabilidad.md` y `README.md` |

---

## 3. Definición de Terminado (Definition of Done — DoD) del Análisis
Un entregable de análisis se considera **terminado** cuando cumple todas estas condiciones:
1. Traza explícitamente a los identificadores `RF-BIO-NNN` y `RNF-BIO-NNN` de `SRS-SAB-001` v1.1.
2. Cumple los estándares UML 2.5.1 y la notación declarada (pata de gallo en el MER), sin detalles de implementación tecnológica en análisis.
3. Incluye fuente editable (`.drawio`) e imagen exportada legible (`.svg`) para cada diagrama.
4. Supera la lista de chequeo verificable (100 % de criterios en *Sí* tras la segunda verificación) y queda versionado en Git con trazabilidad de cambios en al menos dos días distintos.
