# README de entrega · Guía 1 · Modelo conceptual (Producto 1)

Ruta de entrega en mi fork: `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-sab/`  
Fecha límite: **sábado 28 de noviembre de 2026 a las 6:00 a. m.**

## 1. Datos de la entrega

- **Producto:** P1 — Plan de análisis y casos de uso
- **Usuario de GitHub del autor:** `@Stivenn-lgtm`
- **Caso de estudio:** Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3)
- **Trabajo en equipo del año:** Sí — Equipo SAB (Ficha `3413974`)

## 2. Qué reutilicé

| Artefacto | Ruta original en mi fork (semana) | ¿Lo hice solo o en equipo? |
|---|---|---|
| Levantamiento base de requisitos SAB | `03-execute/16-week/02-optional-activity/Asistencia de ambiente 3413974 KEAS.txt` y `SRS-SAB-001` v2.3 del equipo | En equipo |
| Hoja de ruta de módulos y entregas | `03-execute/17-week/02-optional-activity/Hoja_de_Ruta_Sistema_Toma_de_Asistencias (2).md` | En equipo |
| Diagramas base de casos de uso | `03-execute/15-week/02-optional-activity/` y `03-execute/16-week/02-optional-activity/` | En equipo |

## 3. Qué ajusté

| # | Artefacto | Qué cambié y por qué | Enlace al commit |
|---|---|---|---|
| 1 | `00-insumo-srs-sab.md` y `03-matriz-requisito-caso-de-uso.md` | Actualicé el insumo base y la matriz de trazabilidad de `54 RF` (v1.1) a los **`100 RF` (`RF-SAB-001..100`)**, **`40 RNF`** separados y **`29 RN`** de `SRS-SAB-001` v2.3, garantizando cobertura 100 % (mejora `C3` de `Rubricas_G1.md`). | [`0550ee1`](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/0550ee1) |
| 2 | `04-diagrama-casos-de-uso.drawio` / `.svg` y `04-especificacion-relaciones-cu.md` | Corregí los actores a los **3 roles reales** (`Aprendiz`, `Instructor`, `Superadmin` heredando de `Usuario`), eliminé el actor ficticio de lector USB de huella y agregué los 3 actores secundarios reales (`Servicio de Cotejo Facial`, `Autenticador WebAuthn`, `Servidor SMTP / Reloj NTP`) con relaciones `«include»`/`«extend»` sin ciclos (mejora `C4`). | [`0550ee1`](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/0550ee1) |
| 3 | `01-caracterizacion-y-metodologia.md` y `02-plan-actividades-analisis.md` | Ajusté los 4 aspectos de caracterización a los puntos abiertos reales del piloto v2.3 (código manual `60 s`, ventana `60 s`, proveedor facial por aprobar) y actualicé las 8 actividades del plan de análisis (mejora `C1` y `C2`). | [`821efe6`](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/821efe6) y [`0550ee1`](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/0550ee1) |

## 4. Qué construí nuevo

- Caracterización formal del proyecto SAB en 4 aspectos y cuadro comparativo de 4 metodologías (Cascada, RUP, XP y Scrum) con selección justificada de Scrum.
- Plan priorizado de 8 actividades de análisis con dependencias, duración, entregables y criterios de cierre.
- Matriz completa `100 RF ↔ 30 CU` (7 módulos) con separación explícita de los `40 RNF`.
- Especificación escrita de frontera, actores y justificación de cada `«include»`, `«extend»` y generalización.

## 5. Artefactos entregados

**Producto 1**

- [x] Caracterización de la solución: [01-caracterizacion-y-metodologia.md](./01-caracterizacion-y-metodologia.md)
- [x] Comparación de metodologías y selección justificada: [01-caracterizacion-y-metodologia.md](./01-caracterizacion-y-metodologia.md)
- [x] Plan de actividades, cronograma y entregables: [02-plan-actividades-analisis.md](./02-plan-actividades-analisis.md)
- [x] Diagrama de casos de uso (fuente editable): [04-diagrama-casos-de-uso.drawio](./04-diagrama-casos-de-uso.drawio)
- [x] Diagrama de casos de uso (imagen): [04-diagrama-casos-de-uso.svg](./04-diagrama-casos-de-uso.svg) · Especificación: [04-especificacion-relaciones-cu.md](./04-especificacion-relaciones-cu.md)
- [x] Matriz requisito → caso de uso (`100/100 RF` + `40 RNF` separados): [03-matriz-requisito-caso-de-uso.md](./03-matriz-requisito-caso-de-uso.md)
- [x] Insumo base consolidado (`SRS-SAB-001` v2.3): [00-insumo-srs-sab.md](./00-insumo-srs-sab.md)

## 6. Declaración de autoría

- [x] Declaro que el ajuste y lo construido nuevo en esta carpeta es **mi trabajo individual**.
- [x] Declaro que lo que tomé de mi equipo o de otra fuente está identificado en la sección 2.
- [x] Entiendo que el sábado 28 de noviembre de 2026 el instructor me hará **3 preguntas orales** sobre mis productos (una del producto 1, una del producto 2 y una tercera a su elección) y que, si respondo bien menos de 2, el producto sobre el que fallé queda con tope de 50.

Firma (usuario de GitHub y fecha): `@Stivenn-lgtm` — `2026-11-28`

## 7. Uso de inteligencia artificial

| Herramienta | Para qué la usé | Qué verifiqué o corregí yo |
|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo en revisión cruzada entre `SRS-SAB-001` v1.1 y v2.3, redacción estructurada de la matriz `100 RF` y generación del diagrama `.drawio`/`.svg`. | Comprobé que los `100 RF`, `40 RNF`, `29 RN`, `3` roles reales (`Aprendiz`, `Instructor`, `Superadmin`) y exclusiones coincidan exactamente con `SRS-SAB-001` v2.3 y comprendo cada decisión para la verificación oral. |

## 8. Autocontrol antes del push

- [x] Hice commits propios en al menos 2 días distintos entre la publicación de la guía (sábado 21 de noviembre de 2026) y la entrega (`2026-11-27`: `821efe6`, `587f941`; `2026-11-28`: `c4077b2`, `0550ee1`).
- [x] No subí el marco documental del instructor, plantillas sin diligenciar ni archivos de otras personas.
- [x] Hice `push` y comprobé en GitHub que la carpeta está publicada.
