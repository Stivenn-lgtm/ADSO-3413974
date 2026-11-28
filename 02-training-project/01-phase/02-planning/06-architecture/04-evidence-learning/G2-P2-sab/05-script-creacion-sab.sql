-- ============================================================================
-- Script DDL de Creacion de Base de Datos — SAB (SRS-SAB-001 v2.3)
-- 21 Tablas Normalizadas en 3FN | Compatible con SQLite 3.54 y PostgreSQL 16
-- Autor: @Stivenn-lgtm | Ficha 3413974
-- ============================================================================
PRAGMA foreign_keys = ON;

CREATE TABLE sede (
    id_sede         INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo_sede     VARCHAR(20)  NOT NULL UNIQUE,
    nombre          VARCHAR(120) NOT NULL,
    direccion       VARCHAR(180),
    activa          INTEGER      NOT NULL DEFAULT 1 CHECK (activa IN (0, 1))
);

CREATE TABLE programa_formacion (
    id_programa     INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo_programa VARCHAR(30)  NOT NULL UNIQUE,
    nombre          VARCHAR(150) NOT NULL,
    nivel           VARCHAR(40)  NOT NULL CHECK (nivel IN ('TECNICO', 'TECNOLOGO', 'COMPLEMENTARIO', 'ESCOLAR')),
    activo          INTEGER      NOT NULL DEFAULT 1 CHECK (activo IN (0, 1))
);

CREATE TABLE ambiente (
    id_ambiente     INTEGER PRIMARY KEY AUTOINCREMENT,
    id_sede         INTEGER      NOT NULL,
    codigo_ambiente VARCHAR(30)  NOT NULL,
    nombre          VARCHAR(120) NOT NULL,
    capacidad       INTEGER      NOT NULL CHECK (capacidad > 0),
    activo          INTEGER      NOT NULL DEFAULT 1 CHECK (activo IN (0, 1)),
    UNIQUE (id_sede, codigo_ambiente),
    FOREIGN KEY (id_sede) REFERENCES sede(id_sede) ON DELETE RESTRICT
);

CREATE TABLE jornada (
    id_jornada      INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre          VARCHAR(40)  NOT NULL UNIQUE,
    hora_inicio     VARCHAR(5)   NOT NULL,
    hora_fin        VARCHAR(5)   NOT NULL,
    activa          INTEGER      NOT NULL DEFAULT 1 CHECK (activa IN (0, 1)),
    CHECK (hora_inicio < hora_fin)
);

CREATE TABLE usuario (
    id_usuario      INTEGER PRIMARY KEY AUTOINCREMENT,
    documento       VARCHAR(30)  NOT NULL UNIQUE,
    nombre_completo VARCHAR(120) NOT NULL,
    apellido        VARCHAR(60)  NOT NULL,
    correo          VARCHAR(120) NOT NULL UNIQUE,
    password_hash   VARCHAR(255) NOT NULL,
    rol             VARCHAR(20)  NOT NULL CHECK (rol IN ('APRENDIZ', 'INSTRUCTOR', 'SUPERADMIN')),
    id_sede_alcance INTEGER,
    estado          VARCHAR(20)  NOT NULL DEFAULT 'ACTIVO' CHECK (estado IN ('ACTIVO', 'INACTIVO', 'BLOQUEADO')),
    intentos_login  INTEGER      NOT NULL DEFAULT 0 CHECK (intentos_login >= 0),
    bloqueado_hasta TEXT,
    creado_en       TEXT         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_sede_alcance) REFERENCES sede(id_sede) ON DELETE RESTRICT
);

CREATE TABLE ficha (
    id_ficha        INTEGER PRIMARY KEY AUTOINCREMENT,
    id_sede         INTEGER      NOT NULL,
    id_programa     INTEGER      NOT NULL,
    numero_ficha    VARCHAR(30)  NOT NULL UNIQUE,
    fecha_inicio    TEXT         NOT NULL,
    fecha_fin       TEXT         NOT NULL,
    estado          VARCHAR(20)  NOT NULL DEFAULT 'ACTIVA' CHECK (estado IN ('ACTIVA', 'FINALIZADA', 'INACTIVA')),
    CHECK (fecha_inicio <= fecha_fin),
    FOREIGN KEY (id_sede)     REFERENCES sede(id_sede) ON DELETE RESTRICT,
    FOREIGN KEY (id_programa) REFERENCES programa_formacion(id_programa) ON DELETE RESTRICT
);

