# B4 · Diccionario de Datos Completo (14 Tablas · 100 % Consistente con B2 y B5)
## Producto G2-P2 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Estándar de nombrado declarado:** Tablas en singular `snake_case`, columnas en `snake_case`, llaves primarias `id_<tabla>`, foráneas `id_<tabla_referenciada>`, restricciones con prefijos `pk_`, `fk_`, `uk_`, `ck_`.

| Tabla | Columna | Tipo | Tamaño | Restricciones | Dominio / Regla de negocio |
|---|---|---|---|---|---|
| `sede` | `id_sede` | `INTEGER` | n/a | `PK` | Entero positivo único de sede |
| `sede` | `codigo_sede` | `VARCHAR` | 20 | `NOT NULL`, `UNIQUE` | Código institucional (ej. `CIES-IND`, `CIES-COM`) |
| `sede` | `nombre` | `VARCHAR` | 100 | `NOT NULL` | Nombre oficial de la sede (`RF-BIO-006`) |
| `sede` | `ciudad` | `VARCHAR` | 60 | `NOT NULL` | Municipio de operación (inicialmente Neiva) |
| `sede` | `estado` | `VARCHAR` | 15 | `NOT NULL`, `CHECK` | `'activa'`, `'inactiva'` |
| `programa_formacion` | `id_programa` | `INTEGER` | n/a | `PK` | Entero positivo único de programa |
| `programa_formacion` | `codigo_programa` | `VARCHAR` | 20 | `NOT NULL`, `UNIQUE` | Código SENA del programa (ej. `228118`) |
| `programa_formacion` | `nombre_programa` | `VARCHAR` | 120 | `NOT NULL` | Denominación oficial del programa |
| `programa_formacion` | `nivel_formacion` | `VARCHAR` | 30 | `NOT NULL`, `CHECK` | `'tecnico'`, `'tecnologo'`, `'complementaria'` |
| `usuario` | `id_usuario` | `INTEGER` | n/a | `PK` | Entero positivo único de usuario |
| `usuario` | `documento` | `VARCHAR` | 20 | `NOT NULL`, `UNIQUE` | Identificador único de cuenta (`RF-BIO-013`) |
| `usuario` | `nombre_institucional` | `VARCHAR` | 120 | `NOT NULL` | Nombre para trazabilidad interna |
| `usuario` | `rol` | `VARCHAR` | 20 | `NOT NULL`, `CHECK` | `'aprendiz'`, `'instructor'`, `'coordinador'`, `'administrador'` |
| `usuario` | `hash_contrasena` | `VARCHAR` | 255 | `NOT NULL` | Hash Argon2id (nunca texto plano ni SHA-256 simple, `RNF-BIO-003`) |
| `usuario` | `sal_contrasena` | `VARCHAR` | 64 | `NOT NULL` | Sal criptográfica aleatoria individual |
| `usuario` | `estado` | `VARCHAR` | 15 | `NOT NULL`, `CHECK` | `'activo'`, `'inactivo'`, `'bloqueado'` |
| `usuario` | `intentos_login` | `INTEGER` | n/a | `NOT NULL`, `DEFAULT 0`, `CHECK (>= 0)` | Contador de fallos de acceso (`RF-BIO-005`) |
| `usuario` | `ultimo_acceso` | `TIMESTAMP` | n/a | `NULL` | Marca horaria del último login exitoso (`RF-BIO-001`) |
| `ficha` | `id_ficha` | `INTEGER` | n/a | `PK` | Entero positivo único de ficha |
| `ficha` | `id_sede` | `INTEGER` | n/a | `NOT NULL`, `FK → sede(id_sede)`, `ON DELETE RESTRICT` | Sede existente (`RF-BIO-007`) |
| `ficha` | `id_programa` | `INTEGER` | n/a | `NOT NULL`, `FK → programa_formacion(id_programa)`, `ON DELETE RESTRICT` | Programa al que pertenece la ficha |
| `ficha` | `codigo_ficha` | `VARCHAR` | 20 | `NOT NULL`, `UNIQUE` | Número único de ficha SENA (ej. `3413974`) |
| `ficha` | `jornada` | `VARCHAR` | 20 | `NOT NULL`, `CHECK` | `'manana'`, `'tarde'`, `'noche'`, `'mixta'` |
| `ficha` | `estado` | `VARCHAR` | 15 | `NOT NULL`, `CHECK` | `'activa'`, `'finalizada'`, `'inactiva'` |
| `ficha_instructor` | `id_asignacion` | `INTEGER` | n/a | `PK` | Entero positivo único de asignación N:M |
| `ficha_instructor` | `id_ficha` | `INTEGER` | n/a | `NOT NULL`, `FK → ficha(id_ficha)`, `ON DELETE RESTRICT` | Ficha asignada |
| `ficha_instructor` | `id_usuario_instructor` | `INTEGER` | n/a | `NOT NULL`, `FK → usuario(id_usuario)`, `ON DELETE RESTRICT` | Instructor responsable |
| `ficha_instructor` | `es_lider` | `SMALLINT` | n/a | `NOT NULL`, `CHECK (0,1)` | `1` = instructor líder autorizado (`RN-01`), `0` = instructor apoyo |
| `ficha_instructor` | `fecha_asignacion` | `DATE` | n/a | `NOT NULL` | Fecha de inicio de asignación (`RN-02`) |
| `ficha_instructor` | `fecha_fin` | `DATE` | n/a | `NULL`, `CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_asignacion)` | Fecha de fin/reasignación histórica |
| `ficha_instructor` | `estado` | `VARCHAR` | 15 | `NOT NULL`, `CHECK` | `'vigente'`, `'finalizada'` |
| `aprendiz` | `id_aprendiz` | `INTEGER` | n/a | `PK` | Entero positivo único de perfil aprendiz |
| `aprendiz` | `id_usuario` | `INTEGER` | n/a | `NOT NULL`, `UNIQUE`, `FK → usuario(id_usuario)`, `ON DELETE RESTRICT` | Relación 1:1 con cuenta de usuario |
| `aprendiz` | `id_ficha` | `INTEGER` | n/a | `NOT NULL`, `FK → ficha(id_ficha)`, `ON DELETE RESTRICT` | Ficha de formación vinculada |
| `aprendiz` | `consentimiento_ley1581` | `SMALLINT` | n/a | `NOT NULL`, `DEFAULT 0`, `CHECK (0,1)` | `1` = aviso de tratamiento biométrico aceptado (`RF-BIO-051`) |
| `aprendiz` | `fecha_consentimiento` | `TIMESTAMP` | n/a | `NULL` | Fecha/hora de constancia del consentimiento |
| `aprendiz` | `estado_vinculacion` | `VARCHAR` | 20 | `NOT NULL`, `CHECK` | `'activo'`, `'egresado'`, `'retirado'` |
| `registro_biometrico` | `id_biometria` | `INTEGER` | n/a | `PK` | Entero positivo único de registro biométrico |
| `registro_biometrico` | `id_aprendiz` | `INTEGER` | n/a | `NOT NULL`, `UNIQUE`, `FK → aprendiz(id_aprendiz)`, `ON DELETE RESTRICT` | Relación 1:1 con aprendiz enrolado |
| `registro_biometrico` | `referencia_cifrada` | `VARCHAR` | 512 | `NULL` | Referencia/plantilla cifrada AES-256 (`NULL` tras baja por egreso, `RN-11`) |
| `registro_biometrico` | `estado` | `VARCHAR` | 20 | `NOT NULL`, `CHECK` | `'activa'`, `'suprimida'` |
| `registro_biometrico` | `fecha_enrolamiento` | `TIMESTAMP` | n/a | `NOT NULL` | Instante de registro biométrico (`RF-BIO-017`) |
| `registro_biometrico` | `fecha_baja` | `TIMESTAMP` | n/a | `NULL` | Instante de eliminación verificable al egreso (`RF-BIO-052`) |
| `sesion` | `id_sesion` | `INTEGER` | n/a | `PK` | Entero positivo único de sesión |
| `sesion` | `id_ficha` | `INTEGER` | n/a | `NOT NULL`, `FK → ficha(id_ficha)`, `ON DELETE RESTRICT` | Ficha de la sesión (`RF-BIO-018`) |
| `sesion` | `id_usuario_instructor` | `INTEGER` | n/a | `NOT NULL`, `FK → usuario(id_usuario)`, `ON DELETE RESTRICT` | Instructor que abrió la sesión |
| `sesion` | `fecha_apertura` | `TIMESTAMP` | n/a | `NOT NULL` | Instante oficial NTP de apertura |
| `sesion` | `fecha_cierre` | `TIMESTAMP` | n/a | `NULL`, `CHECK (fecha_cierre IS NULL OR fecha_cierre >= fecha_apertura)` | Instante de cierre o cancelación (`RF-BIO-022`) |
| `sesion` | `estado` | `VARCHAR` | 15 | `NOT NULL`, `CHECK` | `'activa'`, `'cerrada'`, `'cancelada'` |
| `sesion` | `motivo_cancelacion` | `VARCHAR` | 255 | `NULL` | Obligatorio si `estado = 'cancelada'` (`RN-08`) |
| `sesion` | `ruta_soporte_cancelacion` | `VARCHAR` | 255 | `NULL` | Ruta privada del soporte de cancelación (`RF-BIO-038`) |
| `token_qr` | `id_sesion` | `INTEGER` | n/a | `PK (compuesta)`, `FK → sesion(id_sesion)`, `ON DELETE CASCADE` | Sesión propietaria (entidad débil) |
| `token_qr` | `secuencia_qr` | `INTEGER` | n/a | `PK (compuesta)`, `CHECK (> 0)` | Consecutivo de rotación dentro de la sesión |
| `token_qr` | `firma_aleatoria` | `VARCHAR` | 128 | `NOT NULL`, `UNIQUE` | Token aleatorio firmado con HMAC (`RF-BIO-026`) |
| `token_qr` | `fecha_emision` | `TIMESTAMP` | n/a | `NOT NULL` | Instante de emisión NTP |
| `token_qr` | `fecha_expiracion` | `TIMESTAMP` | n/a | `NOT NULL`, `CHECK (fecha_expiracion > fecha_emision)` | Caducidad estricta (`emision + 15 s`, `RN-04`) |
| `asistencia` | `id_asistencia` | `INTEGER` | n/a | `PK` | Entero positivo único de asistencia |
| `asistencia` | `id_sesion` | `INTEGER` | n/a | `NOT NULL`, `UK1`, `FK → sesion(id_sesion)`, `ON DELETE RESTRICT` | Sesión de formación |
| `asistencia` | `id_aprendiz` | `INTEGER` | n/a | `NOT NULL`, `UK1`, `FK → aprendiz(id_aprendiz)`, `ON DELETE RESTRICT` | Aprendiz (`UK1(id_sesion, id_aprendiz)` garantiza `RN-06`) |
| `asistencia` | `estado` | `VARCHAR` | 15 | `NOT NULL`, `CHECK` | `'presente'`, `'ausente'`, `'tarde'` |
| `asistencia` | `origen` | `VARCHAR` | 25 | `NOT NULL`, `CHECK` | `'biometrica_qr'`, `'manual_contingencia'` (`RF-BIO-037`) |
| `asistencia` | `marca_tiempo` | `TIMESTAMP` | n/a | `NOT NULL` | Instante NTP del registro |
| `asistencia` | `motivo_manual` | `VARCHAR` | 255 | `NULL` | Causa obligatoria cuando `origen = 'manual_contingencia'` (`RN-07`) |
| `asistencia` | `id_usuario_registro` | `INTEGER` | n/a | `NOT NULL`, `FK → usuario(id_usuario)`, `ON DELETE RESTRICT` | Actor que registró o corrigió la asistencia |
| `incidencia` | `id_incidencia` | `INTEGER` | n/a | `PK` | Entero positivo único de incidencia |
| `incidencia` | `id_sesion` | `INTEGER` | n/a | `NOT NULL`, `FK → sesion(id_sesion)`, `ON DELETE RESTRICT` | Sesión donde ocurrió el evento |
| `incidencia` | `id_aprendiz` | `INTEGER` | n/a | `NOT NULL`, `FK → aprendiz(id_aprendiz)`, `ON DELETE RESTRICT` | Aprendiz involucrado |
| `incidencia` | `tipo_incidencia` | `VARCHAR` | 40 | `NOT NULL`, `CHECK` | `'limite_intentos'`, `'qr_anomalo'`, `'fallo_lector'`, `'conectividad'` |
| `incidencia` | `intentos_fallidos` | `INTEGER` | n/a | `NOT NULL`, `CHECK (>= 0)` | Número de intentos acumulados (`RN-05`) |
| `incidencia` | `estado` | `VARCHAR` | 20 | `NOT NULL`, `CHECK` | `'pendiente'`, `'resuelta'`, `'rechazada'` |
| `incidencia` | `decision_instructor` | `VARCHAR` | 255 | `NULL` | Justificación auditada de resolución (`RF-BIO-033`) |
| `incidencia` | `id_usuario_resuelve` | `INTEGER` | n/a | `NULL`, `FK → usuario(id_usuario)`, `ON DELETE SET NULL` | Instructor que resolvió la incidencia |
| `incidencia` | `fecha_resolucion` | `TIMESTAMP` | n/a | `NULL` | Instante de resolución |
| `excusa` | `id_excusa` | `INTEGER` | n/a | `PK` | Entero positivo único de excusa |
| `excusa` | `id_aprendiz` | `INTEGER` | n/a | `NOT NULL`, `FK → aprendiz(id_aprendiz)`, `ON DELETE RESTRICT` | Aprendiz que radica (`RF-BIO-040`) |
| `excusa` | `id_sesion` | `INTEGER` | n/a | `NOT NULL`, `FK → sesion(id_sesion)`, `ON DELETE RESTRICT` | Sesión/fecha relacionada |
| `excusa` | `tipo_excusa` | `VARCHAR` | 40 | `NOT NULL` | Categoría (médica, calamidad, institucional) |
| `excusa` | `descripcion` | `VARCHAR` | 500 | `NOT NULL` | Explicación del aprendiz |
| `excusa` | `ruta_soporte` | `VARCHAR` | 255 | `NULL` | Ruta en almacenamiento privado validado (`RF-BIO-041`) |
| `excusa` | `estado` | `VARCHAR` | 20 | `NOT NULL`, `CHECK` | `'pendiente'`, `'recibida'` (`RN-09`) |
| `excusa` | `id_usuario_confirma` | `INTEGER` | n/a | `NULL`, `FK → usuario(id_usuario)`, `ON DELETE SET NULL` | Instructor que confirmó recepción (`RF-BIO-042`) |
| `excusa` | `fecha_recepcion` | `TIMESTAMP` | n/a | `NULL` | Fecha/hora de confirmación de recepción |
| `auditoria` | `id_auditoria` | `INTEGER` | n/a | `PK` | Entero positivo único de evento (solo inserción) |
| `auditoria` | `id_usuario_actor` | `INTEGER` | n/a | `NOT NULL`, `FK → usuario(id_usuario)`, `ON DELETE RESTRICT` | Actor que ejecutó la operación (`RN-12`) |
| `auditoria` | `operacion` | `VARCHAR` | 60 | `NOT NULL` | Acción ejecutada (alta, reasignación, corrección, cierre, baja) |
| `auditoria` | `recurso` | `VARCHAR` | 80 | `NOT NULL` | Entidad/ID afectado (`RF-BIO-050`) |
| `auditoria` | `valor_anterior` | `VARCHAR` | 500 | `NULL` | Estado previo en correcciones (`RF-BIO-039`, sin biometría) |
| `auditoria` | `valor_nuevo` | `VARCHAR` | 500 | `NULL` | Estado posterior (sin huellas ni claves, `RF-BIO-053`) |
| `auditoria` | `fecha_evento` | `TIMESTAMP` | n/a | `NOT NULL` | Instante NTP inmutable |
| `auditoria` | `resultado` | `VARCHAR` | 20 | `NOT NULL`, `CHECK` | `'exito'`, `'denegado'`, `'error'` |
| `parametro_sistema` | `id_parametro` | `INTEGER` | n/a | `PK` | Entero positivo único de parámetro |
| `parametro_sistema` | `clave` | `VARCHAR` | 50 | `NOT NULL`, `UNIQUE` | Nombre del parámetro (`qr_rotacion_seg`, `qr_ventana_seg`, `max_intentos`) |
| `parametro_sistema` | `valor` | `VARCHAR` | 100 | `NOT NULL` | Valor vigente configurable (`RF-BIO-010`, `RNF-BIO-019`) |
| `parametro_sistema` | `descripcion` | `VARCHAR` | 200 | `NOT NULL` | Propósito operativo |
| `parametro_sistema` | `id_usuario_actualiza` | `INTEGER` | n/a | `NOT NULL`, `FK → usuario(id_usuario)`, `ON DELETE RESTRICT` | Administrador que modificó el parámetro |
| `parametro_sistema` | `fecha_actualizacion` | `TIMESTAMP` | n/a | `NOT NULL` | Instante del último cambio |
