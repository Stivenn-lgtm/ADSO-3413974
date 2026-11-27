# B1 · Modelo Conceptual Ajustado al Motor Relacional (PostgreSQL 16)
## Producto G2-P2 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Base reutilizada:** `../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-sab/04-modelo-entidad-relacion.drawio` (y `.svg`)  
**Modelo resultante:** [02-modelo-logico-relacional.svg](./02-modelo-logico-relacional.svg) (diagrama lógico-relacional evolucionado)

---

## 1. Justificación del Tipo de Base de Datos (Relacional — PostgreSQL 16)
Se selecciona una **base de datos relacional (SQL — PostgreSQL 16)** porque:
1. El dominio de SAB exige **integridad referencial y consistencia ACID estricta** (impedir asistencias duplicadas por par sesión–aprendiz `RN-06`, impedir fichas sin sede `RF-BIO-007` y preservar historiales de liderazgo `RN-02`).
2. Las entidades y sus relaciones (`sede`, `programa_formacion`, `ficha`, `usuario`, `aprendiz`, `sesion`, `token_qr`, `asistencia`, `incidencia`, `excusa`, `auditoria`) tienen una estructura estable y altamente interrelacionada.
3. Los reportes consolidados (`RF-BIO-044` a `048`) requieren agregaciones y filtros confiables por sede, ficha, instructor y rango de fechas, con permisos granulares por rol.

## 2. Qué se Ajustó respecto al MER de la Guía 1
Conforme a `Rubricas_G2.md` (sección 1.1: *"el modelo conceptual se evalúa por su ajuste al tipo de base de datos y a las especificaciones del análisis"*), sobre el MER de G1-P2 se realizaron **3 ajustes concretos de diseño**:
1. **Extracción de la entidad `PROGRAMA_FORMACION` (entidad #14):** En G1-P2 el nombre del programa aparecía como atributo de texto dentro de `FICHA`. Al llevar el modelo a diseño relacional (3FN) se detectó dependencia transitiva (`id_ficha → codigo_programa → nombre_programa, nivel_formacion`), por lo que se creó la entidad `PROGRAMA_FORMACION` con relación `1:N` hacia `FICHA`.
2. **Formalización de políticas de borrado y trazabilidad:** Se definieron reglas de integridad referencial específicas para datos históricos (`ON DELETE RESTRICT` en `sede`, `ficha`, `usuario`, `aprendiz`, `sesion`) frente a la entidad débil `TOKEN_QR` (`ON DELETE CASCADE`).
3. **Explicitación de los verbos y cardinalidades mínimas/máximas** para cada relación y su trazabilidad directa a los requisitos del SRS.

## 3. Catálogo de Entidades Conceptuales Ajustadas (14 entidades ≥ 6 exigidas) y Trazabilidad

| # | Entidad | Identificador | Atributos principales | Relación clave (verbo y cardinalidad mín/máx) | Requisitos SRS |
|---|---|---|---|---|---|
| 1 | `SEDE` | `id_sede` | `codigo_sede`, `nombre`, `ciudad`, `estado` | **contiene** `(1,1)` — `(0,N)` `FICHA` | `RF-BIO-006`, `007` |
| 2 | `PROGRAMA_FORMACION` | `id_programa` | `codigo_programa`, `nombre_programa`, `nivel_formacion` | **agrupa** `(1,1)` — `(0,N)` `FICHA` | `RF-BIO-007`, `047` |
| 3 | `FICHA` | `id_ficha` | `codigo_ficha`, `jornada`, `estado` | **pertenece a** `SEDE` y `PROGRAMA_FORMACION`; **asigna** `(N:M)` con `USUARIO` vía `FICHA_INSTRUCTOR` | `RF-BIO-007`, `009`, `018` |
| 4 | `USUARIO` | `id_usuario` | `documento`, `nombre_institucional`, `rol`, `hash_contrasena`, `sal_contrasena`, `estado`, `ultimo_acceso` | **participa en** `(0,N)` `FICHA_INSTRUCTOR`; **origina** `(0,N)` `AUDITORIA` | `RF-BIO-001` a `005`, `008` |
| 5 | `FICHA_INSTRUCTOR` | `id_asignacion` | `es_lider`, `fecha_asignacion`, `fecha_fin`, `estado` | **resuelve N:M** entre `FICHA (1,1 — 1,N)` y `USUARIO (1,1 — 0,N)` | `RF-BIO-009`, `RN-01`, `RN-02` |
| 6 | `APRENDIZ` | `id_aprendiz` | `consentimiento_ley1581`, `fecha_consentimiento`, `estado_vinculacion` | **perfila** `(1,1 — 0,1)` a `USUARIO`; **inscrito en** `(0,N — 1,1)` `FICHA` | `RF-BIO-012` a `016`, `051` |
| 7 | `REGISTRO_BIOMETRICO` | `id_biometria` | `referencia_cifrada`, `estado`, `fecha_enrolamiento`, `fecha_baja` | **enrola** `(1,1 — 0,1)` a `APRENDIZ` | `RF-BIO-017`, `024`, `052`, `053` |
| 8 | `SESION` | `id_sesion` | `fecha_apertura`, `fecha_cierre`, `estado`, `motivo_cancelacion`, `ruta_soporte_cancelacion` | **programada en** `FICHA (1,N)`; **abierta por** `USUARIO`; **emite** `(1,N)` `TOKEN_QR` | `RF-BIO-018` a `023`, `038` |
| 9 | `TOKEN_QR` *(débil)* | `(id_sesion, secuencia_qr)` | `firma_aleatoria`, `fecha_emision`, `fecha_expiracion` | **pertenece a** `(1,1 — 1,N)` `SESION` (relación identificadora) | `RF-BIO-020`, `021`, `026`, `027` |
| 10 | `ASISTENCIA` | `id_asistencia` | `estado`, `origen`, `marca_tiempo`, `motivo_manual` | **consolida** `SESION (0,N)` y **marca** `APRENDIZ (0,N)` con `UK(id_sesion, id_aprendiz)` | `RF-BIO-025`, `029`, `036`, `037`, `039` |
| 11 | `INCIDENCIA` | `id_incidencia` | `tipo_incidencia`, `intentos_fallidos`, `estado`, `decision_instructor`, `fecha_resolucion` | **generada en** `SESION (0,N)` y **afecta a** `APRENDIZ (0,N)` | `RF-BIO-028`, `031` a `035` |
| 12 | `EXCUSA` | `id_excusa` | `tipo_excusa`, `descripcion`, `ruta_soporte`, `estado`, `fecha_recepcion` | **presentada por** `APRENDIZ (0,N)` para `SESION (0,N)` | `RF-BIO-040` a `043` |
| 13 | `AUDITORIA` | `id_auditoria` | `operacion`, `recurso`, `valor_anterior`, `valor_nuevo`, `fecha_evento`, `resultado` | **registrada por** `USUARIO (0,N)` | `RF-BIO-050`, `054`, `RN-12` |
| 14 | `PARAMETRO_SISTEMA` | `id_parametro` | `clave`, `valor`, `descripcion`, `fecha_actualizacion` | **configurado por** `USUARIO (0,N)` (rol administrador) | `RF-BIO-010`, `RNF-BIO-019` |