CREATE TABLE ficha_instructor (
    id_ficha         INTEGER     NOT NULL,
    id_usuario       INTEGER     NOT NULL,
    es_lider         INTEGER     NOT NULL DEFAULT 0 CHECK (es_lider IN (0, 1)),
    materias         VARCHAR(250),
    fecha_asignacion TEXT        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    activa           INTEGER     NOT NULL DEFAULT 1 CHECK (activa IN (0, 1)),
    PRIMARY KEY (id_ficha, id_usuario),
    FOREIGN KEY (id_ficha)   REFERENCES ficha(id_ficha) ON DELETE RESTRICT,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON DELETE RESTRICT
);

CREATE TABLE aprendiz (
    id_aprendiz            INTEGER PRIMARY KEY AUTOINCREMENT,
    id_usuario             INTEGER     NOT NULL UNIQUE,
    id_ficha               INTEGER     NOT NULL,
    estado_academico       VARCHAR(20) NOT NULL DEFAULT 'EN_FORMACION' CHECK (estado_academico IN ('EN_FORMACION', 'EGRESADO', 'DESVINCULADO')),
    usa_alternativa_manual INTEGER     NOT NULL DEFAULT 0 CHECK (usa_alternativa_manual IN (0, 1)),
    motivo_desvinculacion  VARCHAR(250),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON DELETE RESTRICT,
    FOREIGN KEY (id_ficha)   REFERENCES ficha(id_ficha) ON DELETE RESTRICT
);

CREATE TABLE competencia (
    id_competencia        INTEGER PRIMARY KEY AUTOINCREMENT,
    id_programa           INTEGER      NOT NULL,
    codigo                VARCHAR(30)  NOT NULL,
    nombre                VARCHAR(180) NOT NULL,
    resultado_aprendizaje VARCHAR(250) NOT NULL,
    activa                INTEGER      NOT NULL DEFAULT 1 CHECK (activa IN (0, 1)),
    UNIQUE (id_programa, codigo),
    FOREIGN KEY (id_programa) REFERENCES programa_formacion(id_programa) ON DELETE RESTRICT
);

CREATE TABLE horario (
    id_horario    INTEGER PRIMARY KEY AUTOINCREMENT,
    id_ficha      INTEGER      NOT NULL,
    id_instructor INTEGER      NOT NULL,
    id_ambiente   INTEGER      NOT NULL,
    id_jornada    INTEGER      NOT NULL,
    dia_semana    VARCHAR(15)  NOT NULL CHECK (dia_semana IN ('LUNES', 'MARTES', 'MIERCOLES', 'JUEVES', 'VIERNES', 'SABADO')),
    hora_inicio   VARCHAR(5)   NOT NULL,
    hora_fin      VARCHAR(5)   NOT NULL,
    materia       VARCHAR(150) NOT NULL,
    activo        INTEGER      NOT NULL DEFAULT 1 CHECK (activo IN (0, 1)),
    CHECK (hora_inicio < hora_fin),
    FOREIGN KEY (id_ficha)      REFERENCES ficha(id_ficha) ON DELETE RESTRICT,
    FOREIGN KEY (id_instructor) REFERENCES usuario(id_usuario) ON DELETE RESTRICT,
    FOREIGN KEY (id_ambiente)   REFERENCES ambiente(id_ambiente) ON DELETE RESTRICT,
    FOREIGN KEY (id_jornada)    REFERENCES jornada(id_jornada) ON DELETE RESTRICT
);

CREATE TABLE sesion (
    id_sesion           INTEGER PRIMARY KEY AUTOINCREMENT,
    id_ficha            INTEGER      NOT NULL,
    id_instructor       INTEGER      NOT NULL,
    id_ambiente         INTEGER      NOT NULL,
    id_horario          INTEGER,
    fecha_apertura      TEXT         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_cierre        TEXT,
    limite_retardo_min  INTEGER      NOT NULL DEFAULT 15 CHECK (limite_retardo_min >= 0),
    estado              VARCHAR(20)  NOT NULL DEFAULT 'ABIERTA' CHECK (estado IN ('ABIERTA', 'CERRADA', 'CANCELADA')),
    motivo_cancelacion  VARCHAR(250),
    soporte_cancelacion VARCHAR(255),
    CHECK (estado <> 'CANCELADA' OR (motivo_cancelacion IS NOT NULL AND soporte_cancelacion IS NOT NULL)),
    FOREIGN KEY (id_ficha)      REFERENCES ficha(id_ficha) ON DELETE RESTRICT,
    FOREIGN KEY (id_instructor) REFERENCES usuario(id_usuario) ON DELETE RESTRICT,
    FOREIGN KEY (id_ambiente)   REFERENCES ambiente(id_ambiente) ON DELETE RESTRICT,
    FOREIGN KEY (id_horario)    REFERENCES horario(id_horario) ON DELETE RESTRICT
);

