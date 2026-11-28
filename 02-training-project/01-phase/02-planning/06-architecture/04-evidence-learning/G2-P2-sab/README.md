# README de entrega · Guía 2 · Producto 2: Modelo de datos y verificación (SAB)

## 1. Datos de la entrega

| Campo | Valor |
|---|---|
| Producto | P2 (modelo de datos y verificación) |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Caso elegido (nombre del proyecto) | Sistema de Asistencia Biométrica (SAB) |
| Enlace al informe de análisis o SRS del caso (ruta en tu fork) | `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-sab/00-insumo-srs-sab.md` y `G1-P2-sab/08-informe-analisis.md` |
| Cuenta de GitHub con la que haces los commits | `@Stivenn-lgtm` |

## 2. Origen del insumo y trabajo en equipo

| Pregunta | Respuesta |
|---|---|
| ¿El SRS / informe de análisis lo elaboró un equipo? ¿Cuántas personas? | Sí — Equipo SAB (3 integrantes de la ficha 3413974 para el SRS v1.1 base). |
| ¿Qué parte del SRS es tuya? | Participación en definición de requisitos, reglas de negocio y prototipo de semana 17; el modelo de datos 3FN, el script SQL ejecutado, las políticas de seguridad y la lista de chequeo de esta entrega son 100 % individuales. |
| ¿Los artefactos de esta entrega los hiciste tú solo? | Sí — autoría individual. |
| ¿Otro aprendiz usó o te compartió archivos de esta entrega? | No. |

## 3. Qué reutilicé, qué ajusté y qué hice nuevo

| Artefacto | Archivo en esta carpeta | Origen (ruta en mi fork o «nuevo») | Qué ajusté o agregué |
|---|---|---|---|
| B1 Modelo conceptual ajustado | [01-modelo-conceptual-ajustado.md](./01-modelo-conceptual-ajustado.md) | Reutilizado y ajustado desde `G1-P2-sab/04-modelo-entidad-relacion.drawio` | Extraje la entidad `PROGRAMA_FORMACION` para eliminar dependencia transitiva 3FN, definí políticas `ON DELETE` y justifiqué el motor relacional PostgreSQL 16. |
| B2 Modelo lógico relacional | [02-modelo-logico-relacional.md](./02-modelo-logico-relacional.md) · [drawio](./02-modelo-logico-relacional.drawio) · [SVG](./02-modelo-logico-relacional.svg) | Nuevo (transformado desde B1) | Construí 14 tablas en 3FN con PK/FK/UK, tabla intermedia `ficha_instructor` (N:M), entidad débil `token_qr` y cuadro de 8 reglas de transformación. |
| B3 Evidencia de normalización | [03-normalizacion-0fn-a-3fn.md](./03-normalizacion-0fn-a-3fn.md) | Nuevo | Normalicé paso a paso 0FN→1FN→2FN→3FN dos tablas propias de SAB (una con llave compuesta y otra con dependencias transitivas) escribiendo todas las DF. |
| B4 Diccionario de datos | [04-diccionario-de-datos.md](./04-diccionario-de-datos.md) | Nuevo | Documenté el 100 % de las 14 tablas y sus columnas con estándar `snake_case`, tipos, tamaños, restricciones y dominios. |
| B5 Script SQL + Evidencia de ejecución | [05-script-creacion-sab.sql](./05-script-creacion-sab.sql) · [Log](./05-evidencia-ejecucion-sql.txt) | Nuevo | Script ANSI SQL (PostgreSQL 16 / SQLite 3) con 14 tablas, 22 FK con `ON DELETE`, 15+ `CHECK`, índices y evidencia real de ejecución sin errores. |
| B6 Políticas de seguridad y roles | [06-politicas-seguridad-y-roles.md](./06-politicas-seguridad-y-roles.md) | Nuevo (desde `RNF-BIO-001..006`, `010`, `020..023`) | 9 políticas concretas (3 CIA c/u), contraseñas con Argon2id+sal, TLS 1.3, respaldos+restauración mensual, Ley 1581 y matriz de 4 roles × 14 tablas. |
| B7 Lista de chequeo P1 y P2 | [07-lista-chequeo-diseno-y-hallazgos.md](./07-lista-chequeo-diseno-y-hallazgos.md) | Nuevo | 24 criterios medibles agrupados por artefacto con severidad, aplicados sobre G2-P1 y G2-P2, con 4 hallazgos detectados y corregidos. |

