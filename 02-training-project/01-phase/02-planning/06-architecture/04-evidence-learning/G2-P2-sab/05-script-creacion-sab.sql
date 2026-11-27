-- =============================================================================
-- B5 · SCRIPT SQL DE CREACIÓN DEL MODELO RELACIONAL (3FN) — SISTEMA SAB
-- Proyecto: Sistema de Asistencia Biométrica (SAB) · Ficha 3413974 (SENA CIES)
-- Autor: @Stivenn-lgtm
-- Estándar SQL ANSI compatible con PostgreSQL 16 y SQLite 3 (PRAGMA foreign_keys = ON)
-- 14 tablas, PK, FK con ON DELETE/ON UPDATE, NOT NULL, UNIQUE, 15 CHECK e índices.
-- =============================================================================

-- 1. SEDE
CREATE TABLE sede (
    id_sede      INTEGER      PRIMARY KEY,
    codigo_sede  VARCHAR(20)  NOT NULL UNIQUE,
    nombre       VARCHAR(100) NOT NULL,
    ciudad       VARCHAR(60)  NOT NULL,
    estado       VARCHAR(15)  NOT NULL DEFAULT 'activa',
    CONSTRAINT ck_sede_estado CHECK (estado IN ('activa', 'inactiva'))
);

-- 2. PROGRAMA_FORMACION
CREATE TABLE programa_formacion (
    id_programa      INTEGER      PRIMARY KEY,
    codigo_programa  VARCHAR(20)  NOT NULL UNIQUE,
    nombre_programa  VARCHAR(120) NOT NULL,
    nivel_formacion  VARCHAR(30)  NOT NULL,
    CONSTRAINT ck_programa_nivel CHECK (nivel_formacion IN ('tecnico', 'tecnologo', 'complementaria'))
);

-- 3. USUARIO
CREATE TABLE usuario (
    id_usuario           INTEGER      PRIMARY KEY,
    documento            VARCHAR(20)  NOT NULL UNIQUE,
    nombre_institucional VARCHAR(120) NOT NULL,
    rol                  VARCHAR(20)  NOT NULL,
    hash_contrasena      VARCHAR(255) NOT NULL,
    sal_contrasena       VARCHAR(64)  NOT NULL,
    estado               VARCHAR(15)  NOT NULL DEFAULT 'activo',
    intentos_login       INTEGER      NOT NULL DEFAULT 0,
    ultimo_acceso        TIMESTAMP    NULL,
    CONSTRAINT ck_usuario_rol      CHECK (rol IN ('aprendiz', 'instructor', 'coordinador', 'administrador')),
    CONSTRAINT ck_usuario_estado   CHECK (estado IN ('activo', 'inactivo', 'bloqueado')),
    CONSTRAINT ck_usuario_intentos CHECK (intentos_login >= 0)
);

-- 4. FICHA
CREATE TABLE ficha (
    id_ficha      INTEGER     PRIMARY KEY,
    id_sede       INTEGER     NOT NULL,
    id_programa   INTEGER     NOT NULL,
    codigo_ficha  VARCHAR(20) NOT NULL UNIQUE,
    jornada       VARCHAR(20) NOT NULL,
    estado        VARCHAR(15) NOT NULL DEFAULT 'activa',
    CONSTRAINT fk_ficha_sede     FOREIGN KEY (id_sede)     REFERENCES sede (id_sede)                  ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ficha_programa FOREIGN KEY (id_programa) REFERENCES programa_formacion (id_programa) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_ficha_jornada  CHECK (jornada IN ('manana', 'tarde', 'noche', 'mixta')),
    CONSTRAINT ck_ficha_estado   CHECK (estado  IN ('activa', 'finalizada', 'inactiva'))
);

-- 5. FICHA_INSTRUCTOR (Tabla intermedia N:M con histórico de liderazgo RN-01/RN-02)
CREATE TABLE ficha_instructor (
    id_asignacion         INTEGER     PRIMARY KEY,
    id_ficha              INTEGER     NOT NULL,
    id_usuario_instructor INTEGER     NOT NULL,
    es_lider              SMALLINT    NOT NULL DEFAULT 0,
    fecha_asignacion      DATE        NOT NULL,
    fecha_fin             DATE        NULL,
    estado                VARCHAR(15) NOT NULL DEFAULT 'vigente',
    CONSTRAINT fk_fi_ficha      FOREIGN KEY (id_ficha)              REFERENCES ficha (id_ficha)       ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_fi_instructor FOREIGN KEY (id_usuario_instructor) REFERENCES usuario (id_usuario)   ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_fi_es_lider   CHECK (es_lider IN (0, 1)),
    CONSTRAINT ck_fi_fechas     CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_asignacion),
    CONSTRAINT ck_fi_estado     CHECK (estado IN ('vigente', 'finalizada'))
);

