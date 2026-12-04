# G3 · Propuesta técnica · README de entrega (Producto 2: Propuesta técnica y validación)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | P2 Propuesta técnica y validación |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Variante del escenario asignada (A, B, C o D) | **Variante B** (`120` usuarios totales, `30` concurrentes pico, `2` sedes, `99,5 %` disponibilidad mensual, tope Año 1 `$70.000.000 COP`, IVA `19 %`, TRM `$4.000/USD`) |
| Caso de estudio (nombre del proyecto de mi fork) | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Fecha de la última actualización | `2026-12-04` |
| Plazo de entrega | A más tardar el sábado 5 de diciembre de 2026 a las 6:00 a. m. |

## 2. Qué reutilicé de mi trabajo del año

| Artefacto de este producto | Archivo de origen en mi fork (ruta) | Cómo lo reutilicé |
|---|---|---|
| Diagrama de despliegue (`B3`) | `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-sab/05-vista-despliegue.drawio` | Reutilicé la vista de despliegue de 4 nodos reales de `SRS v2.3` (sin lector USB de huella) y la ligué 1 a 1 con los rubros del presupuesto `B2` (cámaras UVC, estaciones, VPS, BD y API facial). |
| Alcance, módulos y cronograma (`B2`, `B3`) | `03-execute/17-week/02-optional-activity/Hoja_de_Ruta_Sistema_Toma_de_Asistencias (2).md` y `G1-P1-sab/00-insumo-srs-sab.md` | Tomé los `7` módulos (`100 RF`) y fases de la hoja de ruta para construir la EDT de `12` tareas con cálculo CPM (`80` días hábiles) y el presupuesto por módulos. |
| Especificaciones, fichas y licencias (`B1`, `B2`, `B3`) | `02-training-project/01-phase/02-planning/07-technical-proposal/04-evidence-learning/G3-P1-sab/` | Evalué los proveedores contra las mismas fichas neutras (`FT-SAB-SW-02`, `FT-SAB-HW-01`) y mantuve 100 % consistencia numérica con `A4` y `A6`. |

Si algún artefacto no existe en mi fork, indicar de dónde tomé el punto de partida: El comparativo de proveedores con TCO a 36 meses (`B1`), el presupuesto formulado con contingencia y margen (`B2`), la ruta crítica CPM, el guion de negociación con BATNA (`B4`), el acta de validación (`B5`), el checklist contractual/TdR/ANS (`B6`) y el control de cambios v1.1 (`B7`) se construyeron desde cero siguiendo `Rubricas_G3.md`.

## 3. Qué ajusté o construí desde cero

| Artefacto | Qué cambié o construí | Por qué (necesidad del caso o criterio de la rúbrica) |
|---|---|---|
| B1 · Análisis comparativo (`01-analisis-comparativo-proveedores.md`) | Evalué `2` categorías (`VPS Cloud` y `Cámaras Web Full HD UVC con obturador físico`) × `3` alternativas reales con enlaces, matriz de `5` criterios (peso `100 %`) y TCO a `36` meses recomendada vs. mejor descartada, alineado a `SRS v2.3`. | Criterio `C1` de `Rubricas_G3.md`. |
| B2 · Presupuesto SW y HW (`02-presupuesto-software-hardware.xlsx`) | Construí libro Excel con fórmulas vivas en `4` pestañas (`Presupuesto_SAB`, `Riesgos`, `TCO_36m_B1`, `Presupuesto_v1_1`), separando SW/HW, directos/indirectos, únicos/recurrentes, trazabilidad a los nodos del diagrama, contingencia `Σ R1..R5` (`$3.360.000` = `7,03 %`), margen `10 %` sobre el precio (`Costo / (1 - 0,10)`) e IVA `19 %` al final. | Criterio `C2` y `Anexo D`; cumple el tope `$70.000.000` en v1.0 (`$67.602.578`) y v1.1 (`$69.268.578`). |
| B3 · Propuesta técnica v1.0 (`03-propuesta-tecnica-v1.0.md`) | Documenté las `12` secciones coherentes con `P1` y `B2`, diagrama de despliegue ajustado, matriz de `6` riesgos (`Anexo B`) y EDT de `12` tareas con holgura y ruta crítica (`80` días hábiles). | Criterio `C3` de `Rubricas_G3.md`. |
| B4 · Presentación (`04-presentacion-contraparte.md`) | Guion de `10` diapositivas (`10` min) con propósito, posición ideal, mínima, BATNA y respuesta a `4` objeciones previstas. | Criterio `C4` de `Rubricas_G3.md`. |
| B5 · Acta de validación (`05-acta-validacion-contraparte.md`) | Registré la validación del `2026-12-04` con la contraparte `@pascuasjhorman-rgb` (`4` sugerencias verificables clasificadas, incluyendo `SUG-03` rechazada con argumento técnico-presupuestal, y `2` ajustes cuantificados). | Criterios `C5` y `C6` de `Rubricas_G3.md`. |
| B6 · Contrato, TdR y ANS (`06-contrato-tdr-y-ans.md`) | Checklist de `14` elementos de contrato referenciados por sección, matriz de `8` requisitos TdR y ANS formal de `4` métricas medibles con compensaciones (actualizado a v1.1). | Criterio `C7` de `Rubricas_G3.md`. |
| B7 · Propuesta ajustada v1.1 (`07-propuesta-ajustada-v1.1.md`) | Control de cambios propagando `AJ-01` (`RPO 24 h → 12 h`, `RTO 4 h → 2 h`) y `AJ-02` (respuesta crítica `4 h → 2 h` en franja académica) al presupuesto (`$69.268.578`), hitos de pago y ANS. | Criterio `C6` de `Rubricas_G3.md`. |

