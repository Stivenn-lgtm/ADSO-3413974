# G3 · Propuesta técnica · README de entrega (Producto 1: Especificaciones técnicas)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | P1 — Especificaciones técnicas |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Variante del escenario asignada (A, B, C o D) | **Variante B** (`120` usuarios totales, `30` concurrentes pico, `2` sedes, `99,5 %` disponibilidad mensual, tope Año 1 `$70.000.000 COP`, IVA `19 %`, TRM `$4.000/USD`) |
| Caso de estudio | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Fecha de última actualización | 2026-11-27 |
| Plazo de entrega | Sábado 5 de diciembre de 2026, 6:00 a. m. |

## 2. Qué reutilicé y qué corregí frente al trabajo base

| Artefacto | Origen reutilizado | Ajustes realizados con base en `SRS-SAB-001` v2.3 |
|---|---|---|
| A1 y A2 (Formato y 4 Fichas técnicas) | Formato de 14 campos y fichas anteriores | Eliminé la ficha de lectores USB de huella (`v1.1`) y la reemplacé por **Cámaras Web Full HD USB UVC (`FT-SAB-HW-01`)** para estaciones de aula + **VPS y servicio API facial (`FT-SAB-SW-02`)**, manteniendo `7` características medibles sin marcas por ficha. |
| A3 (Referente técnico) | Tabla legal anterior | Incorporé **W3C WebAuthn Level 2**, **WCAG 2.1 AA** y el **Decreto 1377 de 2013 / Decreto 1074 de 2015** junto con Ley 1581, Ley 23, Decisión Andina 351, ISO 25010/29148 y Ley 1273, separando las `29` reglas internas `RN-001..029`. |
| A4 (Licencias y dependencias) | Tabla previa de licencias | Agregué el dimensionamiento del **servicio API de cotejo facial** (`$720.000/año`) y las dependencias `py_webauthn` y `@simplewebauthn/browser` (todas permisivas, cero GPL/AGPL). |
| A5 y A6 (Condiciones técnicas y económicas) | Parámetros y libro Excel previos | Actualicé el esfuerzo PERT a los `10` bloques reales de `SRS v2.3` (`592` h), cambié hardware a cámaras+estaciones y recalculé el libro Excel con fórmulas vivas a 12 y 36 meses dentro del tope `$70.000.000`. |

## 3. Enlaces a los entregables

- [x] A1. Formato de ficha técnica (14 campos): [01-formato-ficha-tecnica.md](./01-formato-ficha-tecnica.md)
- [x] A2. Fichas técnicas diligenciadas (4 fichas · 7 características medibles c/u): [02-fichas-tecnicas-diligenciadas.md](./02-fichas-tecnicas-diligenciadas.md)
- [x] A3. Referente técnico (6 referentes con enlace oficial y fecha): [03-referente-tecnico-normatividad.md](./03-referente-tecnico-normatividad.md)
- [x] A4. Dimensionamiento de licencias (`8` componentes, `8` dependencias y licencia propia): [04-dimensionamiento-licencias.md](./04-dimensionamiento-licencias.md)
- [x] A5. Estimación de condiciones técnicas (`7` parámetros): [05-condiciones-tecnicas.md](./05-condiciones-tecnicas.md)
- [x] A6. Estimación preliminar económica (Excel con fórmulas vivas + resumen): [06-estimacion-economica-preliminar.xlsx](./06-estimacion-economica-preliminar.xlsx) · [06-resumen-condiciones-economicas.md](./06-resumen-condiciones-economicas.md)

## 4. Autoevaluación de mínimos

| Mínimo | Mi conteo |
|---|---|
| Fichas diligenciadas / características medibles por ficha | `4` / `7` por ficha (sin marcas) |
| Referentes técnicos (≥ 4) / incluyen Ley 1581, Ley 23, Dec. 351 y estándar | `6` / `sí` (verificados `2026-11-27`) |
| Componentes de licencias / dependencias inventariadas | `8` / `8` (con decisión de licencia propia) |
| Hojas de cálculo con fórmulas vivas | `sí` |

## 5. Uso de herramientas de IA y declaración de autoría

| Herramienta | Para qué se usó | Parte apoyada | Cómo se verificó |
|---|---|---|---|
| Asistente IA (Antigravity / Gemini) | Adaptar fichas técnicas, licencias WebAuthn/facial y fórmulas PERT del libro `.xlsx` a `SRS-SAB-001` v2.3. | A1–A6 | Verifiqué cada cálculo, cada fórmula Excel y la coherencia con Variante B (`$70M` tope) y `SRS-SAB-001` v2.3. |

Declaro que este producto refleja el proyecto formativo real SAB (Ficha `3413974`), puedo sustentar cada cifra y norma oralmente y no incluí datos personales reales.  
Usuario de GitHub: `@Stivenn-lgtm` · Fecha: `2026-11-27`
