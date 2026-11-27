# B6 · Políticas de Seguridad de los Datos, Tratamiento de Datos Personales y Matriz de Roles
## Producto G2-P2 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Marco de referencia:** `SRS-SAB-001` v1.1 (`RNF-BIO-001` a `006`, `009`, `010`, `020` a `023`), Ley Estatutaria 1581 de 2012 y Decreto 1074 de 2015.

---

## 1. Políticas Concretas de Seguridad de Datos (9 políticas · 3 por principio CIA)

| Principio | ID | Política concreta aplicada sobre las tablas y columnas de SAB | Verificación técnica |
|---|---|---|---|
| **Integridad** | `POL-INT-01` | **Integridad referencial y unicidad a nivel de motor:** Todas las 14 tablas implementan `PRIMARY KEY`, `FOREIGN KEY` con `ON DELETE RESTRICT` en tablas históricas (`sede`, `ficha`, `usuario`, `aprendiz`, `sesion`, `asistencia`, `auditoria`), `ON DELETE CASCADE` en entidad débil `token_qr`, `UNIQUE(id_sesion, id_aprendiz)` en `asistencia` (`RN-06`) y 15 restricciones `CHECK`. | Script `05-script-creacion-sab.sql` ejecutado con pruebas negativas de duplicidad y FK. |
| **Integridad** | `POL-INT-02` | **Inmutabilidad de bitácora y trazabilidad de correcciones:** La cuenta de aplicación de la API solo tiene permisos `INSERT` y `SELECT` sobre `auditoria` (nunca `UPDATE` ni `DELETE`). Toda corrección en `asistencia` o reasignación en `ficha_instructor` guarda `valor_anterior`, `valor_nuevo`, actor y fecha NTP (`RF-BIO-039`, `050`, `RNF-BIO-005`). | Inspección de privilegios SQL (`GRANT`) y pruebas de intento de `UPDATE` denegado. |
| **Integridad** | `POL-INT-03` | **Sincronización temporal y firma de tokens QR:** Solo el backend sincronizado por NTP genera `token_qr.firma_aleatoria` (HMAC-SHA256) y valida `fecha_expiracion > fecha_emision` (`RN-04`, `RNF-BIO-011`). Ningún cliente puede inyectar marcas de tiempo propias. | Pruebas unitarias de expiración > 15 s y ventana > 10 s (`CP-04`). |
| **Confidencialidad** | `POL-CON-01` | **Contraseñas con hash robusto y sal individual (NO cifradas):** En `usuario.hash_contrasena` y `usuario.sal_contrasena` las claves se derivan con **Argon2id** + sal criptográfica aleatoria por usuario (nunca texto plano, nunca cifrado reversible, nunca SHA-256 simple, `RNF-BIO-003`). | Inspección de registros en `usuario` verificando prefijo `$argon2id$`. |
| **Confidencialidad** | `POL-CON-02` | **Cifrado de tránsito (TLS 1.3) y cifrado en reposo de biometría:** Todo el tráfico cliente↔API (`443`), estación biométrica↔API (`8443` mTLS) y API↔PostgreSQL (`5432`) viaja cifrado por **TLS 1.3** (`RNF-BIO-002`). La columna `registro_biometrico.referencia_cifrada` se almacena cifrada con **AES-256-GCM** con clave gestionada fuera del código fuente, y jamás se incluye en reportes PDF/XLSX ni en `auditoria` (`RF-BIO-053`, `RNF-BIO-004`). | Auditoría de headers HTTPS/HSTS y revisión de salidas PDF/XLSX/logs (`CP-11`). |
| **Confidencialidad** | `POL-CON-03` | **Control de acceso RBAC en servidor y aislamiento de soportes:** Toda consulta valida rol y alcance de ficha/sede en el backend (`RNF-BIO-001`). Los archivos de `excusa.ruta_soporte` y `sesion.ruta_soporte_cancelacion` pasan validación de tipo MIME/tamaño (`≤ 5 MB`, PDF/JPG/PNG) y se sirven solo mediante URL firmada temporal tras verificar permisos (`RF-BIO-041`, `RNF-BIO-006`). | Pruebas de acceso horizontal entre aprendices e instructores (`CP-02`, `CP-09`, `CP-12`). |
| **Disponibilidad** | `POL-DIS-01` | **Respaldo automático diario y copia externa:** Ejecución automatizada diaria (`02:00 a. m.`) de `pg_dump` cifrado de PostgreSQL + sincronización de soportes de excusas hacia un nodo/almacenamiento secundario fuera del servidor de producción (`RNF-BIO-010`). | Registro automático de jobs de backup y checksum SHA-256 del volcado. |
| **Disponibilidad** | `POL-DIS-02` | **Prueba mensual de restauración con acta:** El primer lunes de cada mes se restaura el último respaldo en un ambiente de pruebas verificando integridad de las 14 tablas, conteo de filas y cumplimiento de objetivo de recuperación (**RPO ≤ 24 h, RTO ≤ 2 h**), documentando el resultado en acta técnica. | Actas mensuales de restauración archivadas por administración. |
| **Disponibilidad** | `POL-DIS-03` | **Continuidad operativa en aula y monitoreo:** Reinicio automático de contenedores API/BD (`restart: unless-stopped`), monitoreo de disponibilidad ≥ 99 % mensual (`RNF-BIO-009`) y flujo de contingencia manual digital (`RF-BIO-036`) ante fallos locales del lector o conectividad. | Tablero de monitoreo de salud `/health` y simulacro de contingencia (`CP-08`). |