-- 6. APRENDIZ (Relación 1:1 con USUARIO + 1:N con FICHA)
CREATE TABLE aprendiz (
    id_aprendiz            INTEGER     PRIMARY KEY,
    id_usuario             INTEGER     NOT NULL UNIQUE,
    id_ficha               INTEGER     NOT NULL,
    consentimiento_ley1581 SMALLINT    NOT NULL DEFAULT 0,
    fecha_consentimiento   TIMESTAMP   NULL,
    estado_vinculacion     VARCHAR(20) NOT NULL DEFAULT 'activo',
    CONSTRAINT fk_aprendiz_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_aprendiz_ficha   FOREIGN KEY (id_ficha)   REFERENCES ficha (id_ficha)     ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_aprendiz_consent CHECK (consentimiento_ley1581 IN (0, 1)),
    CONSTRAINT ck_aprendiz_estado  CHECK (estado_vinculacion IN ('activo', 'egresado', 'retirado'))
);

-- 7. REGISTRO_BIOMETRICO (Relación 1:1 con APRENDIZ · Baja al egreso RN-11)
CREATE TABLE registro_biometrico (
    id_biometria       INTEGER      PRIMARY KEY,
    id_aprendiz        INTEGER      NOT NULL UNIQUE,
    referencia_cifrada VARCHAR(512) NULL,
    estado             VARCHAR(20)  NOT NULL DEFAULT 'activa',
    fecha_enrolamiento TIMESTAMP    NOT NULL,
    fecha_baja         TIMESTAMP    NULL,
    CONSTRAINT fk_bio_aprendiz FOREIGN KEY (id_aprendiz) REFERENCES aprendiz (id_aprendiz) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_bio_estado   CHECK (estado IN ('activa', 'suprimida')),
    CONSTRAINT ck_bio_baja     CHECK ((estado = 'activa' AND referencia_cifrada IS NOT NULL) OR (estado = 'suprimida' AND fecha_baja IS NOT NULL))
);

-- 8. SESION
CREATE TABLE sesion (
    id_sesion                INTEGER      PRIMARY KEY,
    id_ficha                 INTEGER      NOT NULL,
    id_usuario_instructor    INTEGER      NOT NULL,
    fecha_apertura           TIMESTAMP    NOT NULL,
    fecha_cierre             TIMESTAMP    NULL,
    estado                   VARCHAR(15)  NOT NULL DEFAULT 'activa',
    motivo_cancelacion       VARCHAR(255) NULL,
    ruta_soporte_cancelacion VARCHAR(255) NULL,
    CONSTRAINT fk_sesion_ficha      FOREIGN KEY (id_ficha)              REFERENCES ficha (id_ficha)     ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_sesion_instructor FOREIGN KEY (id_usuario_instructor) REFERENCES usuario (id_usuario) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_sesion_fechas     CHECK (fecha_cierre IS NULL OR fecha_cierre >= fecha_apertura),
    CONSTRAINT ck_sesion_estado     CHECK (estado IN ('activa', 'cerrada', 'cancelada')),
    CONSTRAINT ck_sesion_cancel     CHECK (estado <> 'cancelada' OR (motivo_cancelacion IS NOT NULL AND ruta_soporte_cancelacion IS NOT NULL))
);

-- 9. TOKEN_QR (Entidad débil dependiente de SESION · ON DELETE CASCADE)
CREATE TABLE token_qr (
    id_sesion        INTEGER      NOT NULL,
    secuencia_qr     INTEGER      NOT NULL,
    firma_aleatoria  VARCHAR(128) NOT NULL UNIQUE,
    fecha_emision    TIMESTAMP    NOT NULL,
    fecha_expiracion TIMESTAMP    NOT NULL,
    CONSTRAINT pk_token_qr        PRIMARY KEY (id_sesion, secuencia_qr),
    CONSTRAINT fk_token_qr_sesion FOREIGN KEY (id_sesion) REFERENCES sesion (id_sesion) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ck_token_qr_seq    CHECK (secuencia_qr > 0),
    CONSTRAINT ck_token_qr_exp    CHECK (fecha_expiracion > fecha_emision)
);

-- 10. ASISTENCIA (Unicidad RN-06: un aprendiz no puede duplicar asistencia en la misma sesión)
CREATE TABLE asistencia (
    id_asistencia       INTEGER      PRIMARY KEY,
    id_sesion           INTEGER      NOT NULL,
    id_aprendiz         INTEGER      NOT NULL,
    estado              VARCHAR(15)  NOT NULL,
    origen              VARCHAR(25)  NOT NULL,
    marca_tiempo        TIMESTAMP    NOT NULL,
    motivo_manual       VARCHAR(255) NULL,
    id_usuario_registro INTEGER      NOT NULL,
    CONSTRAINT uk_asistencia_sesion_aprendiz UNIQUE (id_sesion, id_aprendiz),
    CONSTRAINT fk_asistencia_sesion   FOREIGN KEY (id_sesion)           REFERENCES sesion (id_sesion)     ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_asistencia_aprendiz FOREIGN KEY (id_aprendiz)         REFERENCES aprendiz (id_aprendiz) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_asistencia_usuario  FOREIGN KEY (id_usuario_registro) REFERENCES usuario (id_usuario)   ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_asistencia_estado   CHECK (estado IN ('presente', 'ausente', 'tarde')),
    CONSTRAINT ck_asistencia_origen   CHECK (origen IN ('biometrica_qr', 'manual_contingencia')),
    CONSTRAINT ck_asistencia_manual   CHECK (origen <> 'manual_contingencia' OR motivo_manual IS NOT NULL)
);

