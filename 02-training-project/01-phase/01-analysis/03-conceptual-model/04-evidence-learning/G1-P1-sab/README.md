# Entrega Guía 1 · Producto 1: Plan de análisis y casos de uso (SAB)

## 1. Datos de la entrega

- **Producto:** P1 — Plan de análisis y casos de uso
- **Usuario de GitHub del autor:** `@Stivenn-lgtm`
- **Caso de estudio:** Sistema de Asistencia Biométrica (SAB) — Ficha 3413974
- **Trabajo en equipo del año:** Sí — Equipo SAB (3 integrantes de la ficha 3413974 para el levantamiento del SRS base `SRS-SAB-001` v1.1; el ajuste, la selección de metodología, el plan de análisis, la matriz RF→CU y el diagrama de casos de uso de esta entrega son trabajo individual).

## 2. Qué reutilicé

| Artefacto | Ruta original en mi fork (semana) | ¿Lo hice solo o en equipo? |
|---|---|---|
| Requisitos y casos de uso preliminares de asistencia con QR | `03-execute/16-week/02-optional-activity/Asistencia de ambiente 3413974 KEAS.txt` (semana 16) | En equipo (Equipo SAB) |
| Hoja de ruta en 7 fases del Sistema de Toma de Asistencias | `03-execute/17-week/02-optional-activity/Hoja_de_Ruta_Sistema_Toma_de_Asistencias (2).md` (semana 17) | En equipo (Equipo SAB) |
| Especificación de Requisitos de Software (`SRS-SAB-001` v1.1, consolidada como insumo trazable en `00-insumo-srs-sab.md`) | Consolidación del SRS del equipo de octubre 2026 (`00-insumo-srs-sab.md`) | En equipo (Equipo SAB) |

## 3. Qué ajusté

| # | Artefacto | Qué cambié y por qué | Enlace al commit |
|---|---|---|---|
| 1 | Plan de actividades de análisis | Transformé la Hoja de Ruta genérica de semana 17 en un plan iterativo Scrum de 8 actividades priorizadas con responsable, fechas y entregables verificables (mejora C2). | `[821efe6](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/821efe60d8dd13f6249a9bc971597928dcaf9841)` |
| 2 | Matriz RF → CU | Amplié los 12 RF preliminares de semana 16 hasta los 54 RF de `SRS-SAB-001` v1.1 (100 % cobertura) y separé explícitamente los 24 RNF como restricciones transversales (mejora C3). | `[821efe6](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/821efe60d8dd13f6249a9bc971597928dcaf9841)` |
| 3 | Diagrama de casos de uso UML | Evolucioné el listado de 11 CU solo-QR de semana 16 hacia 15 CU UML 2.5 con frontera del sistema, generalización de actores, actor secundario (`Servicio biométrico`), `«include»` (`CU-08`, `CU-09`) y `«extend»` (`CU-10`, `CU-11`) justificados y sin CRUD fragmentado (mejora C4). | `[821efe6](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/821efe60d8dd13f6249a9bc971597928dcaf9841) *(ajuste Día 2 pendiente antes 6:00 a. m.)*` |

## 4. Qué construí nuevo

- Caracterización formal de SAB en los 4 aspectos exigidos (tipo, tamaño de equipo, estabilidad de requisitos, disponibilidad del cliente).
- Matriz comparativa de las 4 metodologías (RUP, Scrum, XP y RAD) contra las características de SAB y selección justificada de Scrum.
- Especificación y justificación en una línea de cada relación UML (`«include»`, `«extend»` y generalización) y archivos `.drawio` + `.svg`.

## 5. Artefactos entregados

**Producto 1**

- [x] Insumo de referencia SRS anonimizado: [00-insumo-srs-sab.md](./00-insumo-srs-sab.md)
- [x] Caracterización de la solución: [01-caracterizacion-y-metodologia.md](./01-caracterizacion-y-metodologia.md)
- [x] Comparación de metodologías y selección justificada: [01-caracterizacion-y-metodologia.md](./01-caracterizacion-y-metodologia.md)
- [x] Plan de actividades, cronograma y entregables: [02-plan-actividades-analisis.md](./02-plan-actividades-analisis.md)
- [x] Diagrama de casos de uso (fuente editable): [04-diagrama-casos-de-uso.drawio](./04-diagrama-casos-de-uso.drawio)
- [x] Diagrama de casos de uso (imagen): [04-diagrama-casos-de-uso.svg](./04-diagrama-casos-de-uso.svg)
- [x] Justificación de relaciones UML: [04-especificacion-relaciones-cu.md](./04-especificacion-relaciones-cu.md)
- [x] Matriz requisito → caso de uso: [03-matriz-requisito-caso-de-uso.md](./03-matriz-requisito-caso-de-uso.md)

## 6. Declaración de autoría

- [x] Declaro que el ajuste y lo construido nuevo en esta carpeta es **mi trabajo individual**.
- [x] Declaro que lo que tomé de mi equipo o de otra fuente está identificado en la sección 2.
- [x] Entiendo que el sábado 28 de noviembre de 2026 el instructor me hará **3 preguntas orales** sobre mis productos (una del producto 1, una del producto 2 y una tercera a su elección) y que, si respondo bien menos de 2, el producto sobre el que fallé queda con tope de 50.

Firma (usuario de GitHub y fecha): `@Stivenn-lgtm` · `2026-11-27`

## 7. Uso de inteligencia artificial

| Herramienta | Para qué la usé | Qué verifiqué o corregí yo |
|---|---|---|
| Asistente IA (Antigravity / Gemini) | Estructurar tablas de comparación metodológica, generar el código fuente `.drawio`/`.svg` del diagrama UML y verificar cobertura contra la rúbrica `Rubricas_G1.md`. | Verifiqué correspondencia de los 54 RF y 24 RNF contra `SRS-SAB-001` v1.1, revisé la dirección de todas las flechas `«include»`/`«extend»`, eliminé datos personales y validé que cada decisión sea explicable en la sustentación oral. |

## 8. Autocontrol antes del push

- [ ] Hice commits propios en al menos 2 días distintos entre la publicación de la guía (sábado 21 de noviembre de 2026) y la entrega *(Planificado: Día 1 = 2026-11-27, Día 2 = 2026-11-28 antes de 6:00 a. m.)*.
- [x] No subí el marco documental del instructor, plantillas sin diligenciar ni archivos de otras personas.
- [ ] Hice `push` y comprobé en GitHub que la carpeta está publicada.



---

### Revisión Final de Consistencia — Día 2 (2026-11-28)
- Verificada la coherencia cruzada completa entre G1-P1-sab, G1-P2-sab, G2-P1-sab y G2-P2-sab (54 RF, 24 RNF, 12 RN, 14 tablas 3FN, patrones Strategy/Facade y cero datos personales reales).
- Confirmada visualización de diagramas .svg, fuentes .drawio y evidencia SQL en la rama main del fork @Stivenn-lgtm/ADSO-3413974 antes del cierre oficial (sábado 28 de noviembre de 2026, 6:00 a. m.).
