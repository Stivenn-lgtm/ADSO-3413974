# Matriz de Requisitos Funcionales ↔ Casos de Uso y Separación de RNF — SAB (v2.3)

**Producto:** G1-P1 · **Fuente oficial:** `SRS-SAB-001` v2.3 (`2026-11-27`)  
**Cobertura verificada:** **`100 / 100` Requisitos Funcionales (`100 %`)** mapeados a los `30` Casos de Uso (`CU-01..CU-30`) y los `7` módulos reales del sistema; **`40 / 40` Requisitos No Funcionales** clasificados aparte (no se dibujan como casos de uso).

---

## 1. Matriz Completa `RF-SAB-001` a `RF-SAB-100` ↔ Casos de Uso (`CU-01..CU-30`)

| Módulo (SRS v2.3) | Caso de Uso | Actor(es) | Requisitos Funcionales Cubiertos | Cantidad RF |
|---|---|---|---|---:|
| **M1. Acceso y cuenta** | `CU-01` Iniciar sesión y seguridad de acceso | Aprendiz, Instructor, Superadmin | `RF-SAB-001` (inicio sesión), `RF-SAB-002` (cerrar sesión), `RF-SAB-003` (permisos servidor), `RF-SAB-004` (recuperación 15 min), `RF-SAB-005` (límite 5 fallos/15 min), `RF-SAB-069` (cambio contraseña) | 6 |
| **M1. Acceso y cuenta** | `CU-30` Crear cuenta por rol *(incluye `CU-03` Registrar aprendiz)* | Aprendiz, Instructor, Superadmin *(validado en servidor)* | `RF-SAB-012` (alta aprendiz), `RF-SAB-013` (unicidad documento/ID), `RF-SAB-014` (editar aprendiz), `RF-SAB-015` (listado aprendiz por ficha), `RF-SAB-016` (desvinculación sin borrar historial), `RF-SAB-095` (registro según rol), `RF-SAB-096` (validar ficha catálogo), `RF-SAB-097` (validar unicidad cuenta) | 8 |
| **M1. Acceso y cuenta** | `CU-04` Enrolar y gestionar credencial de identidad | Aprendiz / Responsable autorizado | `RF-SAB-017` (enrolamiento con consentimiento), `RF-SAB-051` (registro de autorización), `RF-SAB-061` (revocar credencial), `RF-SAB-077` (retiro de autorización y baja) | 4 |
| **M2. Asistencia** | `CU-07` Validar QR o código manual temporal | Aprendiz | `RF-SAB-025` (orden: código antes de identidad), `RF-SAB-026` (validar integridad/vigencia/ficha de QR), `RF-SAB-056` (validar código manual temporal) | 3 |
| **M2. Asistencia** | `CU-06` Verificar identidad (Facial / WebAuthn / Alternativa) | Aprendiz (+ Servicio Facial / WebAuthn) | `RF-SAB-024` (verificar WebAuthn), `RF-SAB-027` (ventana identidad 60 s), `RF-SAB-028` (conteo 3 fallos), `RF-SAB-057` (verificación facial individual), `RF-SAB-058` (selección modalidad/alternativa), `RF-SAB-062` (reintento técnico sin sumar fallo), `RF-SAB-064` (permiso explícito de cámara), `RF-SAB-070` (desactivar proveedor no aprobado), `RF-SAB-098` (guiar captura facial solo apellido), `RF-SAB-099` (adaptar vista de cámara sin distorsión), `RF-SAB-100` (informar método real sin llamarlo huella) | 11 |
| **M2. Asistencia** | `CU-08` Registrar asistencia | Aprendiz | `RF-SAB-029` (asistencia única transaccional), `RF-SAB-030` (resultado sin exponer datos sensibles), `RF-SAB-059` (puntualidad según hora servidor), `RF-SAB-079` (idempotencia ante reenvío), `RF-SAB-080` (revalidar sesión activa antes de guardar) | 5 |
| **M3. Consulta del aprendiz** | `CU-19` / `CU-21` Consultar historial e indicadores propios | Aprendiz | `RF-SAB-060` (historial propio), `RF-SAB-082` (indicadores propios: porcentaje y horas) | 2 |
| **M3. Consulta del aprendiz** | `CU-22` Consultar competencias y resultados | Aprendiz, Instructor | `RF-SAB-083` (competencias y resultados de ficha autorizada) | 1 |
| **M3. Consulta del aprendiz** | `CU-13` Enviar excusa con soporte | Aprendiz | `RF-SAB-040` (enviar excusa), `RF-SAB-041` (validar adjunto PDF/JPG/PNG ≤ 10 MB), `RF-SAB-043` (historial propio de excusas), `RF-SAB-081` (descarga autenticada de soporte privado) | 4 |
| **M3. Consulta del aprendiz** | `CU-23` Consultar notificaciones y novedades | Aprendiz, Instructor | `RF-SAB-084` (notificaciones propias), `RF-SAB-094` (novedades institucionales aplicables) | 2 |
| **M4. Sesiones y asistencia** | `CU-05` Abrir sesión y emitir QR/código | Instructor | `RF-SAB-018` (abrir sesión asignada), `RF-SAB-019` (bloquear solapamiento), `RF-SAB-020` (generar QR temporal), `RF-SAB-021` (rotación QR 15 s), `RF-SAB-023` (consultar sesiones por alcance), `RF-SAB-055` (generar código manual temporal), `RF-SAB-071` (consultar estado de sesión activa) | 7 |
| **M4. Sesiones y asistencia** | `CU-10` Cerrar sesión y exportar reportes | Instructor | `RF-SAB-022` (cerrar sesión y consolidar), `RF-SAB-044` (reporte de sesión), `RF-SAB-045` (exportar PDF), `RF-SAB-046` (exportar XLSX), `RF-SAB-063` (marcar ausencias al cierre, salvo cancelada) | 5 |
| **M4. Sesiones y asistencia** | `CU-11` / `CU-20` Registrar asistencia manual y contingencia | Instructor | `RF-SAB-034` (registrar novedad operativa), `RF-SAB-036` (contingencia manual con motivo), `RF-SAB-037` (identificar origen en reportes), `RF-SAB-039` (corrección guardando antes/después), `RF-SAB-078` (consultar estado de salud del servicio) | 5 |
| **M4. Sesiones y asistencia** | `CU-12` Cancelar clase con soporte | Instructor | `RF-SAB-038` (cancelar sesión con motivo y soporte obligatorio) | 1 |
| **M5. Seguimiento académico** | `CU-09` Escalar y resolver incidencias | Sistema / Instructor | `RF-SAB-031` (crear incidencia), `RF-SAB-032` (notificar alerta al líder), `RF-SAB-033` (resolver incidencia con auditoría), `RF-SAB-035` (rechazo impide asistencia automática), `RF-SAB-076` (consultar novedades e incidencias) | 5 |
| **M5. Seguimiento académico** | `CU-14` / `CU-28` Confirmar y resolver excusas | Instructor / Superadmin autorizado | `RF-SAB-042` (confirmar recepción sin aprobar automáticamente), `RF-SAB-073` (resolver excusa con motivo), `RF-SAB-074` (notificar cambio de estado al aprendiz) | 3 |
| **M5. Seguimiento académico** | `CU-27` Consultar estados de validación | Instructor | `RF-SAB-072` (estado de credenciales sin datos sensibles), `RF-SAB-093` (confirmados, pendientes y rechazados de la sesión) | 2 |
| **M5. Seguimiento académico** | `CU-15` Consultar reportes y estadísticas | Instructor, Superadmin | `RF-SAB-047` (estadísticas filtradas), `RF-SAB-048` (supervisión por alcance autorizado), `RF-SAB-049` (historial restringido a asignación), `RF-SAB-075` (exportación consolidada XLSX por alcance) | 4 |
| **M6. Administración** | `CU-02` / `CU-16` Administrar sedes, fichas, programas y líder | Superadmin | `RF-SAB-006` (sedes), `RF-SAB-007` (fichas), `RF-SAB-008` (cuentas de personal), `RF-SAB-009` (asignar/reasignar líder con auditoría), `RF-SAB-010` (parámetros versionados), `RF-SAB-065` (programas), `RF-SAB-068` (asignación ficha-programa) | 7 |
| **M6. Administración** | `CU-24` Gestionar instructores y ambientes | Superadmin | `RF-SAB-066` (ambientes por sede), `RF-SAB-085` (gestionar datos y materias de instructores) | 2 |
| **M6. Administración** | `CU-25` Asignar y consultar horarios sin cruces | Superadmin | `RF-SAB-067` (jornadas e intervalos válidos), `RF-SAB-086` (asignar horario), `RF-SAB-087` (detectar y bloquear cruces ficha/instructor/ambiente), `RF-SAB-088` (consultar calendario filtrado) | 4 |
| **M7. Control institucional** | `CU-26` Gestionar novedades institucionales | Superadmin | `RF-SAB-089` (crear/editar borrador), `RF-SAB-090` (publicar novedad), `RF-SAB-091` (fijar publicación), `RF-SAB-092` (retirar novedad con confirmación y auditoría) | 4 |
| **M7. Control institucional** | `CU-29` Consultar panel administrativo | Superadmin | `RF-SAB-011` (tablero general con filtros por sede) | 1 |
| **M7. Control institucional** | `CU-17` Suprimir datos biométricos y depurar exportaciones | Superadmin | `RF-SAB-052` (supresión biométrica según política), `RF-SAB-053` (excluir secretos e imágenes de reportes/logs) | 2 |
| **M7. Control institucional** | `CU-18` Consultar auditoría de solo lectura | Superadmin | `RF-SAB-050` (bitácora de eventos críticos), `RF-SAB-054` (consulta de auditoría sin edición) | 2 |
| **TOTAL** | **`30` Casos de Uso agrupados en `7` módulos** | **3 roles primarios** | **`RF-SAB-001` a `RF-SAB-100` (sin huecos ni duplicados)** | **`100`** |

