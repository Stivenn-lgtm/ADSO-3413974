# Entrega Guía 1 · Producto 2: Modelo de análisis y verificación (SAB)

## 1. Datos de la entrega

- **Producto:** P2 — Modelo de análisis y verificación
- **Usuario de GitHub del autor:** `@Stivenn-lgtm`
- **Caso de estudio:** Sistema de Asistencia Biométrica (SAB) — Ficha 3413974
- **Trabajo en equipo del año:** Sí — Equipo SAB (3 integrantes para el SRS base y el sistema visual de semana 17; todos los modelos de análisis, plantillas extendidas, prototipo ajustado, lista de chequeo, registro de ajustes, informe y matriz de trazabilidad de esta carpeta son trabajo individual).

## 2. Qué reutilicé

| Artefacto | Ruta original en mi fork (semana) | ¿Lo hice solo o en equipo? |
|---|---|---|
| Flujo secuencial base y catálogo inicial de asistencia | `03-execute/16-week/02-optional-activity/Asistencia de ambiente 3413974 KEAS.txt` (semana 16) | En equipo (Equipo SAB) |
| Prototipo visual Material Design 3 (`DESIGN.md` y pantallas base) | `03-execute/17-week/02-optional-activity/sena_asistencia. (3).zip` (semana 17) | En equipo (Equipo SAB) |
| Especificación de Requisitos `SRS-SAB-001` v1.1 (análisis de casos de uso y entidades base) | `../G1-P1-sab/00-insumo-srs-sab.md` (consolidado desde SRS octubre 2026) | En equipo (Equipo SAB) |

## 3. Qué ajusté

| # | Artefacto | Qué cambié y por qué | Enlace al commit |
|---|---|---|---|
| 1 | Prototipo inicial (mockups) | Eliminé el mapa de geolocalización GPS de semana 17 (excluido en SRS 1.5), incorporé el flujo de 2 pasos Huella+QR (15 s / 10 s / 3 intentos), agregué pantallas de contingencia/incidencias y excusas, y rotulé las 4 pantallas con su caso de uso (`H-06`, mejora C5). | `[62b310f](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/62b310f16476f2076d3e69162ef86ece97aa9022)` |
| 2 | Diagramas de actividades y plantillas extendidas | Convertí las descripciones textuales del SRS en 2 diagramas UML con calles, guardas completas y barras `«fork»`/`«join»`, y 4 plantillas extendidas sin detalles técnicos, corrigiendo la guarda de duplicidad `RN-06` (`H-01`, `H-03`, mejora C1 y C2). | `[62b310f](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/62b310f16476f2076d3e69162ef86ece97aa9022) *(verificación Día 2 pendiente antes 6:00 a. m.)*` |
| 3 | Modelo de dominio y MER | Separé el nivel conceptual (14 clases sin métodos ni FK, agregando la clase de asociación `AsignacionLiderazgo`) del MER en pata de gallo (13 entidades con `FICHA_INSTRUCTOR` N:M y `TOKEN_QR` como entidad débil) (`H-04`, `H-05`, mejora C3 y C4). | `[62b310f](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/62b310f16476f2076d3e69162ef86ece97aa9022) *(verificación Día 2 pendiente antes 6:00 a. m.)*` |

## 4. Qué construí nuevo

- 2 Diagramas de Actividades UML (`.drawio` + `.svg`) para `CU-07` y `CU-06`/`CU-11`.
- 4 Plantillas extendidas de casos de uso críticos (Anexo A) sin detalles de implementación.
- Modelo de Dominio UML (14 clases conceptuales, generalización y clase de asociación) y MER en notación Pata de Gallo (13 entidades, N:M resuelta y entidad débil).
- Lista de chequeo de 18 criterios verificables (5 de cobertura/trazabilidad) con doble verificación.
- Registro de 6 hallazgos antes/después, Informe de análisis (Anexo E) y Matriz de trazabilidad 100 % (Anexo C).

## 5. Artefactos entregados

**Producto 2**

