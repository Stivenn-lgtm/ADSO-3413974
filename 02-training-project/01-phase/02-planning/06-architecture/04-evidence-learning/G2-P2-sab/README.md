# README de entrega · Guía 2: Diseño de la solución (Producto 2)

## 1. Datos de la entrega

| Campo | Valor |
|---|---|
| Producto | P2 (modelo de datos y verificación) |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Caso elegido (nombre del proyecto) | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Enlace al informe de análisis o SRS del caso (ruta en tu fork) | `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-sab/00-insumo-srs-sab.md` y `G1-P2-sab/08-informe-analisis.md` |
| Cuenta de GitHub con la que haces los commits | `@Stivenn-lgtm` |

## 2. Origen del insumo y trabajo en equipo

| Pregunta | Respuesta |
|---|---|
| ¿El SRS / informe de análisis lo elaboró un equipo? ¿Cuántas personas? | Sí, el documento `SRS-SAB-001` v2.3 lo elaboró el Equipo SAB (`3` aprendices de la ficha `3413974`). |
| ¿Qué parte del SRS es tuya? | Participé en la definición de reglas de asistencia, horarios, excusas y seguridad; para este producto individual diseñé y validé el modelo de datos completo de los `7` módulos (`100 RF`). |
| ¿Los artefactos de esta entrega los hiciste tú solo? | Sí — la transformación a 3FN (`21` tablas), la normalización paso a paso, el diccionario, el script SQL ejecutado en SQLite `3.54.1`, las políticas CIA y la lista de chequeo son individuales. |
| ¿Otro aprendiz usó o te compartió archivos de esta entrega? | No; únicamente compartimos el `SRS-SAB-001` v2.3 base del equipo. |

## 3. Qué reutilicé, qué ajusté y qué hice nuevo

| Artefacto | Archivo en esta carpeta | Origen (ruta en mi fork o «nuevo») | Qué ajusté o agregué |
|---|---|---|---|
| B1 · Modelo conceptual ajustado | [01-modelo-conceptual-ajustado.md](./01-modelo-conceptual-ajustado.md) | `G1-P2-sab/04-modelo-entidad-relacion.drawio` | Ajusté las `21` entidades de v2.3 al motor relacional PostgreSQL 16 justificando integridad ACID, unicidad bajo concurrencia (`RNF-SAB-025`) y consultas de cruces horarios. |
| B2 · Modelo lógico relacional | [02-modelo-logico-relacional.md](./02-modelo-logico-relacional.md), [02-modelo-logico-relacional.drawio](./02-modelo-logico-relacional.drawio), [02-modelo-logico-relacional.svg](./02-modelo-logico-relacional.svg) | Nuevo (transformado desde B1) | Apliqué `8` reglas formales de transformación (`1:N`, `N:M → ficha_instructor`, `1:1 → UNIQUE`, entidad débil `codigo_temporal ON DELETE CASCADE`, `RESTRICT` para historial) y generé el diagrama lógico de `21` tablas. |
| B3 · Normalización `0FN → 3FN` | [03-normalizacion-0fn-a-3fn.md](./03-normalizacion-0fn-a-3fn.md) | Nuevo | Documenté paso a paso 2 tablas propias de SAB v2.3 (`asistencia_sesion_raw` con llave compuesta y `programacion_horario_raw` con 5 dependencias transitivas) escribiendo todas las dependencias funcionales. |
| B4 · Diccionario de datos | [04-diccionario-de-datos.md](./04-diccionario-de-datos.md) | Nuevo | Documenté el `100 %` de columnas de las `21` tablas en `snake_case`, con tipo, tamaño, restricciones y dominio 100 % idénticos al script SQL. |
| B5 · Script SQL y evidencia real | [05-script-creacion-sab.sql](./05-script-creacion-sab.sql) y [05-evidencia-ejecucion-sql.txt](./05-evidencia-ejecucion-sql.txt) | Nuevo | Creé el script DDL de `21` tablas y `8` índices y lo **ejecuté realmente en SQLite `3.54.1`** verificando `integrity_check: ok` y `4` pruebas negativas (`UNIQUE`, `CHECK` manual, `CHECK` horario y `ON DELETE RESTRICT`). |
| B6 · Políticas de seguridad CIA y roles | [06-politicas-seguridad-y-roles.md](./06-politicas-seguridad-y-roles.md) | Nuevo | Definí `9` políticas CIA concretas (Argon2id+sal, TLS 1.3, sin imágenes en logs `RN-022`, respaldos con prueba de restauración, Ley 1581) y matriz de los `3` roles reales × `21` tablas. |
| B7 · Lista de chequeo y hallazgos | [07-lista-chequeo-diseno-y-hallazgos.md](./07-lista-chequeo-diseno-y-hallazgos.md) | Nuevo | Apliqué `24` criterios medibles con severidad sobre P1 y P2 y registré `5` hallazgos reales corregidos al migrar de v1.1 a v2.3. |

