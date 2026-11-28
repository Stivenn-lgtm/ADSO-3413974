# Modelo Entidad-Relación (MER) — Especificación SAB (v2.3)

**Producto:** G1-P2 · **Notación:** Pata de gallo (*Crow's Foot*) · **Diagrama:** [04-modelo-entidad-relacion.svg](./04-modelo-entidad-relacion.svg) · **Fuente editable:** [04-modelo-entidad-relacion.drawio](./04-modelo-entidad-relacion.drawio)

---

## 1. Entidades Persistentes (`21` Entidades Alineadas a `SRS-SAB-001` v2.3)

A diferencia del modelo de dominio, el MER representa los **datos que el sistema persiste**, con sus identificadores primarios (`PK`), cardinalidad, participación (obligatoria `|` / opcional `○`), la resolución de relaciones `N:M` (`FICHA_INSTRUCTOR`) y la **entidad débil** `CODIGO_TEMPORAL`:

| # | Entidad | Tipo | Identificador (`PK`) | Atributos principales |
|---|---|---|---|---|
| 1 | `SEDE` | Fuerte | `id_sede` | `codigo_sede` (único), `nombre`, `direccion`, `activa` |
| 2 | `PROGRAMA_FORMACION` | Fuerte | `id_programa` | `codigo_programa` (único), `nombre`, `nivel`, `activo` |
| 3 | `AMBIENTE` | Fuerte | `id_ambiente` | `codigo_ambiente`, `nombre`, `capacidad`, `activo` |
| 4 | `JORNADA` | Fuerte | `id_jornada` | `nombre`, `hora_inicio`, `hora_fin`, `activa` |
| 5 | `USUARIO` | Fuerte | `id_usuario` | `documento` (único), `nombre_completo`, `apellido`, `correo` (único), `password_hash`, `rol` (`APRENDIZ`/`INSTRUCTOR`/`SUPERADMIN`), `estado`, `intentos_login`, `bloqueado_hasta` |
| 6 | `FICHA` | Fuerte | `id_ficha` | `numero_ficha` (único), `fecha_inicio`, `fecha_fin`, `estado` |
| 7 | `FICHA_INSTRUCTOR` | Asociativa (`N:M`) | `(id_ficha, id_usuario)` | `es_lider`, `materias`, `fecha_asignacion`, `activa` |
| 8 | `APRENDIZ` | Fuerte (1:1 con `USUARIO`) | `id_aprendiz` | `estado_academico`, `usa_alternativa_manual`, `motivo_desvinculacion` |
| 9 | `COMPETENCIA` | Fuerte | `id_competencia` | `codigo`, `nombre`, `resultado_aprendizaje`, `activa` |
| 10 | `HORARIO` | Fuerte | `id_horario` | `dia_semana`, `hora_inicio`, `hora_fin`, `materia`, `activo` |
| 11 | `SESION` | Fuerte | `id_sesion` | `fecha_apertura`, `fecha_cierre`, `limite_retardo_min`, `estado`, `motivo_cancelacion`, `soporte_cancelacion` |
| 12 | `CODIGO_TEMPORAL` | **Débil** (depende de `SESION`) | `(id_sesion, id_codigo)` | `tipo_codigo` (`QR`/`MANUAL`), `token_hash`, `creado_en`, `vence_en`, `activo` |
| 13 | `CONSENTIMIENTO_BIOMETRICO` | Fuerte | `id_consentimiento` | `version_aviso`, `fundamento`, `autorizado`, `fecha_decision`, `fecha_retiro` |
| 14 | `CREDENCIAL_IDENTIDAD` | Fuerte | `id_credencial` | `modalidad` (`FACIAL`/`WEBAUTHN`), `referencia_cifrada`, `estado`, `creada_en`, `revocada_en` |
| 15 | `ASISTENCIA` | Fuerte | `id_asistencia` | `fecha_hora_servidor`, `estado_puntualidad`, `origen_registro`, `motivo_manual`, `valor_anterior`, `clave_idempotencia` — restricción única `(id_sesion, id_aprendiz)` |
| 16 | `INCIDENCIA` | Fuerte | `id_incidencia` | `tipo`, `descripcion`, `intentos_fallidos`, `estado`, `decision`, `motivo_resolucion`, `fecha_resolucion` |
| 17 | `EXCUSA` | Fuerte | `id_excusa` | `fecha_inasistencia`, `motivo_texto`, `ruta_soporte`, `mime_type`, `tamano_bytes`, `estado`, `motivo_resolucion` |
| 18 | `NOVEDAD_INSTITUCIONAL` | Fuerte | `id_novedad` | `titulo`, `contenido`, `destinatario_rol`, `estado`, `fijada`, `fecha_publicacion` |
| 19 | `NOTIFICACION` | Fuerte | `id_notificacion` | `tipo`, `mensaje`, `leida`, `creada_en` |
| 20 | `AUDITORIA` | Fuerte | `id_auditoria` | `fecha_hora`, `accion`, `recurso`, `resultado`, `valor_anterior`, `valor_nuevo`, `correlacion_id` |
| 21 | `PARAMETRO_SISTEMA` | Fuerte | `clave_parametro` | `valor`, `version`, `actualizado_en` |

## 2. Cardinalidades y Participación Principales
- `SEDE (1,1)` — contiene — `(0,N) AMBIENTE` y `(0,N) FICHA`.
- `PROGRAMA_FORMACION (1,1)` — estructura — `(0,N) FICHA` y `(1,N) COMPETENCIA`.
- `FICHA (1,N)` — asigna — `(1,N) USUARIO (Instructor)` → resuelta en `FICHA_INSTRUCTOR`.
- `FICHA (1,1)` — agrupa — `(0,N) APRENDIZ` (cada aprendiz debe referenciar el ID interno de una ficha existente, `RF-SAB-096`).
- `HORARIO` referencia obligatoriamente `(1,1)` a `FICHA`, `USUARIO (Instructor)`, `AMBIENTE` y `JORNADA`, validando ausencia de cruces (`RN-027`).
- `SESION (1,1)` — emite — `(0,N) CODIGO_TEMPORAL` (**relación identificadora de entidad débil:** si se elimina la sesión, desaparecen sus códigos).
- `SESION (1,1)` — registra — `(0,N) ASISTENCIA` — corresponde a — `(1,1) APRENDIZ`, con unicidad estricta `(id_sesion, id_aprendiz)` (`RN-006`).
