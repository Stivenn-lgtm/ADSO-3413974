# B4 · Diccionario de Datos — SAB (v2.3 · 21 Tablas en 3FN)

**Producto:** G2-P2 · **Estándar de nombrado:** `snake_case` singular en español · **Consistencia:** 100 % idéntico a [05-script-creacion-sab.sql](./05-script-creacion-sab.sql).

| Tabla | Columna | Tipo / Tamaño | Restricciones | Dominio / Descripción |
|---|---|---|---|---|
| `sede` | `id_sede` | `INTEGER` | `PK AUTOINCREMENT` | Identificador interno de sede |
| `sede` | `codigo_sede` | `VARCHAR(20)` | `NOT NULL UNIQUE` | Código único (ej. `NEI-COM`, `NEI-IND`) |
| `sede` | `nombre` | `VARCHAR(120)` | `NOT NULL` | Nombre de la sede SENA / colegio |
| `sede` | `direccion` | `VARCHAR(180)` | `NULL` | Dirección física |
| `sede` | `activa` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (0,1)` | `1` activa, `0` inactiva |
| `programa_formacion` | `id_programa` | `INTEGER` | `PK AUTOINCREMENT` | Identificador del programa |
| `programa_formacion` | `codigo_programa` | `VARCHAR(30)` | `NOT NULL UNIQUE` | Código del programa (ej. `228118`) |
| `programa_formacion` | `nombre` | `VARCHAR(150)` | `NOT NULL` | Nombre del programa de formación |
| `programa_formacion` | `nivel` | `VARCHAR(40)` | `NOT NULL CHECK` | `TECNICO`, `TECNOLOGO`, `COMPLEMENTARIO`, `ESCOLAR` |
| `programa_formacion` | `activo` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (0,1)` | Estado del catálogo |
| `ambiente` | `id_ambiente` | `INTEGER` | `PK AUTOINCREMENT` | Identificador del ambiente |
| `ambiente` | `id_sede` | `INTEGER` | `NOT NULL FK sede RESTRICT` | Sede a la que pertenece |
| `ambiente` | `codigo_ambiente` | `VARCHAR(30)` | `NOT NULL` | Único por sede `UNIQUE (id_sede, codigo_ambiente)` |
| `ambiente` | `nombre` | `VARCHAR(120)` | `NOT NULL` | Nombre del aula o laboratorio |
| `ambiente` | `capacidad` | `INTEGER` | `NOT NULL CHECK (> 0)` | Cupo máximo del ambiente |
| `ambiente` | `activo` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (0,1)` | Estado del ambiente |
| `jornada` | `id_jornada` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de jornada |
| `jornada` | `nombre` | `VARCHAR(40)` | `NOT NULL UNIQUE` | Mañana, Tarde, Noche, Mixta |
| `jornada` | `hora_inicio` | `VARCHAR(5)` | `NOT NULL` | Formato `HH:MM` |
| `jornada` | `hora_fin` | `VARCHAR(5)` | `NOT NULL CHECK (hora_inicio < hora_fin)` | Formato `HH:MM` (`RN-026`) |
| `jornada` | `activa` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (0,1)` | Estado de la jornada |
| `usuario` | `id_usuario` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de cuenta |
| `usuario` | `documento` | `VARCHAR(30)` | `NOT NULL UNIQUE` | Número de documento único (`RF-SAB-013`) |
| `usuario` | `nombre_completo` | `VARCHAR(120)` | `NOT NULL` | Nombre completo del usuario |
| `usuario` | `apellido` | `VARCHAR(60)` | `NOT NULL` | Apellido mostrado en guía de cámara (`RF-SAB-098`) |
| `usuario` | `correo` | `VARCHAR(120)` | `NOT NULL UNIQUE` | Correo institucional único (`RF-SAB-097`) |
| `usuario` | `password_hash` | `VARCHAR(255)` | `NOT NULL` | Hash Argon2id + sal (`RNF-SAB-003`) |
| `usuario` | `rol` | `VARCHAR(20)` | `NOT NULL CHECK` | `APRENDIZ`, `INSTRUCTOR`, `SUPERADMIN` |
| `usuario` | `id_sede_alcance` | `INTEGER` | `NULL FK sede RESTRICT` | Alcance territorial autorizado (`RF-SAB-048`) |
| `usuario` | `estado` | `VARCHAR(20)` | `NOT NULL DEFAULT 'ACTIVO' CHECK` | `ACTIVO`, `INACTIVO`, `BLOQUEADO` |
| `usuario` | `intentos_login` | `INTEGER` | `NOT NULL DEFAULT 0 CHECK (>= 0)` | Contador bloqueo 5 fallos/15 min (`RF-SAB-005`) |
| `usuario` | `bloqueado_hasta` | `TEXT` | `NULL` | Timestamp ISO UTC de fin de bloqueo |
| `usuario` | `creado_en` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Fecha creación de cuenta |
| `ficha` | `id_ficha` | `INTEGER` | `PK AUTOINCREMENT` | Identificador interno de ficha (`RF-SAB-096`) |
| `ficha` | `id_sede` | `INTEGER` | `NOT NULL FK sede RESTRICT` | Sede de la ficha |
| `ficha` | `id_programa` | `INTEGER` | `NOT NULL FK programa_formacion RESTRICT` | Programa asociado (`RF-SAB-068`) |
| `ficha` | `numero_ficha` | `VARCHAR(30)` | `NOT NULL UNIQUE` | Número oficial de ficha (ej. `3413974`) |
| `ficha` | `fecha_inicio` | `TEXT` | `NOT NULL` | Fecha inicio `YYYY-MM-DD` |
| `ficha` | `fecha_fin` | `TEXT` | `NOT NULL CHECK (fecha_inicio <= fecha_fin)` | Fecha fin estimada |
| `ficha` | `estado` | `VARCHAR(20)` | `NOT NULL DEFAULT 'ACTIVA' CHECK` | `ACTIVA`, `FINALIZADA`, `INACTIVA` |
| `ficha_instructor` | `id_ficha` | `INTEGER` | `PK, FK ficha RESTRICT` | Ficha asignada |
| `ficha_instructor` | `id_usuario` | `INTEGER` | `PK, FK usuario RESTRICT` | Instructor asignado |
| `ficha_instructor` | `es_lider` | `INTEGER` | `NOT NULL DEFAULT 0 CHECK (0,1)` | `1` líder de ficha (`RN-001`, `RN-002`) |
| `ficha_instructor` | `materias` | `VARCHAR(250)` | `NULL` | Materias/competencias asignadas (`RF-SAB-085`) |
| `ficha_instructor` | `fecha_asignacion` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Fecha de asignación |
| `ficha_instructor` | `activa` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (0,1)` | Vigencia de la asignación |
| `aprendiz` | `id_aprendiz` | `INTEGER` | `PK AUTOINCREMENT` | Identificador del aprendiz |
| `aprendiz` | `id_usuario` | `INTEGER` | `NOT NULL UNIQUE FK usuario RESTRICT` | Relación `1:1` con `usuario` |
| `aprendiz` | `id_ficha` | `INTEGER` | `NOT NULL FK ficha RESTRICT` | Vínculo al ID interno de ficha (`RF-SAB-096`) |
| `aprendiz` | `estado_academico` | `VARCHAR(20)` | `NOT NULL DEFAULT 'EN_FORMACION' CHECK` | `EN_FORMACION`, `EGRESADO`, `DESVINCULADO` |
| `aprendiz` | `usa_alternativa_manual` | `INTEGER` | `NOT NULL DEFAULT 0 CHECK (0,1)` | `1` exento de biometría (`RN-015`) |
| `aprendiz` | `motivo_desvinculacion` | `VARCHAR(250)` | `NULL` | Motivo cuando `estado_academico='DESVINCULADO'` |
| `competencia` | `id_competencia` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de competencia |
| `competencia` | `id_programa` | `INTEGER` | `NOT NULL FK programa_formacion RESTRICT` | Programa al que pertenece |
| `competencia` | `codigo` | `VARCHAR(30)` | `NOT NULL` | Código de norma/competencia (`UNIQUE (id_programa, codigo)`) |
| `competencia` | `nombre` | `VARCHAR(180)` | `NOT NULL` | Nombre de competencia |
| `competencia` | `resultado_aprendizaje` | `VARCHAR(250)` | `NOT NULL` | Resultado de aprendizaje asociado (`RF-SAB-083`) |
| `competencia` | `activa` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (0,1)` | Estado activo |
| `horario` | `id_horario` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de bloque horario |
| `horario` | `id_ficha` | `INTEGER` | `NOT NULL FK ficha RESTRICT` | Ficha programada |
| `horario` | `id_instructor` | `INTEGER` | `NOT NULL FK usuario RESTRICT` | Instructor asignado |
| `horario` | `id_ambiente` | `INTEGER` | `NOT NULL FK ambiente RESTRICT` | Ambiente asignado |
| `horario` | `id_jornada` | `INTEGER` | `NOT NULL FK jornada RESTRICT` | Jornada asociada |
| `horario` | `dia_semana` | `VARCHAR(15)` | `NOT NULL CHECK` | `LUNES`..`SABADO` |
| `horario` | `hora_inicio` | `VARCHAR(5)` | `NOT NULL` | `HH:MM` |
| `horario` | `hora_fin` | `VARCHAR(5)` | `NOT NULL CHECK (hora_inicio < hora_fin)` | `HH:MM` (`RN-026`) |
| `horario` | `materia` | `VARCHAR(150)` | `NOT NULL` | Materia o competencia dictada |
| `horario` | `activo` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (0,1)` | Vigencia del horario |
| `sesion` | `id_sesion` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de sesión de clase |
| `sesion` | `id_ficha` | `INTEGER` | `NOT NULL FK ficha RESTRICT` | Ficha de la sesión |
| `sesion` | `id_instructor` | `INTEGER` | `NOT NULL FK usuario RESTRICT` | Instructor que abre la sesión |
| `sesion` | `id_ambiente` | `INTEGER` | `NOT NULL FK ambiente RESTRICT` | Ambiente de la sesión |
| `sesion` | `id_horario` | `INTEGER` | `NULL FK horario RESTRICT` | Bloque de horario asociado |
| `sesion` | `fecha_apertura` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Hora oficial del servidor (`RN-013`) |
| `sesion` | `fecha_cierre` | `TEXT` | `NULL` | Hora oficial de cierre |
| `sesion` | `limite_retardo_min` | `INTEGER` | `NOT NULL DEFAULT 15 CHECK (>= 0)` | Minutos para marcar retardo (`RN-024`) |
| `sesion` | `estado` | `VARCHAR(20)` | `NOT NULL DEFAULT 'ABIERTA' CHECK` | `ABIERTA`, `CERRADA`, `CANCELADA` |
| `sesion` | `motivo_cancelacion` | `VARCHAR(250)` | `NULL` | Obligatorio si `estado='CANCELADA'` (`RN-008`) |
| `sesion` | `soporte_cancelacion` | `VARCHAR(255)` | `NULL` | Ruta soporte privado obligatorio al cancelar |
| `codigo_temporal` | `id_codigo` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de código (entidad débil) |
| `codigo_temporal` | `id_sesion` | `INTEGER` | `NOT NULL FK sesion CASCADE` | Sesión padre (`ON DELETE CASCADE`) |
| `codigo_temporal` | `tipo_codigo` | `VARCHAR(10)` | `NOT NULL CHECK` | `QR` (15 s) o `MANUAL` (60 s) (`RN-004`) |
| `codigo_temporal` | `token_hash` | `VARCHAR(128)` | `NOT NULL UNIQUE` | Hash seguro del código temporal |
| `codigo_temporal` | `creado_en` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Emisión con reloj NTP |
| `codigo_temporal` | `vence_en` | `TEXT` | `NOT NULL` | Expiración exacta |
| `codigo_temporal` | `activo` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (0,1)` | Vigencia del código |
| `consentimiento_biometrico` | `id_consentimiento` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de constancia Ley 1581 |
| `consentimiento_biometrico` | `id_aprendiz` | `INTEGER` | `NOT NULL FK aprendiz RESTRICT` | Titular de los datos |
| `consentimiento_biometrico` | `version_aviso` | `VARCHAR(20)` | `NOT NULL` | Versión del aviso de privacidad (`RF-SAB-051`) |
| `consentimiento_biometrico` | `fundamento` | `VARCHAR(150)` | `NOT NULL` | Base legal/finalidad |
| `consentimiento_biometrico` | `autorizado` | `INTEGER` | `NOT NULL CHECK (0,1)` | `1` autoriza, `0` rechaza/retira |
| `consentimiento_biometrico` | `fecha_decision` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Fecha de autorización |
| `consentimiento_biometrico` | `fecha_retiro` | `TEXT` | `NULL` | Fecha de retiro (`RF-SAB-077`) |
| `credencial_identidad` | `id_credencial` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de credencial |
| `credencial_identidad` | `id_aprendiz` | `INTEGER` | `NOT NULL FK aprendiz RESTRICT` | Aprendiz propietario |
| `credencial_identidad` | `modalidad` | `VARCHAR(20)` | `NOT NULL CHECK` | `FACIAL`, `WEBAUTHN` (nunca imagen de huella) |
| `credencial_identidad` | `referencia_cifrada` | `TEXT` | `NULL` | Referencia/clave pública cifrada AES-256 (`NULL` si suprimida) |
| `credencial_identidad` | `estado` | `VARCHAR(20)` | `NOT NULL DEFAULT 'ACTIVA' CHECK` | `ACTIVA`, `REVOCADA`, `SUPRIMIDA` (`RNF-SAB-035`) |
| `credencial_identidad` | `creada_en` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Fecha de enrolamiento |
| `credencial_identidad` | `revocada_en` | `TEXT` | `NULL` | Fecha de revocación o supresión (`RF-SAB-052/061`) |
| `asistencia` | `id_asistencia` | `INTEGER` | `PK AUTOINCREMENT` | Identificador único de marca |
| `asistencia` | `id_sesion` | `INTEGER` | `NOT NULL FK sesion RESTRICT` | Parte de `UNIQUE (id_sesion, id_aprendiz)` (`RN-006`) |
| `asistencia` | `id_aprendiz` | `INTEGER` | `NOT NULL FK aprendiz RESTRICT` | Parte de `UNIQUE (id_sesion, id_aprendiz)` |
| `asistencia` | `fecha_hora_servidor` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Hora oficial del servidor (`RN-013`) |
| `asistencia` | `estado_puntualidad` | `VARCHAR(15)` | `NOT NULL CHECK` | `PUNTUAL`, `RETARDO`, `AUSENTE` (`RF-SAB-059/063`) |
| `asistencia` | `origen_registro` | `VARCHAR(20)` | `NOT NULL CHECK` | `FACIAL`, `WEBAUTHN`, `MANUAL`, `CIERRE_SESION` |
| `asistencia` | `motivo_manual` | `VARCHAR(250)` | `NULL` | Obligatorio por `CHECK` si `origen_registro='MANUAL'` (`RN-007`) |
| `asistencia` | `id_responsable` | `INTEGER` | `NULL FK usuario RESTRICT` | Obligatorio si es manual o corregida |
| `asistencia` | `valor_anterior` | `VARCHAR(30)` | `NULL` | Conserva estado previo en correcciones (`RN-020`) |
| `asistencia` | `clave_idempotencia` | `VARCHAR(64)` | `NOT NULL UNIQUE` | Evita duplicación por reintentos de red (`RF-SAB-079`) |
| `incidencia` | `id_incidencia` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de incidencia |
| `incidencia` | `id_sesion` | `INTEGER` | `NOT NULL FK sesion RESTRICT` | Sesión donde ocurrió |
| `incidencia` | `id_aprendiz` | `INTEGER` | `NULL FK aprendiz RESTRICT` | Aprendiz (puede ser `NULL` si es novedad operativa general) |
| `incidencia` | `tipo` | `VARCHAR(30)` | `NOT NULL CHECK` | `FALLOS_IDENTIDAD`, `NOVEDAD_OPERATIVA`, `CAMARA_NO_DISPONIBLE` |
| `incidencia` | `descripcion` | `VARCHAR(300)` | `NOT NULL` | Detalle sin imágenes faciales (`RN-022`) |
| `incidencia` | `intentos_fallidos` | `INTEGER` | `NOT NULL DEFAULT 0 CHECK (>= 0)` | Conteo de fallos de identidad (sin fallos técnicos, `RN-005`) |
| `incidencia` | `estado` | `VARCHAR(20)` | `NOT NULL DEFAULT 'PENDIENTE' CHECK` | `PENDIENTE`, `RESUELTA`, `RECHAZADA` |
| `incidencia` | `id_responsable` | `INTEGER` | `NULL FK usuario RESTRICT` | Instructor/Superadmin que resuelve |
| `incidencia` | `motivo_resolucion` | `VARCHAR(250)` | `NULL` | Justificación de resolución (`RF-SAB-033`) |
| `incidencia` | `creada_en` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Fecha creación |
| `excusa` | `id_excusa` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de excusa |
| `excusa` | `id_aprendiz` | `INTEGER` | `NOT NULL FK aprendiz RESTRICT` | Aprendiz solicitante |
| `excusa` | `id_sesion` | `INTEGER` | `NULL FK sesion RESTRICT` | Sesión específica (si aplica) |
| `excusa` | `fecha_inasistencia` | `TEXT` | `NOT NULL` | Fecha `YYYY-MM-DD` |
| `excusa` | `motivo_texto` | `VARCHAR(400)` | `NOT NULL` | Explicación del aprendiz |
| `excusa` | `ruta_soporte` | `VARCHAR(255)` | `NOT NULL` | Ruta en almacenamiento privado (`RF-SAB-081`) |
| `excusa` | `mime_type` | `VARCHAR(50)` | `NOT NULL CHECK` | `application/pdf`, `image/jpeg`, `image/png` (`RF-SAB-041`) |
| `excusa` | `tamano_bytes` | `INTEGER` | `NOT NULL CHECK (1..10485760)` | Máximo `10 MB` (`RNF-SAB-036`) |
| `excusa` | `estado` | `VARCHAR(20)` | `NOT NULL DEFAULT 'PENDIENTE' CHECK` | `PENDIENTE`, `RECIBIDA`, `APROBADA`, `RECHAZADA` (`RN-009`) |
| `excusa` | `id_responsable` | `INTEGER` | `NULL FK usuario RESTRICT` | Quien confirma recepción o resuelve |
| `excusa` | `motivo_resolucion` | `VARCHAR(250)` | `NULL` | Justificación de decisión (`RF-SAB-073`) |
| `novedad_institucional` | `id_novedad` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de publicación |
| `novedad_institucional` | `id_autor` | `INTEGER` | `NOT NULL FK usuario RESTRICT` | Superadmin autor (`RN-028`) |
| `novedad_institucional` | `titulo` | `VARCHAR(160)` | `NOT NULL` | Título de la novedad |
| `novedad_institucional` | `contenido` | `TEXT` | `NOT NULL` | Cuerpo del comunicado |
| `novedad_institucional` | `destinatario_rol` | `VARCHAR(20)` | `NOT NULL CHECK` | `TODOS`, `APRENDIZ`, `INSTRUCTOR` |
| `novedad_institucional` | `estado` | `VARCHAR(20)` | `NOT NULL DEFAULT 'BORRADOR' CHECK` | `BORRADOR`, `PUBLICADA`, `RETIRADA` (`RF-SAB-089..092`) |
| `novedad_institucional` | `fijada` | `INTEGER` | `NOT NULL DEFAULT 0 CHECK (0,1)` | Destacada en tablero (`RF-SAB-091`) |
| `novedad_institucional` | `fecha_publicacion` | `TEXT` | `NULL` | Timestamp al pasar a `PUBLICADA` |
| `notificacion` | `id_notificacion` | `INTEGER` | `PK AUTOINCREMENT` | Identificador de aviso |
| `notificacion` | `id_usuario` | `INTEGER` | `NOT NULL FK usuario RESTRICT` | Destinatario autenticado (`RF-SAB-084`) |
| `notificacion` | `tipo` | `VARCHAR(30)` | `NOT NULL` | `EXCUSA`, `INCIDENCIA`, `NOVEDAD`, `SESION` |
| `notificacion` | `mensaje` | `VARCHAR(300)` | `NOT NULL` | Texto del aviso sin datos sensibles |
| `notificacion` | `leida` | `INTEGER` | `NOT NULL DEFAULT 0 CHECK (0,1)` | Estado de lectura |
| `notificacion` | `creada_en` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Fecha de envío |
| `auditoria` | `id_auditoria` | `INTEGER` | `PK AUTOINCREMENT` | Identificador inmutable (`RF-SAB-054`) |
| `auditoria` | `fecha_hora` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Hora oficial del servidor |
| `auditoria` | `id_actor` | `INTEGER` | `NULL FK usuario RESTRICT` | Usuario que ejecutó la acción |
| `auditoria` | `accion` | `VARCHAR(60)` | `NOT NULL` | Operación crítica (`RF-SAB-050`) |
| `auditoria` | `recurso` | `VARCHAR(80)` | `NOT NULL` | Entidad/ID afectado |
| `auditoria` | `resultado` | `VARCHAR(20)` | `NOT NULL CHECK` | `EXITO`, `RECHAZADO`, `ERROR` |
| `auditoria` | `valor_anterior` | `TEXT` | `NULL` | Estado previo sin secretos/imágenes (`RN-020/022`) |
| `auditoria` | `valor_nuevo` | `TEXT` | `NULL` | Estado nuevo sin secretos/imágenes |
| `auditoria` | `correlacion_id` | `VARCHAR(64)` | `NOT NULL` | ID de correlación (`RNF-SAB-017`) |
| `parametro_sistema` | `clave_parametro` | `VARCHAR(60)` | `PK` | Clave única (ej. `QR_SEGUNDOS`, `CODIGO_MANUAL_SEG`, `VENTANA_IDENTIDAD_SEG`) |
| `parametro_sistema` | `valor` | `VARCHAR(100)` | `NOT NULL` | Valor vigente modificable sin recompilar (`RNF-SAB-019`) |
| `parametro_sistema` | `version` | `INTEGER` | `NOT NULL DEFAULT 1 CHECK (>= 1)` | Control de versión (`RF-SAB-010`) |
| `parametro_sistema` | `actualizado_en` | `TEXT` | `NOT NULL DEFAULT CURRENT_TIMESTAMP` | Fecha de último ajuste |
