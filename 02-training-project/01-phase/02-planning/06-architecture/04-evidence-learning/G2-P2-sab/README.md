# G2 · Diseño de la solución · README de entrega (Producto 2)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | G2-P2 — Modelo de datos 3FN, normalización, diccionario, script SQL ejecutado, seguridad y verificación |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Proyecto formativo | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Fecha de última actualización | 2026-11-27 |
| Plazo de entrega | Sábado 28 de noviembre de 2026, 6:00 a. m. |

## 2. Qué reutilicé y qué corregí frente al trabajo previo

| Artefacto | Origen reutilizado | Correcciones aplicadas con base en `SRS-SAB-001` v2.3 |
|---|---|---|
| B1–B2 · Modelo conceptual y lógico | Esquema relacional previo de 14 tablas | Amplié a **21 tablas en 3FN** incorporando `ambiente`, `jornada`, `competencia`, `horario`, `consentimiento_biometrico`, `novedad_institucional`, `notificacion`, `codigo_temporal` (QR + manual) y `credencial_identidad` (Facial + WebAuthn). |
| B3 · Normalización `0FN → 3FN` | Evidencia de normalización previa | Actualicé los 2 casos propios reales (`asistencia_sesion_raw` con llave compuesta y `programacion_horario_raw` con 5 dependencias transitivas) escribiendo todas las dependencias funcionales. |
| B4–B5 · Diccionario y Script SQL | Diccionario y DDL previo | Sincronicé 100 % las 21 tablas y columnas, añadí `clave_idempotencia`, `valor_anterior`, `correlacion_id` y `CHECK` de cancelación/horario/adjuntos ≤ 10 MB, y **ejecuté el script real en SQLite 3.54.1** incluyendo 4 pruebas negativas de restricciones. |
| B6 · Políticas CIA y matriz de roles | Políticas CIA previas | Ajusté la matriz a los **3 roles reales** (`Aprendiz`, `Instructor`, `Superadmin`) × 21 tablas e incorporé reglas de v2.3 (sin imágenes de huella, sin fotos en logs, revocación inmediata WebAuthn y alternativa supervisada). |
| B7 · Lista de chequeo y hallazgos | Lista previa de 24 criterios | Verifiqué los 24 criterios sobre P1 y P2 y registré 5 hallazgos reales corregidos al migrar de v1.1 a v2.3. |

## 3. Entregables de esta carpeta

- [x] B1. Modelo conceptual ajustado y selección de BD: [01-modelo-conceptual-ajustado.md](./01-modelo-conceptual-ajustado.md)
- [x] B2. Modelo lógico relacional (`21` tablas 3FN): [02-modelo-logico-relacional.md](./02-modelo-logico-relacional.md) · Diagrama: [02-modelo-logico-relacional.svg](./02-modelo-logico-relacional.svg) ([.drawio](./02-modelo-logico-relacional.drawio))
- [x] B3. Normalización `0FN → 3FN` (2 tablas propias): [03-normalizacion-0fn-a-3fn.md](./03-normalizacion-0fn-a-3fn.md)
- [x] B4. Diccionario de datos (`21` tablas, 100 % columnas): [04-diccionario-de-datos.md](./04-diccionario-de-datos.md)
- [x] B5. Script SQL ejecutable y evidencia real: [05-script-creacion-sab.sql](./05-script-creacion-sab.sql) · Evidencia SQLite 3.54.1: [05-evidencia-ejecucion-sql.txt](./05-evidencia-ejecucion-sql.txt)
- [x] B6. Políticas de seguridad CIA y matriz 3 roles × 21 tablas: [06-politicas-seguridad-y-roles.md](./06-politicas-seguridad-y-roles.md)
- [x] B7. Lista de chequeo (24 criterios) y hallazgos: [07-lista-chequeo-diseno-y-hallazgos.md](./07-lista-chequeo-diseno-y-hallazgos.md)

## 4. Uso de herramientas de IA y declaración de autoría

| Herramienta | Uso | Artefactos | Verificación |
|---|---|---|---|
| Asistente IA (Antigravity / Gemini) | Revisión de normalización 3FN, sincronización diccionario ↔ SQL, generación de diagrama lógico y redacción de políticas CIA. | B1–B7 | Ejecuté `05-script-creacion-sab.sql` en SQLite `3.54.1` verificando 21 tablas, 8 índices, `integrity_check: ok` y 4 pruebas negativas reales de `UNIQUE`, `CHECK` y `ON DELETE RESTRICT`. |

Declaro que este producto refleja el proyecto formativo real SAB (Ficha `3413974`), puedo explicarlo en sustentación oral y no contiene datos personales reales.  
Usuario de GitHub: `@Stivenn-lgtm` · Fecha: `2026-11-27`
