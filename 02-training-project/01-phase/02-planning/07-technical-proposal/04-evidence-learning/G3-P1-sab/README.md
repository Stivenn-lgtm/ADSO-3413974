# G3 · Propuesta técnica · README de entrega (Producto 1: Especificaciones técnicas)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | P1 Especificaciones técnicas |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Variante del escenario asignada (A, B, C o D) | **Variante B** (`120` usuarios totales, `30` concurrentes pico, `2` sedes, `99,5 %` disponibilidad mensual, tope Año 1 `$70.000.000 COP`, IVA `19 %`, TRM `$4.000/USD`) |
| Caso de estudio (nombre del proyecto de mi fork) | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Fecha de la última actualización | `2026-11-28` |
| Plazo de entrega | A más tardar el sábado 5 de diciembre de 2026 a las 6:00 a. m. |

## 2. Qué reutilicé de mi trabajo del año

| Artefacto de este producto | Archivo de origen en mi fork (ruta) | Cómo lo reutilicé |
|---|---|---|
| Especificación de requisitos y RNF (`A2`, `A5`) | `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-sab/00-insumo-srs-sab.md` y `03-execute/16-week/02-optional-activity/Asistencia de ambiente 3413974 KEAS.txt` | Tomé los `100 RF`, `40 RNF` y `29 RN` de SAB v2.3 para transformarlos en 4 fichas técnicas medibles sin marcas y 7 parámetros de capacidad ajustados a la Variante B. |
| Plataforma y despliegue (`A2`, `A4`) | `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-sab/01-ficha-interpretacion-y-plataforma.md` y `05-vista-despliegue.md` | Reutilicé el stack propuesto Python 3.12/FastAPI + React + PostgreSQL 16 + Docker Compose y los 4 nodos reales (cámaras UVC, VPS, BD y API facial) para dimensionar licencias y dependencias. |
| Esfuerzo por módulos (`A6`) | `03-execute/17-week/02-optional-activity/Hoja_de_Ruta_Sistema_Toma_de_Asistencias (2).md` | Reestructuré los módulos de la hoja de ruta en `10` ítems de esfuerzo cuantificados con PERT (`592 h`) en libro Excel con fórmulas vivas. |

Si algún artefacto no existe en mi fork, indicar de dónde tomé el punto de partida: El formato de ficha técnica (`A1`), el referente legal en fuentes oficiales (`A3`), el dimensionamiento de licencias e inventario de dependencias (`A4`) y la hoja de cálculo económica (`A6`) se construyeron desde cero siguiendo `Rubricas_G3.md`.

## 3. Qué ajusté o construí desde cero

| Artefacto | Qué cambié o construí | Por qué (necesidad del caso o criterio de la rúbrica) |
|---|---|---|
| A1 y A2 (Formato y 4 Fichas técnicas) | Eliminé la ficha de lectores USB de huella (v1.1) y la reemplacé por **Cámaras Web Full HD 1080p USB UVC (`FT-SAB-HW-01`)** + **VPS y servicio API facial (`FT-SAB-SW-02`)**, con `7` características medibles sin marcas por ficha. | Alineación total con `SRS-SAB-001` v2.3 y criterios `C1` y `C2` de `Rubricas_G3.md`. |
| A3 (Referente técnico) | Amplié a `6` referentes legales y técnicos verificados en fuentes oficiales el `2026-11-27` (incluyendo **W3C WebAuthn Level 2**, **WCAG 2.1 AA** y **Decreto 1377/2013 – Decreto 1074/2015**), separando las `29` reglas internas `RN-001..029`. | Criterio `C3` (evita confundir reglas internas del proyecto con normatividad legal). |
| A4 (Licencias y dependencias) | Dimensioné `8` componentes (incluyendo servicio API facial candidato `$720.000/año`), inventarié `8` dependencias permisivas (incluyendo `py_webauthn` y `@simplewebauthn/browser`, cero GPL/AGPL) y justifiqué la licencia propia con cesión patrimonial escrita. | Criterio `C4` de `Rubricas_G3.md`. |
| A5 y A6 (Condiciones técnicas y económicas) | Ajusté los `7` parámetros a Variante B + v2.3 y construí el libro `.xlsx` con fórmulas vivas a 12 y 36 meses (`$60.842.320` costo + IVA, dentro del tope `$70M`). | Criterios `C5` y `C6` y `Anexo D`. |

## 4. Enlaces a los entregables

### Solo Producto 1

- [x] A1. Formato de ficha técnica (14 campos): [01-formato-ficha-tecnica.md](./01-formato-ficha-tecnica.md)
- [x] A2. Fichas técnicas diligenciadas (4 fichas · 7 características medibles c/u): [02-fichas-tecnicas-diligenciadas.md](./02-fichas-tecnicas-diligenciadas.md)
- [x] A3. Referente técnico (6 referentes con fecha y enlace de verificación): [03-referente-tecnico-normatividad.md](./03-referente-tecnico-normatividad.md)
- [x] A4. Dimensionamiento de licencias e inventario de dependencias (8 componentes, 8 dependencias): [04-dimensionamiento-licencias.md](./04-dimensionamiento-licencias.md)
- [x] A5. Estimación de condiciones técnicas (7 parámetros): [05-condiciones-tecnicas.md](./05-condiciones-tecnicas.md)
- [x] A6. Estimación preliminar de condiciones económicas (hoja de cálculo con fórmulas + resumen): [06-estimacion-economica-preliminar.xlsx](./06-estimacion-economica-preliminar.xlsx) · [06-resumen-condiciones-economicas.md](./06-resumen-condiciones-economicas.md)

