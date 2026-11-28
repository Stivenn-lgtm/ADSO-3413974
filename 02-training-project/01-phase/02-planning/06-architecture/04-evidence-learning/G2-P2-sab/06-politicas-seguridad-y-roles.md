# B6 · Políticas de Seguridad de Datos (CIA) y Matriz de Roles — SAB (v2.3)

**Producto:** G2-P2 · **Roles reales (`SRS-SAB-001` v2.3):** `Aprendiz`, `Instructor` y `Superadmin` (`3` roles).

---

## 1. Políticas de Seguridad por Principio CIA (`9` Políticas Concretas sobre SAB)

| Principio | ID | Política concreta aplicada a tablas y flujos de SAB | Verificación |
|---|---|---|---|
| **Confidencialidad** | **SEC-C1** | **Contraseñas con hash y sal (`RNF-SAB-003`):** `usuario.password_hash` almacena únicamente hash **Argon2id** con sal individual (nunca texto plano ni cifrado reversible). Bloqueo tras `5` fallos en `15 min` (`RF-SAB-005`) y expiración por inactividad en `30 min` (`RNF-SAB-004`). | Inspección de columna `password_hash` y prueba de 5 fallos (`CQ-003`, `CP-005`). |
| **Confidencialidad** | **SEC-C2** | **Tráfico cifrado obligatorio (`RNF-SAB-002`):** Todo el acceso web (`/api/v1`, cámara y WebAuthn) y las llamadas al servicio facial externo operan exclusivamente sobre **HTTPS / TLS 1.2–1.3**; el correo de recuperación usa **SMTP + STARTTLS**. | Escaneo TLS (`CQ-002`) y validación de redirección HTTP→HTTPS. |
| **Confidencialidad** | **SEC-C3** | **Protección de datos biométricos y soportes (`Ley 1581`, `RN-011`, `RN-022`, `RNF-SAB-005`, `030`, `036`):** No se guardan imágenes de huellas ni imágenes faciales en `auditoria` ni en logs; `credencial_identidad.referencia_cifrada` se cifra en reposo (AES-256) y se suprime (`NULL` + estado `SUPRIMIDA`) al finalizar programa o retirar autorización (`RF-SAB-052`, `077`). Los archivos en `excusa.ruta_soporte` solo se descargan con autorización verificada (`RF-SAB-081`). | Revisión de logs y reportes exportados (`CQ-030`, `CP-053`) y prueba de acceso cruzado (`CP-081`). |
| **Integridad** | **SEC-I1** | **Autorización RBAC en servidor y ficha verificada (`RNF-SAB-001`, `RF-SAB-096`):** Elegir un rol en pantalla jamás otorga privilegios; cada ruta verifica rol, ficha y sede en el servidor. Al crear un aprendiz, `aprendiz.id_ficha` solo acepta un `id_ficha` existente y activo en `ficha`. | Pruebas de acceso cruzado entre fichas y sedes (`CQ-001`, `CP-003`, `CP-096`). |
| **Integridad** | **SEC-I2** | **Unicidad, idempotencia y trazabilidad de cambios (`RN-006`, `RN-020`, `RNF-SAB-025`):** `asistencia` impone `UNIQUE (id_sesion, id_aprendiz)` y `UNIQUE (clave_idempotencia)`; toda corrección guarda `valor_anterior` y `id_responsable`; las tablas históricas usan `ON DELETE RESTRICT` y `auditoria` es de solo lectura desde la interfaz (`RF-SAB-054`). | Prueba de `100` envíos simultáneos (`CQ-025`) y pruebas negativas SQLite. |
| **Integridad** | **SEC-I3** | **Validación estricta de archivos, horarios y códigos (`RF-SAB-041`, `087`, `RN-026/027`):** `excusa` restringe `mime_type` a `PDF/JPG/PNG` y `tamano_bytes ≤ 10 MB`; `horario` valida `hora_inicio < hora_fin` y el servidor bloquea cruces por ficha, instructor o ambiente; `codigo_temporal` guarda `token_hash` y vence por reloj NTP. | Prueba de adjunto ejecutable (`CP-041`) y horario solapado (`CP-087`). |
| **Disponibilidad** | **SEC-D1** | **Copias cifradas y pruebas de restauración (`RNF-SAB-010`, `028`, `029`):** Copia diaria cifrada de PostgreSQL (`pg_dump`) y soportes en almacenamiento externo (`RPO ≤ 24 h`, `RTO ≤ 4 h` base SRS; ajustable a `RPO ≤ 12 h` en G3) con prueba periódica documentada en acta de restauración. | Acta de prueba de restauración (`CQ-010`, `CQ-028`). |
| **Disponibilidad** | **SEC-D2** | **Continuidad por alternativa supervisada (`RN-015`, `RNF-SAB-034`, `RF-SAB-070`):** Ante caída del servicio facial, falta de cámara o denegación de permiso, el 100 % de los casos ofrece ruta manual supervisada con motivo sin detener la clase ni marcar asistencia automática sin validar. | Pruebas de falla de cámara y proveedor desactivado (`CP-057`, `CP-064`, `CP-070`). |
| **Disponibilidad** | **SEC-D3** | **Monitoreo de salud y revocación inmediata (`RF-SAB-078`, `RNF-SAB-035`):** Endpoint `/api/v1/health` reporta estado de API y BD sin exponer secretos; las credenciales revocadas (`credencial_identidad.estado='REVOCADA'`) se rechazan en la siguiente solicitud. | Prueba de caída controlada de BD (`CP-078`) y revocación (`CP-061`). |

