# B2 · Modelo Lógico Relacional (21 Tablas en 3FN) — SAB (v2.3)

**Producto:** G2-P2 · **Diagrama lógico:** [02-modelo-logico-relacional.svg](./02-modelo-logico-relacional.svg) · **Fuente editable:** [02-modelo-logico-relacional.drawio](./02-modelo-logico-relacional.drawio)

---

## 1. Reglas de Transformación MER → Modelo Lógico Aplicadas (`8` Reglas)

| # | Regla de transformación | Aplicación concreta en SAB v2.3 |
|---|---|---|
| 1 | **Entidad fuerte → Tabla con PK surrogate/natural** | `sede`, `programa_formacion`, `ambiente`, `jornada`, `usuario`, `ficha`, `competencia`, `horario`, `sesion`, `asistencia`, `incidencia`, `excusa`, `novedad_institucional`, `notificacion`, `auditoria`, `parametro_sistema`. |
| 2 | **Relación `1:N` → FK en el lado «muchos»** | `ambiente.id_sede → sede`, `ficha.id_sede → sede`, `ficha.id_programa → programa_formacion`, `aprendiz.id_ficha → ficha`, `competencia.id_programa → programa_formacion`, `sesion.id_ficha → ficha`, `asistencia.id_sesion → sesion`, `asistencia.id_aprendiz → aprendiz`. |
| 3 | **Relación `N:M` → Tabla intermedia con PK compuesta** | `FICHA` ↔ `USUARIO (Instructor)` se transforma en `ficha_instructor(id_ficha, id_usuario, es_lider, materias, fecha_asignacion, activa)`. |
| 4 | **Relación `1:1` de especialización → FK con restricción `UNIQUE`** | `aprendiz.id_usuario` referencia `usuario(id_usuario)` con `UNIQUE` y `NOT NULL`, garantizando que una cuenta de usuario corresponde a lo sumo a un perfil de aprendiz. |
| 5 | **Entidad débil → Tabla con FK identificadora + `ON DELETE CASCADE`** | `codigo_temporal` referencia `sesion(id_sesion) ON DELETE CASCADE` (no existe un QR ni código manual sin su sesión). |
| 6 | **Regla de unicidad compuesta (`RN-006`) → `UNIQUE`** | `asistencia` define `UNIQUE (id_sesion, id_aprendiz)` y `UNIQUE (clave_idempotencia)` para evitar duplicados bajo concurrencia (`RNF-SAB-025`). |
| 7 | **Restricciones de dominio y negocio → `CHECK`** | `usuario.rol IN ('APRENDIZ','INSTRUCTOR','SUPERADMIN')`, `jornada` y `horario` con `hora_inicio < hora_fin` (`RN-026`), `asistencia` exige `motivo_manual IS NOT NULL` cuando `origen_registro = 'MANUAL'` (`RN-007`), `excusa.tamano_bytes <= 10485760` (`RF-SAB-041`), `sesion` exige motivo y soporte al cancelar (`RN-008`). |
| 8 | **Protección de historial académico y auditoría → `ON DELETE RESTRICT`** | Las claves foráneas hacia `sede`, `programa_formacion`, `ficha`, `usuario`, `aprendiz` y `sesion` usan `ON DELETE RESTRICT` para impedir borrados que destruyan asistencias o bitácoras (`RF-SAB-016`, `RN-012`). |

---

## 2. Estándar de Nombrado Declarado
- Tablas y columnas en `snake_case` singular en español (`ficha_instructor`, `fecha_hora_servidor`, `clave_idempotencia`).
- Llaves primarias: `id_<entidad>` (excepto `clave_parametro` en `parametro_sistema` y PK compuesta en `ficha_instructor`).
- Llaves foráneas: mismo nombre de la PK referenciada o prefijo semántico claro (`id_instructor`, `id_responsable`, `id_autor`).