## 5. Autoevaluación de mínimos (marca solo lo que verificaste)

| Mínimo | Mi conteo |
|---|---|
| [P1] Fichas diligenciadas / características medibles por ficha | `4` / `7` por ficha (sin marcas) |
| [P1] Referentes técnicos (4 o más) / incluyen Ley 1581 de 2012, Ley 23 de 1982, Decisión Andina 351 y un estándar | `6` / `sí` |
| [P1] Componentes de licencias / dependencias inventariadas | `8` / `8` |
| Mis hojas de cálculo usan fórmulas | `sí` |

## 6. Historial de trabajo

| Fecha | Qué hice ese día | Commits |
|---|---|---|
| `2026-11-27` | Formato de ficha técnica (`A1`), 4 fichas neutras (`A2`), referente normativo (`A3`) y dimensionamiento de licencias/dependencias (`A4`) | `79f6630`, `8e18d77` |
| `2026-11-28` | Estimación de condiciones técnicas (`A5`), hoja Excel con fórmulas a 12/36 meses (`A6`), alineación completa a `SRS-SAB-001` v2.3 (cámaras UVC + API facial + WebAuthn) y `README.md` | `19f09d4`, `f4d67c4` |

## 7. Fuentes consultadas

| Fuente (nombre y enlace) | Fecha de consulta | Para qué la usé |
|---|---|---|
| Secretaría del Senado — Ley 1581 de 2012 (http://www.secretariasenado.gov.co/senado/basedoc/ley_1581_2012.html) | `2026-11-27` | Verificar vigencia y exigencias de autorización para datos sensibles biométricos (`A3`). |
| Función Pública — Decreto 1377 de 2013 / Decreto 1074 de 2015 (https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php?i=53646) | `2026-11-27` | Reglamentación de transmisión internacional con encargado en nube (`A3`). |
| Secretaría del Senado — Ley 23 de 1982 (http://www.secretariasenado.gov.co/senado/basedoc/ley_0023_1982.html) | `2026-11-27` | Derechos morales y cesión escrita de derechos patrimoniales (`A3`, `A4`). |
| DNDA — Decisión Andina 351 de 1993 (https://www.derechodeautor.gov.co/) | `2026-11-27` | Protección de programas de ordenador y registro declarativo (`A3`, `A4`). |
| ISO — ISO/IEC 25010:2023 y 29148:2018 (https://www.iso.org/standard/78176.html) | `2026-11-27` | Referente de calidad de producto y formato de fichas verificables (`A1`, `A3`). |
| W3C — WebAuthn Level 2 y WCAG 2.1 AA (https://www.w3.org/TR/webauthn-2/ · https://www.w3.org/TR/WCAG21/) | `2026-11-27` | Estándares de autenticación de credenciales y accesibilidad web (`A2`, `A3`, `A4`). |
| Secretaría del Senado — Ley 1273 de 2009 (http://www.secretariasenado.gov.co/senado/basedoc/ley_1273_2009.html) | `2026-11-27` | Quinto referente legal sobre delitos informáticos (`A3`). |

## 8. Uso de herramientas de IA (declaración)

| Herramienta | Para qué la usé | Qué parte del producto | Cómo verifiqué el resultado |
|---|---|---|---|
| Asistente IA (Antigravity / Gemini) | Adaptar fichas técnicas, referente legal WebAuthn/WCAG, inventario de licencias y fórmulas PERT del libro `.xlsx` a `SRS-SAB-001` v2.3. | A1–A6 | Verifiqué cada fórmula del Excel (`(O+4M+P)/6`, `SUM`, `*0.19`), comprobé el cumplimiento del tope `$70.000.000` (Variante B) y revisé las fuentes oficiales. |

## 9. Declaración de autoría

Declaro que este producto es de mi autoría, que lo elaboré reutilizando y ajustando el trabajo que realicé durante el año en mi fork, que las fuentes están citadas, que los usos de IA están declarados arriba y que puedo explicar cada decisión y cada cálculo en la verificación oral del sábado 5 de diciembre de 2026. Si trabajé con compañeros de equipo, lo indico aquí: el insumo `SRS-SAB-001` v2.3 pertenece al Equipo SAB (Ficha `3413974`); todas las fichas, referentes, licencias y cálculos de esta carpeta son de autoría individual.

Declaro además que no incluí datos personales reales ni documentos reales de terceros en este repositorio público.

Usuario de GitHub: `@Stivenn-lgtm` · Fecha: `2026-11-28`
