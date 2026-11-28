# README de entrega · Guía 1 · Modelo conceptual (Producto 2)

Ruta de entrega en mi fork: `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-sab/`  
Fecha límite: **sábado 28 de noviembre de 2026 a las 6:00 a. m.**

## 1. Datos de la entrega

- **Producto:** P2 — Modelo de análisis y verificación
- **Usuario de GitHub del autor:** `@Stivenn-lgtm`
- **Caso de estudio:** Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3)
- **Trabajo en equipo del año:** Sí — Equipo SAB (Ficha `3413974`)

## 2. Qué reutilicé

| Artefacto | Ruta original en mi fork (semana) | ¿Lo hice solo o en equipo? |
|---|---|---|
| Especificación de procesos y casos de uso | `SRS-SAB-001` v2.3 (diagramas BPMN y 30 CU) y `03-execute/16-week/02-optional-activity/` | En equipo |
| Estética base de prototipo web | `03-execute/17-week/02-optional-activity/sena_asistencia. (3).zip` y mockup visual BioSENA | En equipo |
| Modelo conceptual inicial | `03-execute/20-week` y `21-week` + primera versión G1-P2 del `2026-11-27` | En equipo / individual |

## 3. Qué ajusté

| # | Artefacto | Qué cambié y por qué | Enlace al commit |
|---|---|---|---|
| 1 | `01a-actividad-registrar-asistencia.*`, `01b-actividad-horarios-y-sesion.*` y `02-plantillas-casos-de-uso.md` | Adapté los 2 diagramas de actividades y las 4 plantillas extendidas al flujo real v2.3 (QR `15 s` / manual `60 s`, cámara guiada solo apellido / WebAuthn / alternativa supervisada, fallo técnico sin sumar intento, horarios sin cruces `CU-25` y creación de cuenta por rol `CU-30`) sin detalles técnicos (mejora `C1` y `C2`). | [`2d86f43`](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/2d86f43) |
| 2 | `03-modelo-dominio.*` y `04-modelo-entidad-relacion.*` | Amplié de 14 clases / 13 entidades (v1.1) a **20 clases de dominio** (sin métodos ni FK) y **21 entidades MER** en pata de gallo incluyendo `AMBIENTE`, `JORNADA`, `HORARIO`, `COMPETENCIA`, `NOVEDAD_INSTITUCIONAL`, `NOTIFICACION`, `CREDENCIAL_IDENTIDAD` y la entidad débil `CODIGO_TEMPORAL` (mejora `C3` y `C4`). | [`2d86f43`](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/2d86f43) |
| 3 | `05-prototipo-inicial/` y `06`–`09` verificación | Eliminé pantallas de huella USB y construí 4 pantallas SVG alineadas al mockup BioSENA (`CU-01/30`, `CU-06/07/08`, `CU-05/09..12`, `CU-25/26`), ejecuté lista de chequeo de 18 criterios en 2 pasadas, registré 7 hallazgos antes/después y tracé los `100/100 RF` (mejora `C5`, `C6`, `C7` y `C8`). | [`62b310f`](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/62b310f) y [`2d86f43`](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/2d86f43) |

## 4. Qué construí nuevo

- 2 diagramas de actividades UML con carriles, decisiones con guardas y bifurcación/unión (`fork`/`join`).
- 4 plantillas extendidas de casos de uso redactadas sin menciones tecnológicas (`CU-08`, `CU-05`, `CU-25`, `CU-30`).
- Modelo de dominio (20 clases) y MER completo en pata de gallo (21 entidades).
- Lista de chequeo de 18 criterios (5 de cobertura/trazabilidad), registro de 7 ajustes, informe de análisis y matriz de trazabilidad `100/100 RF`.

## 5. Artefactos entregados

**Producto 2**

- [x] Diagramas de actividades (2): [01a-actividad-registrar-asistencia.svg](./01a-actividad-registrar-asistencia.svg) ([.drawio](./01a-actividad-registrar-asistencia.drawio)), [01b-actividad-horarios-y-sesion.svg](./01b-actividad-horarios-y-sesion.svg) ([.drawio](./01b-actividad-horarios-y-sesion.drawio)) y [01-notas-diagramas-actividades.md](./01-notas-diagramas-actividades.md)
- [x] Plantillas extendidas de casos de uso (4): [02-plantillas-casos-de-uso.md](./02-plantillas-casos-de-uso.md)
- [x] Modelo de dominio: [03-modelo-dominio.svg](./03-modelo-dominio.svg) ([.drawio](./03-modelo-dominio.drawio)) y [03-modelo-dominio-detalle.md](./03-modelo-dominio-detalle.md)
- [x] Modelo entidad-relación: [04-modelo-entidad-relacion.svg](./04-modelo-entidad-relacion.svg) ([.drawio](./04-modelo-entidad-relacion.drawio)) y [04-modelo-entidad-relacion-detalle.md](./04-modelo-entidad-relacion-detalle.md)
- [x] Prototipo inicial (4 pantallas SVG rotuladas por CU): [05-prototipo-inicial/README.md](./05-prototipo-inicial/README.md)
- [x] Lista de chequeo diligenciada (18 criterios, 2 pasadas): [06-lista-chequeo-verificacion.md](./06-lista-chequeo-verificacion.md)
- [x] Registro de ajustes y segunda verificación: [07-registro-ajustes.md](./07-registro-ajustes.md)
- [x] Informe de análisis: [08-informe-analisis.md](./08-informe-analisis.md)
- [x] Matriz de trazabilidad (`100/100 RF`): [09-matriz-trazabilidad.md](./09-matriz-trazabilidad.md)

## 6. Declaración de autoría

- [x] Declaro que el ajuste y lo construido nuevo en esta carpeta es **mi trabajo individual**.
- [x] Declaro que lo que tomé de mi equipo o de otra fuente está identificado en la sección 2.
- [x] Entiendo que el sábado 28 de noviembre de 2026 el instructor me hará **3 preguntas orales** sobre mis productos (una del producto 1, una del producto 2 y una tercera a su elección) y que, si respondo bien menos de 2, el producto sobre el que fallé queda con tope de 50.

Firma (usuario de GitHub y fecha): `@Stivenn-lgtm` — `2026-11-28`

## 7. Uso de inteligencia artificial

| Herramienta | Para qué la usé | Qué verifiqué o corregí yo |
|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo en redacción de plantillas sin detalles técnicos, verificación cruzada contra `SRS-SAB-001` v2.3 y generación de diagramas `.drawio`/`.svg` y pantallas SVG. | Verifiqué todas las reglas de negocio (`RN-001..029`), la ausencia de métodos/FK en dominio, las cardinalidades del MER y la coherencia de las 4 pantallas con el proyecto real para sustentarlo oralmente. |

## 8. Autocontrol antes del push

- [x] Hice commits propios en al menos 2 días distintos entre la publicación de la guía (sábado 21 de noviembre de 2026) y la entrega (`2026-11-27`: `62b310f`, `587f941`; `2026-11-28`: `76082c5`, `2d86f43`).
- [x] No subí el marco documental del instructor, plantillas sin diligenciar ni archivos de otras personas.
- [x] Hice `push` y comprobé en GitHub que la carpeta está publicada.
