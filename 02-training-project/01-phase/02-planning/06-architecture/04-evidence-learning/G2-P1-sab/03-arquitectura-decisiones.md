# A4 · Arquitectura del Software y Tabla de Decisiones frente a RNF
## Producto G2-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Diagrama arquitectónico:** [03-arquitectura.drawio](./03-arquitectura.drawio) · [03-arquitectura.svg](./03-arquitectura.svg)

---

## 1. Estilo Arquitectónico Seleccionado

**Estilo:** **Arquitectura Cliente-Servidor en 3 Capas con API REST Modular** (sin saltos de capa):
1. **Capa de Presentación (Cliente Web Responsivo — SPA):** Interfaces diferenciadas por rol (Aprendiz, Instructor líder, Coordinador, Administrador) y cámara móvil para escaneo QR. **Nunca accede directamente a la base de datos ni al SDK del lector biométrico.**
2. **Capa de Lógica de Negocio (Backend API REST — Python/FastAPI):** Expone contratos REST/JSON versionados (`/api/v1/...`), ejecuta la validación RBAC en servidor, coordina la rotación y verificación de `TokenQR`, invoca el adaptador del servicio biométrico, gestiona incidencias/contingencia/excusas y registra la bitácora.
3. **Capa de Datos e Integraciones Externas:** Motor relacional **PostgreSQL 16** en red privada (datos académicos, sesiones, asistencias, auditoría y referencias cifradas), almacenamiento privado de soportes de excusas y **Adaptador de Servicio Biométrico** aislado por contrato.

**Estilo de comunicación entre componentes:**
- Cliente ↔ API Backend: **HTTPS (TLS 1.3) + REST/JSON** con tokens de sesión revocables (`RF-BIO-002`, `RNF-BIO-002`, `RNF-BIO-024`).
- Backend ↔ Base de Datos: **TCP cifrado con TLS (puerto 5432)** en red interna no expuesta a Internet.
- Backend ↔ Servicio Biométrico: **Contrato local/mTLS (HTTP/JSON o gRPC local)** que solo devuelve resultado booleano y referencia protegida, sin exponer imágenes crudas de huella.

---

## 2. Tabla de Decisiones Arquitectónicas frente a RNF (5 decisiones ≥ 3 exigidas)

| RNF del SRS | Decisión arquitectónica adoptada | Alternativa descartada | Razón concreta del descarte |
|---|---|---|---|
| **Estilo global (3 capas + REST modular)** (`RNF-BIO-016`) | Separar Presentación, Lógica (6 módulos internos desacoplados con `FachadaAsistenciaSAB`) y Datos, prohibiendo accesos directos desde UI a BD. | Monolito acoplado de 2 capas o microservicios distribuidos (9 servicios) desde el piloto. | 2 capas viola seguridad/cohesión; 9 microservicios introducen latencia de red, complejidad operativa y sobrecarga inviable para un equipo piloto de 3 aprendices y 100 usuarios concurrentes. |
| **`RNF-BIO-001`, `002`, `003`, `004` (Seguridad y biometría)** | Validación RBAC centralizada en middleware de la API, HTTPS obligatorio, contraseñas con **Argon2id + sal individual** y plantillas biométricas cifradas en reposo (AES-256) separadas de reportes/logs. | Validar permisos solo ocultando botones en el frontend y usar SHA-256 simple para contraseñas. | Ocultar botones se evade llamando directamente a la API (`RNF-BIO-001`), y SHA-256 simple es vulnerable a ataques de fuerza bruta por GPU (`RNF-BIO-003`). |
| **`RNF-BIO-007`, `008` (Rendimiento p95 ≤ 3 s y 100 concurrentes)** | FastAPI asíncrono + pool de conexiones a PostgreSQL + índices compuestos sobre `(id_sesion, id_aprendiz)` y `(id_ficha, fecha_apertura)` + generación asíncrona de reportes. | Consultas síncronas bloqueantes sin índices ni pool de conexiones. | En picos de entrada a clase (30–100 aprendices escaneando QR al mismo minuto), las consultas bloqueantes superarían los 3 s y harían vencer la ventana de 10 s (`RN-04`). |
| **`RNF-BIO-009`, `010` (Disponibilidad ≥ 99 % y recuperación)** | Contenedores con reinicio automático, respaldos diarios automatizados de PostgreSQL con copia cifrada externa y prueba mensual documentada de restauración. | Base de datos local en un solo computador de aula sin copias automatizadas. | Un fallo de disco o corte eléctrico en el ambiente perdería el historial oficial de asistencias y auditoría. |
| **`RNF-BIO-011` y `RNF-BIO-022` (Reloj QR y compatibilidad lector)** | Sincronización horaria **NTP** única en el servidor backend para emitir/expirar `TokenQR` firmados con HMAC y desacoplamiento del lector biométrico mediante interfaz/adaptador certificable. | Validar expiración del QR con el reloj del celular del aprendiz y acoplar el código a un único lector USB. | El reloj del móvil puede estar desfasado o manipulado; acoplarse a un SDK sin adaptador bloquearía el proyecto ante el riesgo `R-01` del SRS. |