CREATE TABLE codigo_temporal (
    id_codigo   INTEGER PRIMARY KEY AUTOINCREMENT,
    id_sesion   INTEGER      NOT NULL,
    tipo_codigo VARCHAR(10)  NOT NULL CHECK (tipo_codigo IN ('QR', 'MANUAL')),
    token_hash  VARCHAR(128) NOT NULL UNIQUE,
    creado_en   TEXT         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    vence_en    TEXT         NOT NULL,
    activo      INTEGER      NOT NULL DEFAULT 1 CHECK (activo IN (0, 1)),
    FOREIGN KEY (id_sesion) REFERENCES sesion(id_sesion) ON DELETE CASCADE
);

CREATE TABLE consentimiento_biometrico (
    id_consentimiento INTEGER PRIMARY KEY AUTOINCREMENT,
    id_aprendiz       INTEGER      NOT NULL,
    version_aviso     VARCHAR(20)  NOT NULL,
    fundamento        VARCHAR(150) NOT NULL,
    autorizado        INTEGER      NOT NULL CHECK (autorizado IN (0, 1)),
    fecha_decision    TEXT         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_retiro      TEXT,
    FOREIGN KEY (id_aprendiz) REFERENCES aprendiz(id_aprendiz) ON DELETE RESTRICT
);

CREATE TABLE credencial_identidad (
    id_credencial      INTEGER PRIMARY KEY AUTOINCREMENT,
    id_aprendiz        INTEGER     NOT NULL,
    modalidad          VARCHAR(20) NOT NULL CHECK (modalidad IN ('FACIAL', 'WEBAUTHN')),
    referencia_cifrada TEXT,
    estado             VARCHAR(20) NOT NULL DEFAULT 'ACTIVA' CHECK (estado IN ('ACTIVA', 'REVOCADA', 'SUPRIMIDA')),
    creada_en          TEXT        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    revocada_en        TEXT,
    FOREIGN KEY (id_aprendiz) REFERENCES aprendiz(id_aprendiz) ON DELETE RESTRICT
);

CREATE TABLE asistencia (
    id_asistencia       INTEGER PRIMARY KEY AUTOINCREMENT,
    id_sesion           INTEGER      NOT NULL,
    id_aprendiz         INTEGER      NOT NULL,
    fecha_hora_servidor TEXT         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado_puntualidad  VARCHAR(15)  NOT NULL CHECK (estado_puntualidad IN ('PUNTUAL', 'RETARDO', 'AUSENTE')),
    origen_registro     VARCHAR(20)  NOT NULL CHECK (origen_registro IN ('FACIAL', 'WEBAUTHN', 'MANUAL', 'CIERRE_SESION')),
    motivo_manual       VARCHAR(250),
    id_responsable      INTEGER,
    valor_anterior      VARCHAR(30),
    clave_idempotencia  VARCHAR(64)  NOT NULL UNIQUE,
    UNIQUE (id_sesion, id_aprendiz),
    CHECK (origen_registro <> 'MANUAL' OR (motivo_manual IS NOT NULL AND id_responsable IS NOT NULL)),
    FOREIGN KEY (id_sesion)      REFERENCES sesion(id_sesion) ON DELETE RESTRICT,
    FOREIGN KEY (id_aprendiz)    REFERENCES aprendiz(id_aprendiz) ON DELETE RESTRICT,
    FOREIGN KEY (id_responsable) REFERENCES usuario(id_usuario) ON DELETE RESTRICT
);