**Qué reutilicé (resumen):** Partí del MER de `G1-P2-sab` y del `SRS-SAB-001` v2.3 para mantener consistencia total de entidades, reglas de negocio y nomenclatura sin duplicar trabajo del análisis.

**Qué ajusté para llevarlo al estándar de la rúbrica (resumen):** Amplié el esquema inicial de `14` tablas (v1.1) a **`21` tablas en `3FN`** para cubrir horarios sin cruces, ambientes, jornadas, competencias, novedades, notificaciones y consentimiento biométrico; corregí los roles a los `3` reales y agregué `clave_idempotencia`, `valor_anterior` y `correlacion_id`.

**Qué hice completamente nuevo (resumen):** Elaboré desde cero la evidencia formal de normalización `0FN → 3FN` con dependencias funcionales, el diccionario de datos de 21 tablas, el script DDL ejecutado con 4 pruebas negativas en SQLite `3.54.1`, las 9 políticas CIA, la matriz 3 roles × 21 tablas y la lista de chequeo de 24 criterios.

## 4. Autoverificación de mínimos

**P2:**
- [x] B1 Modelo conceptual: ≥ 6 entidades (`21` entidades), cardinalidades, ≥ 1 N:M (`ficha_instructor`) y ≥ 1 1:N
- [x] B2 Modelo lógico: ≥ 8 tablas (`21` tablas) con PK/FK y cuadro de reglas de transformación (`8` reglas)
- [x] B3 Normalización: ≥ 2 tablas de 0FN a 3FN con dependencias funcionales (una con llave compuesta y una con dependencia transitiva)
- [x] B4 Diccionario de datos completo (`100 %` columnas, idéntico al script SQL)
- [x] B5 Script SQL ejecutado sin errores (evidencia real adjunta en SQLite `3.54.1`) y `ON DELETE` en ≥ 3 FK (`CASCADE` y `RESTRICT`)
- [x] B6 ≥ 6 políticas de seguridad (`9` políticas CIA con hash+sal Argon2id y TLS) y matriz de ≥ 3 roles (`Aprendiz`, `Instructor`, `Superadmin` × `21` tablas)
- [x] B7 Lista de chequeo de ≥ 20 criterios (`24` criterios), diligenciada sobre P1 y P2, con evidencia y `5` hallazgos corregidos

## 5. Historial de commits

| Día | Qué avancé (mensaje del commit) |
|---|---|
| `2026-11-27` | `53456db` — `feat(G2-P2): modelo logico 3FN, normalizacion, diccionario, script SQL ejecutado, seguridad y lista chequeo SAB` · `587f941` — enlace de hashes en README |
| `2026-11-28` | `5260828` — cierre de verificación Día 2 · `9580d81` — `refactor(G2-P2): ampliar modelo 3FN a 21 tablas, ejecutar SQL SQLite 3.54 y actualizar seguridad v2.3` |

## 6. Uso de inteligencia artificial (declaración obligatoria)

| Herramienta | Para qué la usé | Qué verifiqué o cambié después |
|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo en redacción de la normalización, sincronización de columnas entre diccionario y DDL, diagrama lógico `.drawio`/`.svg` y políticas CIA. | Ejecuté el script `05-script-creacion-sab.sql` directamente en SQLite `3.54.1` comprobando `21` tablas, `8` índices, `integrity_check: ok` y `4` pruebas negativas de `UNIQUE`, `CHECK` y `ON DELETE RESTRICT`, y revisé cada tabla para sustentarla oralmente. |

## 7. Enlaces

- Informe de análisis / SRS del caso: `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-sab/08-informe-analisis.md`
- Carpeta de esta entrega en GitHub: https://github.com/Stivenn-lgtm/ADSO-3413974/tree/main/02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-sab
- Evidencia de ejecución SQL: [05-evidencia-ejecucion-sql.txt](./05-evidencia-ejecucion-sql.txt)

## 8. Declaración de autoría

Declaro que los artefactos de esta carpeta son de mi autoría, que lo que reutilicé de mi trabajo del año o de otras fuentes está indicado en la sección 3, que no entregué como propio material del instructor ni de otros aprendices, y que puedo explicar cada artefacto en la verificación oral.

Usuario de GitHub: `@Stivenn-lgtm`  Fecha: `2026-11-28`
