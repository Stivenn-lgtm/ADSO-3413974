# G3 · Propuesta técnica · README de entrega (Producto 1: Especificaciones técnicas)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | P1 — Especificaciones técnicas |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Variante del escenario asignada (A, B, C o D) | **Variante B** (`120` usuarios totales, `30` concurrentes, `2` sedes, `99,5 %`, tope `$70.000.000`) |
| Caso de estudio (nombre del proyecto de mi fork) | Sistema de Asistencia Biométrica (SAB) |
| Fecha de la última actualización | `2026-11-27` |
| Plazo de entrega | A más tardar el sábado 5 de diciembre de 2026 a las 6:00 a. m. |

## 2. Qué reutilicé de mi trabajo del año

| Artefacto de este producto | Archivo de origen en mi fork (ruta) | Cómo lo reutilicé |
|---|---|---|
| Especificación de requisitos y RNF (`A2`, `A5`) | `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-sab/00-insumo-srs-sab.md` y `03-execute/16-week/02-optional-activity/Asistencia de ambiente 3413974 KEAS.txt` | Tomé los 54 RF, 24 RNF y 12 RN de SAB para convertirlos en 4 fichas técnicas medibles y 7 parámetros de capacidad ajustados a la Variante B. |
| Plataforma y despliegue (`A2`, `A4`) | `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-sab/01-ficha-interpretacion-y-plataforma.md` y `05-vista-despliegue.md` | Reutilicé el stack Python/FastAPI + PostgreSQL 16 + React y los 4 nodos de despliegue para dimensionar licencias, dependencias y fichas de hardware/nube. |
| Esfuerzo por módulos (`A6`) | `03-execute/17-week/02-optional-activity/Hoja_de_Ruta_Sistema_Toma_de_Asistencias (2).md` | Reestructuré las fases de la hoja de ruta en 10 ítems de esfuerzo cuantificados con estimación PERT en hoja de cálculo con fórmulas vivas. |

## 3. Qué ajusté o construí desde cero

| Artefacto | Qué cambié o construí | Por qué (necesidad del caso o criterio de la rúbrica) |
|---|---|---|
| A1 y A2 (Formato y 4 Fichas técnicas) | Construí un formato propio de 14 campos basado en ISO 29148/25010 y diligencié 4 fichas neutras (sin marca obligatoria) con 7 características medibles c/u adaptadas a Variante B. | Cumple C1 y C2 de `Rubricas_G3.md`. |
| A3 (Referente técnico) | Construí la tabla de 5 referentes legales y técnicos verificados en fuentes oficiales el `2026-11-27`, separando expresamente las reglas internas (`RN-01..12`) de las leyes obligatorias. | Cumple C3 y evita el error material de confundir normativa interna con normatividad legal. |
| A4 (Licencias y dependencias) | Dimensioné 8 componentes con fórmulas desde Variante B, inventarié 7 dependencias reales (MIT/BSD/LGPL-3.0) y justifiqué la licencia propia de SAB. | Cumple C4 y previene riesgos copyleft. |
| A5 y A6 (Condiciones técnicas y económicas) | Estimé 7 parámetros de capacidad con fórmulas y construí el libro `.xlsx` con fórmulas vivas a 12 y 36 meses respetando el tope de `$70.000.000`. | Cumple C5 y C6. |

## 4. Enlaces a los entregables

### Producto 1

- [x] A1. Formato de ficha técnica (14 campos): [01-formato-ficha-tecnica.md](./01-formato-ficha-tecnica.md)
- [x] A2. Fichas técnicas diligenciadas (4 fichas · 7 características medibles c/u): [02-fichas-tecnicas-diligenciadas.md](./02-fichas-tecnicas-diligenciadas.md)
- [x] A3. Referente técnico (5 referentes con fecha y enlace oficial): [03-referente-tecnico-normatividad.md](./03-referente-tecnico-normatividad.md)
- [x] A4. Dimensionamiento de licencias e inventario de dependencias (8 componentes, 7 dependencias): [04-dimensionamiento-licencias.md](./04-dimensionamiento-licencias.md)
- [x] A5. Estimación de condiciones técnicas (7 parámetros): [05-condiciones-tecnicas.md](./05-condiciones-tecnicas.md)
- [x] A6. Estimación preliminar de condiciones económicas (Excel con fórmulas + resumen): [06-estimacion-economica-preliminar.xlsx](./06-estimacion-economica-preliminar.xlsx) · [06-resumen-condiciones-economicas.md](./06-resumen-condiciones-economicas.md)