*(Verificación aritmética: `6 + 8 + 4 + 3 + 11 + 5 + 2 + 1 + 4 + 2 + 7 + 5 + 5 + 1 + 5 + 3 + 2 + 4 + 7 + 2 + 4 + 4 + 1 + 2 + 2 = 100 RF` exactos).*

---

## 2. Separación de los `40` Requisitos No Funcionales (`RNF-SAB-001` a `RNF-SAB-040`)

Los RNF **no** se representan como óvalos en el diagrama de casos de uso porque describen cualidades, restricciones técnicas y controles de calidad transversales que luego orientan el diseño arquitectónico (G2) y las especificaciones técnicas (G3):

| Categoría | RNF incluidos (`SRS-SAB-001` v2.3) | Impacto principal |
|---|---|---|
| **Seguridad y privacidad (12)** | `RNF-SAB-001` (RBAC 100 % rutas), `002` (TLS ≥ 1.2), `003` (Argon2id/bcrypt), `004` (sesión inactiva 30 min), `005` (cifrado en reposo), `006` (auditoría 100 %), `020` (minimización), `021` (retención aprobada), `023` (constancia consentimiento), `026` (cero secretos en repo), `030` (cero biometría en logs), `035` (revocación inmediata), `036` (soportes ≤ 10 MB autenticados) | Diseño de seguridad G2-P2 y referente Ley 1581 en G3-P1. |
| **Rendimiento y capacidad (6)** | `RNF-SAB-007` (`p95 ≤ 3 s`), `008` (`100` concurrentes piloto / `200` ampliado), `011` (desviación reloj ≤ 2 s), `015` (90 % registros en ≤ 30 s), `025` (0 duplicados en 100 concurrentes), `037` (`p95 ≤ 3 s` a 200 concurrentes), `038` (errores `5xx < 1 %`) | Capacidad, índices BD y pruebas de carga (G2/G3). |
| **Disponibilidad y recuperación (4)** | `RNF-SAB-009` (`99 %` piloto; `99,5 %` Variante B), `010` (`RPO 24 h / RTO 4 h` propuestos), `028` (prueba trimestral de restauración), `029` (copia diaria cifrada) | Despliegue, respaldos y ANS (G2/G3). |
| **Usabilidad y accesibilidad (4)** | `RNF-SAB-012` (responsivo `320/768/1280 px`), `013` (errores con acción siguiente), `014` (`WCAG 2.1 AA`), `022` (matriz de navegadores Chrome/Edge/Firefox/Safari) | Prototipo G1-P2 y frontend React en G2. |
| **Mantenibilidad, calidad y gobierno (13)** | `RNF-SAB-016` (modularidad), `017` (ID correlación en logs), `018` (CI regresión), `019` (parámetros sin recompilar), `024` (OpenAPI 100 %), `027` (cero vulns críticas), `031` (Docker Compose), `032` (README técnico), `033` (evaluación umbrales faciales), `034` (alternativa supervisada 100 % fallos cámara), `039` (cobertura ramas ≥ 80 %), `040` (cero defectos críticos + autorización previa) | Arquitectura modular G2 y criterios de aceptación G3. |