## 4. Enlaces a los entregables

### Solo Producto 2

- [x] B1. Análisis comparativo de proveedores (`2` categorías, `3` alternativas cada una): [01-analisis-comparativo-proveedores.md](./01-analisis-comparativo-proveedores.md)
- [x] B2. Presupuesto de software y hardware (hoja de cálculo con fórmulas, columna de trazabilidad a los nodos del diagrama y fila de margen): [02-presupuesto-software-hardware.xlsx](./02-presupuesto-software-hardware.xlsx) · [02-resumen-presupuesto.md](./02-resumen-presupuesto.md)
- [x] B3. Propuesta técnica (`12` secciones, `6` a `12` páginas, diagrama de despliegue ajustado) versión 1.0: [03-propuesta-tecnica-v1.0.md](./03-propuesta-tecnica-v1.0.md) · Diagrama: [03-diagrama-despliegue-propuesta.svg](./03-diagrama-despliegue-propuesta.svg) ([.drawio](./03-diagrama-despliegue-propuesta.drawio))
- [x] B4. Presentación a la contraparte: [04-presentacion-contraparte.md](./04-presentacion-contraparte.md)
- [x] B5. Acta de validación (sugerencias clasificadas y ajustes): [05-acta-validacion-contraparte.md](./05-acta-validacion-contraparte.md)
- [x] B6. Lista de verificación para contrato, matriz de cumplimiento de términos de referencia y ANS: [06-contrato-tdr-y-ans.md](./06-contrato-tdr-y-ans.md)
- [x] B7. Propuesta ajustada versión 1.1 con control de cambios: [07-propuesta-ajustada-v1.1.md](./07-propuesta-ajustada-v1.1.md)

## 5. Autoevaluación de mínimos (marca solo lo que verificaste)

| Mínimo | Mi conteo |
|---|---|
| [P2] Alternativas por categoría / criterios que suman 100 % | `3` por categoría (`2` categorías = `6` reales) / `sí` (100 %) |
| [P2] Riesgos en la matriz (6 o más) / tareas de la EDT (10 o más, con duración y predecesoras) | `6` riesgos / `12` tareas con CPM y ruta crítica (`80` días hábiles) |
| [P2] Sugerencias clasificadas (4 o más) / ajustes de parámetros (2 o más) | `4` sugerencias (`1` rechazada con argumento técnico) / `2` ajustes propagados |
| [P2] Fecha del acta de validación (anterior a la entrega) | `2026-12-04` *(contraparte `@pascuasjhorman-rgb`)* |
| Mis hojas de cálculo usan fórmulas | `sí` (`SUM`, `SUMIF`, `/(1-0.10)`, `*0.19` en `4` pestañas) |

## 6. Historial de trabajo