---

## 2. Tratamiento de Datos Personales y Datos Biométricos Sensibles (Ley 1581 de 2012)

- **Naturaleza del dato:** La huella digital / plantilla biométrica (`registro_biometrico.referencia_cifrada`) es un **dato sensible** conforme al artículo 5 de la Ley 1581 de 2012 y el Decreto 1074 de 2015.
- **Finalidad exclusiva:** Verificación de identidad para el registro y control académico de asistencia en las sesiones de formación del SENA CIES. Prohibido cualquier uso comercial o cesión a terceros.
- **Autorización previa informada (`RF-BIO-051`, `RNF-BIO-023`):** El sistema impide crear un registro en `registro_biometrico` mientras `aprendiz.consentimiento_ley1581` sea `0`. Queda constancia verificable en `fecha_consentimiento` y en `auditoria`.
- **Minimización (`RNF-BIO-020`):** Solo se almacenan documento, nombre institucional, ficha y referencia biométrica cifrada (sin imágenes crudas de huella, sin direcciones ni teléfonos innecesarios).
- **Retención y supresión verificable (`RN-11`, `RF-BIO-052`, `RNF-BIO-021`):** Al confirmarse el egreso o retiro del aprendiz (`estado_vinculacion IN ('egresado', 'retirado')`), el administrador ejecuta la baja biométrica: se sobreescribe a `NULL` `referencia_cifrada`, se actualiza `estado = 'suprimida'` con `fecha_baja`, se solicita borrado al proveedor biométrico y se conserva únicamente la evidencia en `auditoria` y los datos académicos mínimos exigidos por la institución.

---

## 3. Matriz de Permisos por Rol contra las 14 Tablas (4 roles ≥ 3 exigidos)

| Tabla | Aprendiz | Instructor líder | Coordinador | Administrador |
|---|---|---|---|---|
| `sede` | `SELECT` (su sede) | `SELECT` (sus sedes) | `SELECT` (alcance) | `SELECT, INSERT, UPDATE` |
| `programa_formacion` | `SELECT` (su programa) | `SELECT` | `SELECT` | `SELECT, INSERT, UPDATE` |
| `usuario` | `SELECT` (solo su fila, sin hash) | `SELECT` (sus fichas), `INSERT` (aprendices de su ficha) | `SELECT` (sin hash/sal) | `SELECT, INSERT, UPDATE` (desactivar) |
| `ficha` | `SELECT` (solo su ficha) | `SELECT` (solo fichas asignadas) | `SELECT` (alcance institucional) | `SELECT, INSERT, UPDATE` |
| `ficha_instructor` | Sin acceso | `SELECT` (sus asignaciones) | `SELECT` | `SELECT, INSERT, UPDATE` (reasignar líder) |
| `aprendiz` | `SELECT` (su fila), `UPDATE` (`consentimiento_ley1581`) | `SELECT, INSERT, UPDATE` (solo fichas donde `es_lider=1`) | `SELECT` | `SELECT, UPDATE` (desvincular/egreso) |
| `registro_biometrico` | `INSERT` (enrolamiento asistido propio; sin lectura de `referencia_cifrada`) | `SELECT` (solo estado `activa/suprimida`, sin referencia) | Sin acceso | `SELECT` (solo estado), `UPDATE` (solo baja por egreso → `suprimida`) |
| `sesion` | `SELECT` (sesiones activas de su ficha) | `SELECT, INSERT, UPDATE` (abrir, cerrar, cancelar sus sesiones) | `SELECT` | `SELECT` |
| `token_qr` | Validación indirecta vía API (sin `SELECT` masivo) | `INSERT, SELECT` (proyección de su sesión activa) | Sin acceso | Sin acceso |
| `asistencia` | `INSERT` (solo propia vía `CU-07`), `SELECT` (solo sus filas) | `SELECT`, `INSERT` (manual contingencia), `UPDATE` (corrección auditada de sus fichas) | `SELECT` (consolidado por alcance) | `SELECT`, `UPDATE` (corrección extraordinaria auditada) |
| `incidencia` | `SELECT` (solo propias, razón genérica) | `SELECT, UPDATE` (clasificar y resolver de sus sesiones) | `SELECT` | `SELECT` |
| `excusa` | `INSERT`, `SELECT` (solo propias) | `SELECT`, `UPDATE` (solo `estado='recibida'` en sus fichas) | `SELECT` | `SELECT` |
| `auditoria` | Sin acceso | `SELECT` (eventos de sus sesiones) | `SELECT` (solo lectura filtrada) | `SELECT` (solo lectura filtrada; **nadie tiene `UPDATE`/`DELETE`**) |
| `parametro_sistema` | Sin acceso | `SELECT` (solo lectura) | `SELECT` | `SELECT, UPDATE` (con registro en `auditoria`) |