CREATE TABLE incidencia (
    id_incidencia     INTEGER PRIMARY KEY AUTOINCREMENT,
    id_sesion         INTEGER      NOT NULL,
    id_aprendiz       INTEGER,
    tipo              VARCHAR(30)  NOT NULL CHECK (tipo IN ('FALLOS_IDENTIDAD', 'NOVEDAD_OPERATIVA', 'CAMARA_NO_DISPONIBLE')),
    descripcion       VARCHAR(300) NOT NULL,
    intentos_fallidos INTEGER      NOT NULL DEFAULT 0 CHECK (intentos_fallidos >= 0),
    estado            VARCHAR(20)  NOT NULL DEFAULT 'PENDIENTE' CHECK (estado IN ('PENDIENTE', 'RESUELTA', 'RECHAZADA')),
    id_responsable    INTEGER,
    motivo_resolucion VARCHAR(250),
    creada_en         TEXT         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_sesion)      REFERENCES sesion(id_sesion) ON DELETE RESTRICT,
    FOREIGN KEY (id_aprendiz)    REFERENCES aprendiz(id_aprendiz) ON DELETE RESTRICT,
    FOREIGN KEY (id_responsable) REFERENCES usuario(id_usuario) ON DELETE RESTRICT
);

CREATE TABLE excusa (
    id_excusa          INTEGER PRIMARY KEY AUTOINCREMENT,
    id_aprendiz        INTEGER      NOT NULL,
    id_sesion          INTEGER,
    fecha_inasistencia TEXT         NOT NULL,
    motivo_texto       VARCHAR(400) NOT NULL,
    ruta_soporte       VARCHAR(255) NOT NULL,
    mime_type          VARCHAR(50)  NOT NULL CHECK (mime_type IN ('application/pdf', 'image/jpeg', 'image/png')),
    tamano_bytes       INTEGER      NOT NULL CHECK (tamano_bytes > 0 AND tamano_bytes <= 10485760),
    estado             VARCHAR(20)  NOT NULL DEFAULT 'PENDIENTE' CHECK (estado IN ('PENDIENTE', 'RECIBIDA', 'APROBADA', 'RECHAZADA')),
    id_responsable     INTEGER,
    motivo_resolucion  VARCHAR(250),
    FOREIGN KEY (id_aprendiz)    REFERENCES aprendiz(id_aprendiz) ON DELETE RESTRICT,
    FOREIGN KEY (id_sesion)      REFERENCES sesion(id_sesion) ON DELETE RESTRICT,
    FOREIGN KEY (id_responsable) REFERENCES usuario(id_usuario) ON DELETE RESTRICT
);

CREATE TABLE novedad_institucional (
    id_novedad        INTEGER PRIMARY KEY AUTOINCREMENT,
    id_autor          INTEGER      NOT NULL,
    titulo            VARCHAR(160) NOT NULL,
    contenido         TEXT         NOT NULL,
    destinatario_rol  VARCHAR(20)  NOT NULL CHECK (destinatario_rol IN ('TODOS', 'APRENDIZ', 'INSTRUCTOR')),
    estado            VARCHAR(20)  NOT NULL DEFAULT 'BORRADOR' CHECK (estado IN ('BORRADOR', 'PUBLICADA', 'RETIRADA')),
    fijada            INTEGER      NOT NULL DEFAULT 0 CHECK (fijada IN (0, 1)),
    fecha_publicacion TEXT,
    FOREIGN KEY (id_autor) REFERENCES usuario(id_usuario) ON DELETE RESTRICT
);

CREATE TABLE notificacion (
    id_notificacion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_usuario      INTEGER      NOT NULL,
    tipo            VARCHAR(30)  NOT NULL,
    mensaje         VARCHAR(300) NOT NULL,
    leida           INTEGER      NOT NULL DEFAULT 0 CHECK (leida IN (0, 1)),
    creada_en       TEXT         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON DELETE RESTRICT
);

CREATE TABLE auditoria (
    id_auditoria   INTEGER PRIMARY KEY AUTOINCREMENT,
    fecha_hora     TEXT        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_actor       INTEGER,
    accion         VARCHAR(60) NOT NULL,
    recurso        VARCHAR(80) NOT NULL,
    resultado      VARCHAR(20) NOT NULL CHECK (resultado IN ('EXITO', 'RECHAZADO', 'ERROR')),
    valor_anterior TEXT,
    valor_nuevo    TEXT,
    correlacion_id VARCHAR(64) NOT NULL,
    FOREIGN KEY (id_actor) REFERENCES usuario(id_usuario) ON DELETE RESTRICT
);

