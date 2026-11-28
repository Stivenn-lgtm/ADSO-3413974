# Plan de Actividades de Análisis — SAB (v2.3)

**Producto:** G1-P1 · **Metodología seleccionada:** Scrum (con modelado UML y trazabilidad contra `SRS-SAB-001` v2.3)

---

## 1. Actividades Priorizadas de la Fase de Análisis

El plan organiza **8 actividades concretas**, ordenadas por dependencia y prioridad de negocio (`Alta / Must` primero), cubriendo los `7` módulos, `100 RF`, `40 RNF` y `29 RN` del proyecto real SAB:

| ID | Actividad de análisis | Prioridad | Dependencia | Duración estimada | Entregable concreto | Criterio de cierre |
|---|---|---|---|---:|---|---|
| **ACT-01** | Consolidar línea base de requisitos (`SRS-SAB-001` v2.3), roles reales (`Aprendiz`, `Instructor`, `Superadmin`) y exclusiones (sin GPS ni SOFIA Plus). | Alta | — | 2 días | `00-insumo-srs-sab.md` y lista de puntos abiertos por aprobar | 100 % de los `100 RF`, `40 RNF` y `29 RN` inventariados sin contradicciones. |
| **ACT-02** | Caracterizar el proyecto y justificar la metodología de trabajo frente a alternativas. | Alta | ACT-01 | 1 día | `01-caracterizacion-y-metodologia.md` | 4 aspectos evaluados y comparación sustentada de 4 metodologías. |
| **ACT-03** | Clasificar los `100 RF` por módulo y mapearlos a los `30` casos de uso (`CU-01..30`), separando los `40 RNF`. | Alta | ACT-01 | 2 días | `03-matriz-requisito-caso-de-uso.md` | Cobertura 100 % (`100/100 RF` trazados y `40 RNF` separados). |
| **ACT-04** | Elaborar el diagrama general UML de casos de uso con actores primarios, secundarios y relaciones `«include»`, `«extend»` y generalización. | Alta | ACT-03 | 2 días | `04-diagrama-casos-de-uso.drawio` / `.svg` y `04-especificacion-relaciones-cu.md` | Actores fuera de frontera, sin ciclos ni CRUD fragmentado sin motivo. |
| **ACT-05** | Modelar diagramas de actividades UML de los flujos críticos (asistencia con QR/código + facial/WebAuthn/alternativa; horarios sin cruces y ciclo de sesión). | Alta | ACT-04 | 2 días | `01a-actividad-registrar-asistencia.*` y `01b-actividad-horarios-y-sesion.*` | Carriles por actor, guardas excluyentes en decisiones y flujos de fallo técnico vs. fallo de identidad. |
| **ACT-06** | Redactar plantillas extendidas de los casos de uso clave del negocio sin detalles técnicos de implementación. | Alta | ACT-04 | 2 días | `02-plantillas-casos-de-uso.md` (4 plantillas detalladas) | Precondiciones reales, flujo ≥ 6 pasos, flujos alternos, excepciones y postcondiciones sin mencionar SQL ni frameworks. |
| **ACT-07** | Construir el modelo de dominio conceptual y el Modelo Entidad-Relación (MER) alineados con todos los módulos (incluidos horarios, ambientes, competencias y novedades). | Alta | ACT-05, ACT-06 | 3 días | `03-modelo-dominio.*` y `04-modelo-entidad-relacion.*` | Dominio sin métodos ni FK; MER en pata de gallo con PK, cardinalidades, participación y entidad débil `CODIGO_TEMPORAL`. |
| **ACT-08** | Ajustar el prototipo visual inicial al mockup BioSENA / `SRS v2.3` y ejecutar verificación cruzada con lista de chequeo, registro de ajustes e informe final. | Media | ACT-07 | 2 días | `05-prototipo-inicial/`, `06-lista-chequeo-verificacion.md`, `07-registro-ajustes.md`, `08-informe-analisis.md`, `09-matriz-trazabilidad.md` | 0 hallazgos críticos abiertos y trazabilidad 100 % consistente entre todos los artefactos. |

---

## 2. Distribución en Iteraciones Cortas (Enfoque Scrum)

- **Iteración de Análisis 1 (Semana 1 — `ACT-01` a `ACT-04`):** Línea base `SRS v2.3`, caracterización, matriz `100 RF ↔ 30 CU` y diagrama UML de casos de uso. *Revisión con contraparte:* validar que los 3 roles y los 7 módulos coinciden con el flujo real del centro.
- **Iteración de Análisis 2 (Semana 2 — `ACT-05` a `ACT-08`):** Actividades, plantillas extendidas, modelo de dominio, MER, prototipo ajustado y verificación de calidad. *Revisión de cierre:* aprobar artefactos listos para pasar a la fase de diseño (G2).