| Fecha | Qué hice ese día | Commits |
|---|---|---|
| `2026-11-27` | Análisis comparativo de proveedores (`B1`), presupuesto inicial SW/HW con fórmulas y diagrama de despliegue (`B2`, `B3`) | `6e8bdad`, `0505c0b` |
| `2026-11-28` | Propuesta técnica integral v1.0 (`B3`), presentación a la contraparte (`B4`) y actualización integral a `SRS-SAB-001` v2.3 (cámaras UVC + API facial) | `403b845`, `3249345` |
| `2026-12-04` | Validación con contraparte `@pascuasjhorman-rgb` (`B5`), checklist contractual/TdR/ANS (`B6`), propuesta ajustada v1.1 (`B7`) y `README.md` final | *(Commits de cierre del `2026-12-04`)* |

## 7. Fuentes consultadas

| Fuente (nombre y enlace) | Fecha de consulta | Para qué la usé |
|---|---|---|
| DigitalOcean Pricing — https://www.digitalocean.com/pricing/droplets | `2026-11-27` | Cotización real VPS `4 vCPU / 8 GB / 160 GB NVMe`, Backups y Spaces (`B1`, `B2`). |
| AWS Lightsail Pricing — https://aws.amazon.com/lightsail/pricing/ | `2026-11-27` | Mejor alternativa descartada en nube para TCO `36` meses (`B1`). |
| Hetzner Cloud Pricing — https://www.hetzner.com/cloud/ | `2026-11-27` | Tercera alternativa real de infraestructura cloud (`B1`). |
| Logitech C920s Pro HD — https://www.logitech.com/es-roam/products/webcams/c920s-pro-hd-webcam.html | `2026-11-27` | Cámara web Full HD UVC con obturador físico recomendada (`B1`, `B2`). |
| Poly Studio P5 — https://www.hp.com/us-en/poly/video-conferencing/webcams/studio-p5.html | `2026-11-27` | Mejor alternativa descartada en hardware de aula para TCO `36` meses (`B1`). |
| Razer Kiyo — https://www.razer.com/streaming-cameras/razer-kiyo | `2026-11-27` | Tercera alternativa real evaluada en Categoría 2 (`B1`). |
| Secretaría del Senado — Ley 1581 de 2012 (http://www.secretariasenado.gov.co/senado/basedoc/ley_1581_2012.html) y Decreto 1377/1074 (https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php?i=53646) | `2026-11-27` | Respaldo legal de confidencialidad, transmisión internacional y depuración biométrica (`B5`, `B6`). |
| Ley 23 de 1982 y DNDA Decisión Andina 351 de 1993 (https://www.derechodeautor.gov.co/) | `2026-11-27` | Cláusula contractual de cesión de derechos patrimoniales y derechos morales (`B3`, `B6`). |

## 8. Uso de herramientas de IA (declaración)

| Herramienta | Para qué la usé | Qué parte del producto | Cómo verifiqué el resultado |
|---|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo en redacción técnica de las `12` secciones, adaptación a `SRS-SAB-001` v2.3, diagrama SVG/Drawio y generación del libro `.xlsx` de `4` pestañas con fórmulas vivas. | B1–B7 | Revisé manualmente cada fórmula (`Costo/(1-0,10)`, IVA `19 %`, `SUMIF` de riesgos, ruta crítica CPM de `80` días) y confirmé el cumplimiento del tope `$70.000.000` en v1.0 y v1.1 para explicarlo en la verificación oral. |

## 9. Declaración de autoría

Declaro que este producto es de mi autoría, que lo elaboré reutilizando y ajustando el trabajo que realicé durante el año en mi fork, que las fuentes están citadas, que los usos de IA están declarados arriba y que puedo explicar cada decisión y cada cálculo en la verificación oral del sábado 5 de diciembre de 2026. Si trabajé con compañeros de equipo, lo indico aquí: el insumo `SRS-SAB-001` v2.3 pertenece al Equipo SAB (Ficha `3413974`), y la validación de contraparte de `B5` se realizó el `2026-12-04` con `@pascuasjhorman-rgb`; todas las decisiones, cálculos y documentos de esta carpeta son de autoría individual.

Declaro además que no incluí datos personales reales ni documentos reales de terceros en este repositorio público.

Usuario de GitHub: `@Stivenn-lgtm` · Fecha: `2026-12-04`