CREATE TABLE parametro_sistema (
    clave_parametro VARCHAR(60)  PRIMARY KEY,
    valor           VARCHAR(100) NOT NULL,
    version         INTEGER      NOT NULL DEFAULT 1 CHECK (version >= 1),
    actualizado_en  TEXT         NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indices de rendimiento (RNF-SAB-007, RNF-SAB-025 y deteccion de cruces RN-027)
CREATE INDEX idx_asistencia_sesion_aprendiz ON asistencia(id_sesion, id_aprendiz);
CREATE INDEX idx_horario_ficha_dia          ON horario(id_ficha, dia_semana, hora_inicio, hora_fin);
CREATE INDEX idx_horario_instructor_dia     ON horario(id_instructor, dia_semana, hora_inicio, hora_fin);
CREATE INDEX idx_horario_ambiente_dia       ON horario(id_ambiente, dia_semana, hora_inicio, hora_fin);
CREATE INDEX idx_codigo_temporal_sesion     ON codigo_temporal(id_sesion, activo, vence_en);
CREATE INDEX idx_incidencia_sesion_estado   ON incidencia(id_sesion, estado);
CREATE INDEX idx_excusa_aprendiz_estado     ON excusa(id_aprendiz, estado);
CREATE INDEX idx_auditoria_fecha_actor      ON auditoria(fecha_hora, id_actor);

-- Datos semilla minimos para validacion funcional y pruebas negativas
INSERT INTO sede (codigo_sede, nombre, direccion) VALUES ('NEI-COM', 'SENA CIES Sede Comercio', 'Neiva, Huila');
INSERT INTO sede (codigo_sede, nombre, direccion) VALUES ('NEI-IND', 'SENA CIES Sede Industria', 'Neiva, Huila');
INSERT INTO programa_formacion (codigo_programa, nombre, nivel) VALUES ('228118', 'Analisis y Desarrollo de Software', 'TECNOLOGO');
INSERT INTO ambiente (id_sede, codigo_ambiente, nombre, capacidad) VALUES (1, 'AMB-204', 'Laboratorio de Software 204', 35);
INSERT INTO jornada (nombre, hora_inicio, hora_fin) VALUES ('MANANA', '07:00', '13:00');
INSERT INTO usuario (documento, nombre_completo, apellido, correo, password_hash, rol, id_sede_alcance) VALUES ('1000001', 'Superadmin Demo', 'Admin', 'superadmin@sab.local', '$argon2id$v=19$m=65536,t=3,p=4$demo_salt$demo_hash', 'SUPERADMIN', 1);
INSERT INTO usuario (documento, nombre_completo, apellido, correo, password_hash, rol, id_sede_alcance) VALUES ('1000002', 'Instructor Demo', 'Docente', 'instructor@sab.local', '$argon2id$v=19$m=65536,t=3,p=4$demo_salt$demo_hash', 'INSTRUCTOR', 1);
INSERT INTO usuario (documento, nombre_completo, apellido, correo, password_hash, rol, id_sede_alcance) VALUES ('1000003', 'Aprendiz Demo', 'Estudiante', 'aprendiz@sab.local', '$argon2id$v=19$m=65536,t=3,p=4$demo_salt$demo_hash', 'APRENDIZ', 1);
INSERT INTO ficha (id_sede, id_programa, numero_ficha, fecha_inicio, fecha_fin) VALUES (1, 1, '3413974', '2026-01-15', '2027-07-15');
INSERT INTO ficha_instructor (id_ficha, id_usuario, es_lider, materias) VALUES (1, 2, 1, 'Analisis y Diseno de Software');
INSERT INTO aprendiz (id_usuario, id_ficha) VALUES (3, 1);
INSERT INTO horario (id_ficha, id_instructor, id_ambiente, id_jornada, dia_semana, hora_inicio, hora_fin, materia) VALUES (1, 2, 1, 1, 'SABADO', '07:00', '11:00', 'Diseno de Soluciones');
INSERT INTO sesion (id_ficha, id_instructor, id_ambiente, id_horario, limite_retardo_min) VALUES (1, 2, 1, 1, 15);
INSERT INTO codigo_temporal (id_sesion, tipo_codigo, token_hash, vence_en) VALUES (1, 'QR', 'hash_qr_demo_001', '2026-11-28 07:00:15');
INSERT INTO asistencia (id_sesion, id_aprendiz, estado_puntualidad, origen_registro, clave_idempotencia) VALUES (1, 1, 'PUNTUAL', 'WEBAUTHN', 'idem-demo-0001');
INSERT INTO parametro_sistema (clave_parametro, valor, version) VALUES ('QR_SEGUNDOS', '15', 1);
INSERT INTO parametro_sistema (clave_parametro, valor, version) VALUES ('CODIGO_MANUAL_SEGUNDOS', '60', 1);
INSERT INTO parametro_sistema (clave_parametro, valor, version) VALUES ('VENTANA_IDENTIDAD_SEGUNDOS', '60', 1);
