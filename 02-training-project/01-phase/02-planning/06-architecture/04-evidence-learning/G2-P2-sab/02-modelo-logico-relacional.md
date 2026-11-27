# B2 · Modelo Lógico Relacional y Cuadro de Reglas de Transformación
## Producto G2-P2 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Diagrama lógico relacional:** [02-modelo-logico-relacional.drawio](./02-modelo-logico-relacional.drawio) · [02-modelo-logico-relacional.svg](./02-modelo-logico-relacional.svg)

---

## 1. Esquema Relacional Final (14 Tablas ≥ 8 exigidas · 100 % en 3FN)

1. `sede(id_sede PK, codigo_sede UK, nombre, ciudad, estado)`
2. `programa_formacion(id_programa PK, codigo_programa UK, nombre_programa, nivel_formacion)`
3. `usuario(id_usuario PK, documento UK, nombre_institucional, rol, hash_contrasena, sal_contrasena, estado, intentos_login, ultimo_acceso)`
4. `ficha(id_ficha PK, id_sede FK, id_programa FK, codigo_ficha UK, jornada, estado)`
5. `ficha_instructor(id_asignacion PK, id_ficha FK, id_usuario_instructor FK, es_lider, fecha_asignacion, fecha_fin, estado)`
6. `aprendiz(id_aprendiz PK, id_usuario FK UK, id_ficha FK, consentimiento_ley1581, fecha_consentimiento, estado_vinculacion)`
7. `registro_biometrico(id_biometria PK, id_aprendiz FK UK, referencia_cifrada, estado, fecha_enrolamiento, fecha_baja)`
8. `sesion(id_sesion PK, id_ficha FK, id_usuario_instructor FK, fecha_apertura, fecha_cierre, estado, motivo_cancelacion, ruta_soporte_cancelacion)`
9. `token_qr(id_sesion PK FK, secuencia_qr PK, firma_aleatoria UK, fecha_emision, fecha_expiracion)`
10. `asistencia(id_asistencia PK, id_sesion FK UK1, id_aprendiz FK UK1, estado, origen, marca_tiempo, motivo_manual, id_usuario_registro FK)`
11. `incidencia(id_incidencia PK, id_sesion FK, id_aprendiz FK, tipo_incidencia, intentos_fallidos, estado, decision_instructor, id_usuario_resuelve FK, fecha_resolucion)`
12. `excusa(id_excusa PK, id_aprendiz FK, id_sesion FK, tipo_excusa, descripcion, ruta_soporte, estado, id_usuario_confirma FK, fecha_recepcion)`
13. `auditoria(id_auditoria PK, id_usuario_actor FK, operacion, recurso, valor_anterior, valor_nuevo, fecha_evento, resultado)`
14. `parametro_sistema(id_parametro PK, clave UK, valor, descripcion, id_usuario_actualiza FK, fecha_actualizacion)`

---

## 2. Cuadro de Reglas de Transformación Aplicadas (Conceptual → Lógico Relacional)

| Regla de transformación | Caso específico en SAB | Resultado exacto en el modelo lógico |
|---|---|---|
| **Entidad fuerte → Tabla con PK** | `SEDE`, `PROGRAMA_FORMACION`, `USUARIO`, `FICHA`, `SESION`, `ASISTENCIA`, `INCIDENCIA`, `EXCUSA`, `AUDITORIA`, `PARAMETRO_SISTEMA` | Cada entidad se transforma en una tabla en singular `snake_case` con llave primaria `id_<tabla>` y restricciones `UNIQUE`/`CHECK`. |
| **Relación N:M → Tabla intermedia con atributos propios** | Un instructor atiende o lidera varias fichas y una ficha puede tener varios instructores e histórico de liderazgo (`RN-01`, `RN-02`, `RF-BIO-009`). | Tabla intermedia `ficha_instructor(id_asignacion PK, id_ficha FK, id_usuario_instructor FK, es_lider, fecha_asignacion, fecha_fin, estado)`. |
| **Relación 1:N → FK en el lado «muchos»** | `SEDE → FICHA`, `PROGRAMA_FORMACION → FICHA`, `FICHA → APRENDIZ`, `FICHA → SESION`, `SESION → ASISTENCIA`, `SESION → INCIDENCIA`, `SESION → EXCUSA`, `USUARIO → AUDITORIA`. | La PK del lado `1` migra como columna `FK NOT NULL` en la tabla del lado `N` con acción `ON DELETE RESTRICT` para proteger el historial. |
| **Relación 1:1 → FK con restricción `UNIQUE`** | Un `USUARIO` de rol aprendiz tiene exactamente un perfil `APRENDIZ`; un `APRENDIZ` posee a lo sumo un `REGISTRO_BIOMETRICO` activo. | `aprendiz.id_usuario FK UNIQUE` y `registro_biometrico.id_aprendiz FK UNIQUE`. |
| **Entidad débil → PK compuesta (FK padre + discriminador) + `ON DELETE CASCADE`** | `TOKEN_QR` depende existencialmente de `SESION` (`RF-BIO-020`, `021`). | `token_qr(id_sesion FK, secuencia_qr)` con `PRIMARY KEY (id_sesion, secuencia_qr)` y `ON DELETE CASCADE`. |
| **Generalización (`Usuario` → roles) → Tabla única con discriminador + subtabla para atributos exclusivos** | Los 4 roles (`aprendiz`, `instructor`, `coordinador`, `administrador`) comparten credenciales y estado, pero solo `aprendiz` agrega consentimiento Ley 1581 y vinculación a ficha. | Tabla `usuario` con columna discriminadora `rol` (`CHECK`) + tabla especializada `aprendiz` (1:1 con `usuario`), evitando decenas de columnas `NULL` y simplificando el RBAC. |
| **Atributo multivaluado (normalización 1FN) → Tabla aparte** | Si un usuario requiriera múltiples roles/asignaciones de ficha en una misma celda (como en la tabla bruta 0FN de B3), se separa en filas atómicas. | Resuelto estructuralmente en `ficha_instructor` (una fila por asignación) y `usuario.rol` atómico. |
| **Restricción de unicidad de negocio (`RN-06`)** | Un aprendiz no puede registrar dos asistencias válidas en la misma sesión (`RF-BIO-029`). | Restricción compuesta `UNIQUE (id_sesion, id_aprendiz)` en `asistencia`. |