---

## 2. Matriz de Permisos por Rol (`3` Roles Reales × `21` Tablas)

*Convención:* `C` Crear · `R` Leer · `U` Actualizar · `D` Eliminar/Retirar · `(propio)` solo sus registros · `(ficha)` solo sus fichas asignadas · `(sede)` solo sedes de su alcance · `—` Sin acceso.

| Tabla | `Aprendiz` | `Instructor` | `Superadmin` | Regla clave de restricción |
|---|---|---|---|---|
| `sede` | `R` (catálogo) | `R` | `C, R, U` | `Superadmin` restringido a alcance autorizado (`RF-SAB-048`) |
| `programa_formacion` | `R` (su ficha) | `R` | `C, R, U` | Catálogo institucional (`RF-SAB-065`) |
| `ambiente` | `R` (horario propio) | `R` | `C, R, U` | Único por sede (`RF-SAB-066`) |
| `jornada` | `R` | `R` | `C, R, U` | `hora_inicio < hora_fin` (`RN-026`) |
| `usuario` | `R, U` (perfil/clave propia) | `R, U` (propio) | `C, R, U` (personal) | Roles privilegiados solo con autorización servidor (`RF-SAB-095`) |
| `ficha` | `R` (su ficha) | `R` (asignadas) | `C, R, U` | Aprendiz no consulta fichas ajenas (`RN-019`) |
| `ficha_instructor` | — | `R` (propias) | `C, R, U` | Reasignación de líder siempre auditada (`RN-002`) |
| `aprendiz` | `R` (propio) | `C, R, U` (ficha líder) | `R, U` (alcance) | Solo líder asignado da de alta en su ficha (`RN-001`) |
| `competencia` | `R` (su ficha) | `R` (asignadas) | `C, R, U` | Consulta restringida a fichas autorizadas (`RN-029`) |
| `horario` | `R` (su ficha) | `R` (asignados) | `C, R, U` | Bloqueo de cruces ficha/instructor/ambiente (`RN-027`) |
| `sesion` | `R` (activa de su ficha) | `C, R, U` (asignadas) | `R` (alcance) | Cerrada no acepta marcas ordinarias (`RN-016`) |
| `codigo_temporal` | `R` (solo validación) | `C, R` (sesión propia) | — | No se expone `token_hash` sin autorización |
| `consentimiento_biometrico` | `C, R, U` (propio/retiro) | — | `R` (auditoría) | Requerido antes de enrolar (`RN-014`) |
| `credencial_identidad` | `C, R, U` (propio/revocar) | `R` (solo estado `RF-SAB-072`) | `U` (supresión `RF-SAB-052`) | Jamás se exportan datos biométricos (`RF-SAB-053`) |
| `asistencia` | `C` (vía flujo), `R` (propio) | `C` (manual), `R, U` (ficha) | `R` (reportes alcance) | Correcciones guardan `valor_anterior` (`RN-020`) |
| `incidencia` | `R` (propia) | `C, R, U` (ficha) | `R` (alcance) | Rechazada no genera asistencia (`RF-SAB-035`) |
| `excusa` | `C, R` (propia) | `R, U` (recibir/resolver ficha) | `R, U` (resolver alcance) | Recepción ≠ aprobación (`RN-009`) |
| `novedad_institucional` | `R` (publicadas aplicables) | `R` (publicadas aplicables) | `C, R, U` (borrador/publicar/retirar) | Solo `Superadmin` publica (`RN-028`) |
| `notificacion` | `R, U` (marcar leída propia) | `R, U` (propia) | `R` (propia) | Aisladas por `id_usuario` (`RF-SAB-084`) |
| `auditoria` | — | — | `R` (solo lectura) | Prohibido `U` y `D` desde la aplicación (`RF-SAB-054`) |
| `parametro_sistema` | — | — | `R, U` (versionado) | Validación de rangos permitidos (`RF-SAB-010`) |