## 5. Autoevaluación de mínimos (marca solo lo que verificaste)

| Mínimo | Mi conteo |
|---|---|
| [P1] Fichas diligenciadas / características medibles por ficha | `4` / `7` por ficha |
| [P1] Referentes técnicos (4 o más) / incluyen Ley 1581 de 2012, Ley 23 de 1982, Decisión Andina 351 y un estándar | `5` / `sí` |
| [P1] Componentes de licencias / dependencias inventariadas | `8` / `7` |
| Mis hojas de cálculo usan fórmulas | `sí` |

## 6. Historial de trabajo

| Fecha | Qué hice ese día | Commits |
|---|---|---|
| `2026-11-27` | Formato de ficha técnica (A1), 4 fichas neutras (A2), referente legal (A3) y dimensionamiento de licencias/dependencias (A4) | `79f6630`, `8e18d77` |
| `2026-11-28` | Estimación de condiciones técnicas (A5), hoja Excel con fórmulas a 12/36 meses (A6) y README de entrega | *(Commit de cierre Día 2)* |

## 7. Fuentes consultadas

| Fuente (nombre y enlace) | Fecha de consulta | Para qué la usé |
|---|---|---|
| Secretaría del Senado — Ley 1581 de 2012 (`https://www.secretariasenado.gov.co/senado/basedoc/ley_1581_2012.html`) | `2026-11-27` | Verificar vigencia y artículos de datos biométricos sensibles |
| Secretaría del Senado — Ley 23 de 1982 (`https://www.secretariasenado.gov.co/senado/basedoc/ley_0023_1982.html`) | `2026-11-27` | Verificar derechos morales y patrimoniales de autor |
| DNDA — Decisión Andina 351 de 1993 (`https://www.derechodeautor.gov.co/`) | `2026-11-27` | Verificar protección de programas de ordenador y bases de datos |
| ISO — ISO/IEC 25010 y 27001 (`https://www.iso.org/standard/27001`) | `2026-11-27` | Referente técnico de calidad y seguridad de la información |
| Secretaría del Senado — Ley 1273 de 2009 (`https://www.secretariasenado.gov.co/senado/basedoc/ley_1273_2009.html`) | `2026-11-27` | Quinto referente legal sobre delitos informáticos |

## 8. Uso de herramientas de IA (declaración)

| Herramienta | Para qué la usé | Qué parte del producto | Cómo verifiqué el resultado |
|---|---|---|---|
| Asistente IA (Antigravity / Gemini) | Estructurar fichas técnicas, tablas de licencias, cálculos PERT y generación de hoja `.xlsx` con fórmulas vivas. | A1–A6 | Verifiqué la consistencia de todos los números con la Variante B (`120` usuarios, `30` concurrentes, `2` sedes, `$70M` tope), validé cada fórmula del Excel y revisé las fuentes legales oficiales. |

## 9. Declaración de autoría

Declaro que este producto es de mi autoría, que lo elaboré reutilizando y ajustando el trabajo que realicé durante el año en mi fork, que las fuentes están citadas, que los usos de IA están declarados arriba y que puedo explicar cada decisión y cada cálculo en la verificación oral del sábado 5 de diciembre de 2026. Si trabajé con compañeros de equipo, lo indico aquí: el caso SAB surge del SRS base trabajado con el Equipo SAB; todas las fichas, cálculos, licencias y decisiones de esta carpeta son individuales.

Declaro además que no incluí datos personales reales ni documentos reales de terceros en este repositorio público.

Usuario de GitHub: `@Stivenn-lgtm` · Fecha: `2026-11-27`