- [x] Diagramas de actividades (2): [01a (.drawio)](./01a-actividad-registrar-asistencia.drawio) · [01a (.svg)](./01a-actividad-registrar-asistencia.svg) · [01b (.drawio)](./01b-actividad-sesion-y-contingencia.drawio) · [01b (.svg)](./01b-actividad-sesion-y-contingencia.svg) · [Notas](./01-notas-diagramas-actividades.md)
- [x] Plantillas extendidas de casos de uso (4): [02-plantillas-casos-uso.md](./02-plantillas-casos-uso.md)
- [x] Modelo de dominio: [03-modelo-dominio.drawio](./03-modelo-dominio.drawio) · [03-modelo-dominio.svg](./03-modelo-dominio.svg) · [Detalle](./03-modelo-dominio-detalle.md)
- [x] Modelo entidad-relación: [04-modelo-entidad-relacion.drawio](./04-modelo-entidad-relacion.drawio) · [04-modelo-entidad-relacion.svg](./04-modelo-entidad-relacion.svg) · [Detalle](./04-modelo-entidad-relacion-detalle.md)
- [x] Prototipo inicial (4 pantallas rotuladas): [05-prototipo-inicial/README-prototipo.md](./05-prototipo-inicial/README-prototipo.md)
- [x] Lista de chequeo diligenciada (18 criterios): [06-lista-chequeo-verificacion.md](./06-lista-chequeo-verificacion.md)
- [x] Registro de ajustes y segunda verificación (6 hallazgos): [07-registro-ajustes.md](./07-registro-ajustes.md)
- [x] Informe de análisis (Anexo E): [08-informe-analisis.md](./08-informe-analisis.md)
- [x] Matriz de trazabilidad (Anexo C, 100 % RF): [09-matriz-trazabilidad.md](./09-matriz-trazabilidad.md)

## 6. Declaración de autoría

- [x] Declaro que el ajuste y lo construido nuevo en esta carpeta es **mi trabajo individual**.
- [x] Declaro que lo que tomé de mi equipo o de otra fuente está identificado en la sección 2.
- [x] Entiendo que el sábado 28 de noviembre de 2026 el instructor me hará **3 preguntas orales** sobre mis productos (una del producto 1, una del producto 2 y una tercera a su elección) y que, si respondo bien menos de 2, el producto sobre el que fallé queda con tope de 50.

Firma (usuario de GitHub y fecha): `@Stivenn-lgtm` · `2026-11-27`

## 7. Uso de inteligencia artificial

| Herramienta | Para qué la usé | Qué verifiqué o corregí yo |
|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo en la diagramación `.drawio`/`.svg`, estructuración de las plantillas extendidas, pantallas SVG adaptadas y matriz de trazabilidad contra los 54 RF. | Contrasté cada rama de los diagramas con las plantillas y las reglas `RN-01` a `RN-12`, verifiqué ausencia de métodos/FK en el modelo de dominio, validé la entidad débil `TOKEN_QR` en el MER y eliminé datos personales reales. |

## 8. Autocontrol antes del push

- [ ] Hice commits propios en al menos 2 días distintos entre la publicación de la guía (sábado 21 de noviembre de 2026) y la entrega *(Planificado: Día 1 = 2026-11-27, Día 2 = 2026-11-28 antes de 6:00 a. m.)*.
- [x] No subí el marco documental del instructor, plantillas sin diligenciar ni archivos de otras personas.
- [ ] Hice `push` y comprobé en GitHub que la carpeta está publicada.



---

### Revisión Final de Consistencia — Día 2 (2026-11-28)
- Verificada la coherencia cruzada completa entre G1-P1-sab, G1-P2-sab, G2-P1-sab y G2-P2-sab (54 RF, 24 RNF, 12 RN, 14 tablas 3FN, patrones Strategy/Facade y cero datos personales reales).
- Confirmada visualización de diagramas .svg, fuentes .drawio y evidencia SQL en la rama main del fork @Stivenn-lgtm/ADSO-3413974 antes del cierre oficial (sábado 28 de noviembre de 2026, 6:00 a. m.).