-- 11. INCIDENCIA (Escalamiento por >= 3 intentos fallidos RN-05)
CREATE TABLE incidencia (
    id_incidencia       INTEGER      PRIMARY KEY,
    id_sesion           INTEGER      NOT NULL,
    id_aprendiz         INTEGER      NOT NULL,
    tipo_incidencia     VARCHAR(40)  NOT NULL,
    intentos_fallidos   INTEGER      NOT NULL DEFAULT 0,
    estado              VARCHAR(20)  NOT NULL DEFAULT 'pendiente',
    decision_instructor VARCHAR(255) NULL,
    id_usuario_resuelve INTEGER      NULL,
    fecha_resolucion    TIMESTAMP    NULL,
    CONSTRAINT fk_incidencia_sesion   FOREIGN KEY (id_sesion)           REFERENCES sesion (id_sesion)     ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_incidencia_aprendiz FOREIGN KEY (id_aprendiz)         REFERENCES aprendiz (id_aprendiz) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_incidencia_resuelve FOREIGN KEY (id_usuario_resuelve) REFERENCES usuario (id_usuario)   ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT ck_incidencia_tipo     CHECK (tipo_incidencia IN ('limite_intentos', 'qr_anomalo', 'fallo_lector', 'conectividad')),
    CONSTRAINT ck_incidencia_intentos CHECK (intentos_fallidos >= 0),
    CONSTRAINT ck_incidencia_estado   CHECK (estado IN ('pendiente', 'resuelta', 'rechazada'))
);

-- 12. EXCUSA (Recepción auditable RN-09)
CREATE TABLE excusa (
    id_excusa           INTEGER      PRIMARY KEY,
    id_aprendiz         INTEGER      NOT NULL,
    id_sesion           INTEGER      NOT NULL,
    tipo_excusa         VARCHAR(40)  NOT NULL,
    descripcion         VARCHAR(500) NOT NULL,
    ruta_soporte        VARCHAR(255) NULL,
    estado              VARCHAR(20)  NOT NULL DEFAULT 'pendiente',
    id_usuario_confirma INTEGER      NULL,
    fecha_recepcion     TIMESTAMP    NULL,
    CONSTRAINT fk_excusa_aprendiz FOREIGN KEY (id_aprendiz)         REFERENCES aprendiz (id_aprendiz) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_excusa_sesion   FOREIGN KEY (id_sesion)           REFERENCES sesion (id_sesion)     ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_excusa_confirma FOREIGN KEY (id_usuario_confirma) REFERENCES usuario (id_usuario)   ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT ck_excusa_estado   CHECK (estado IN ('pendiente', 'recibida'))
);

-- 13. AUDITORIA (Bitácora inmutable RN-12 · Sin datos biométricos RF-BIO-053)
CREATE TABLE auditoria (
    id_auditoria     INTEGER      PRIMARY KEY,
    id_usuario_actor INTEGER      NOT NULL,
    operacion        VARCHAR(60)  NOT NULL,
    recurso          VARCHAR(80)  NOT NULL,
    valor_anterior   VARCHAR(500) NULL,
    valor_nuevo      VARCHAR(500) NULL,
    fecha_evento     TIMESTAMP    NOT NULL,
    resultado        VARCHAR(20)  NOT NULL,
    CONSTRAINT fk_auditoria_actor     FOREIGN KEY (id_usuario_actor) REFERENCES usuario (id_usuario) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_auditoria_resultado CHECK (resultado IN ('exito', 'denegado', 'error'))
);

-- 14. PARAMETRO_SISTEMA (Configuración externa RNF-BIO-019 / RF-BIO-010)
CREATE TABLE parametro_sistema (
    id_parametro         INTEGER      PRIMARY KEY,
    clave                VARCHAR(50)  NOT NULL UNIQUE,
    valor                VARCHAR(100) NOT NULL,
    descripcion          VARCHAR(200) NOT NULL,
    id_usuario_actualiza INTEGER      NOT NULL,
    fecha_actualizacion  TIMESTAMP    NOT NULL,
    CONSTRAINT fk_param_usuario FOREIGN KEY (id_usuario_actualiza) REFERENCES usuario (id_usuario) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- =============================================================================
-- ÍNDICES DE RENDIMIENTO (RNF-BIO-007 p95 <= 3 s · RNF-BIO-008 100 concurrentes)
-- =============================================================================
CREATE INDEX idx_ficha_sede              ON ficha (id_sede, estado);
CREATE INDEX idx_sesion_ficha_apertura   ON sesion (id_ficha, fecha_apertura);
CREATE INDEX idx_asistencia_aprendiz     ON asistencia (id_aprendiz, estado);
CREATE INDEX idx_incidencia_sesion_est   ON incidencia (id_sesion, estado);
CREATE INDEX idx_excusa_aprendiz_est     ON excusa (id_aprendiz, estado);
CREATE INDEX idx_auditoria_fecha_actor   ON auditoria (fecha_evento, id_usuario_actor);