**Qué reutilicé (resumen):** Reutilicé el MER de G1-P2 y las especificaciones de seguridad/privacidad de `SRS-SAB-001` v1.1 (sin copiar material del instructor como semana 20 `ejemplo/` ni `design-software`).

**Qué ajusté para llevarlo al estándar de la rúbrica (resumen):** Normalicé la dependencia transitiva de `programa_formacion`, añadí `ON DELETE CASCADE` a `token_qr` y `ON DELETE RESTRICT` a tablas históricas, y precisé el almacenamiento de contraseñas con hash Argon2id + sal en lugar de cifrado.

**Qué hice completamente nuevo (resumen):** El modelo lógico relacional de 14 tablas, la demostración 0FN→3FN de 2 tablas con dependencias funcionales, el diccionario completo, el script SQL ejecutado con log real, las 9 políticas CIA + matriz de 4 roles y la lista de chequeo de 24 criterios sobre P1 y P2.

## 4. Autoverificación de mínimos

**Producto 2 (P2):**
- [x] B1 Modelo conceptual: ≥ 6 entidades (14), cardinalidades mín/máx, N:M (`FICHA_INSTRUCTOR`) y 1:N
- [x] B2 Modelo lógico: ≥ 8 tablas (14) con PK/FK y cuadro de reglas de transformación
- [x] B3 Normalización: ≥ 2 tablas de 0FN a 3FN con dependencias funcionales (una con llave compuesta y una con dependencia transitiva)
- [x] B4 Diccionario de datos completo (100 % de tablas y columnas, idéntico a B2 y B5)
- [x] B5 Script SQL ejecutado sin errores (evidencia real adjunta en `05-evidencia-ejecucion-sql.txt`), `ON DELETE` en 22 FK (≥ 3) y 15+ `CHECK` (≥ 3)
- [x] B6 ≥ 6 políticas de seguridad (9: 3 por principio, con Argon2id hash+sal y TLS 1.3) y matriz de ≥ 3 roles (4 roles × 14 tablas) + Ley 1581
- [x] B7 Lista de chequeo de ≥ 20 criterios (24), diligenciada sobre P1 y P2 con severidad, evidencia y 4 hallazgos corregidos

## 5. Historial de commits

| Día | Qué avancé (mensaje del commit) |
|---|---|
| `2026-11-27` (Día 1) | `[53456db](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/53456dbe574c49b0b4ca57a7c8ada1b5c12a3a80) — B1–B7 completos: modelo 3FN, normalización, diccionario, SQL validado en SQLite, seguridad CIA y checklist` |
| `2026-11-28` (Día 2, antes 6:00 a. m.) | `[pendiente de push aprobado: aplicación lista de chequeo B7, 4 hallazgos corregidos y enlaces finales]` |

## 6. Uso de inteligencia artificial (declaración obligatoria)

| Herramienta | Para qué la usé | Qué verifiqué o cambié después |
|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo en redacción del diccionario de datos, script SQL DDL, diagramación `.drawio`/`.svg` y revisión de consistencia contra `Rubricas_G2.md`. | Ejecuté realmente el script SQL en motor relacional verificando 0 errores y pruebas de `FK`/`UNIQUE`/`CHECK`, comprobé consistencia 1-a-1 entre B2, B4 y B5 y verifiqué las dependencias funcionales de 2FN y 3FN. |

## 7. Enlaces

- Informe de análisis / SRS del caso: `../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-sab/08-informe-analisis.md`
- Carpeta de esta entrega en GitHub: `https://github.com/Stivenn-lgtm/ADSO-3413974/tree/main/02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-sab`
- Producto complementario (Artefactos de diseño): `../G2-P1-sab/README.md`

## 8. Declaración de autoría

Declaro que los artefactos de esta carpeta son de mi autoría, que lo que reutilicé de mi trabajo del año o de otras fuentes está indicado en la sección 3, que no entregué como propio material del instructor ni de otros aprendices, y que puedo explicar cada artefacto en la verificación oral.

Usuario de GitHub: `@Stivenn-lgtm`  Fecha: `2026-11-27`


---

### Revisión Final de Consistencia — Día 2 (2026-11-28)
- Verificada la coherencia cruzada completa entre G1-P1-sab, G1-P2-sab, G2-P1-sab y G2-P2-sab (54 RF, 24 RNF, 12 RN, 14 tablas 3FN, patrones Strategy/Facade y cero datos personales reales).
- Confirmada visualización de diagramas .svg, fuentes .drawio y evidencia SQL en la rama main del fork @Stivenn-lgtm/ADSO-3413974 antes del cierre oficial (sábado 28 de noviembre de 2026, 6:00 a. m.).
