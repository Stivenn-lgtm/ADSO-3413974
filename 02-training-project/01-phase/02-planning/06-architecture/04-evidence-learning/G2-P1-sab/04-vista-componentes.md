# A5 · Vista de Componentes e Interfaces — SAB (v2.3)

**Producto:** G2-P1 · **Diagrama:** [04-vista-componentes.svg](./04-vista-componentes.svg) · **Fuente editable:** [04-vista-componentes.drawio](./04-vista-componentes.drawio)

---

## 1. Catálogo de Componentes (`9` Componentes Modulares + Persistencia)

La dirección de las flechas en el diagrama sigue el estándar UML: del componente que **requiere** una interfaz hacia el componente que la **provee**.

| # | Componente | Capa | Interfaces que provee | Interfaces que requiere | Responsabilidad en `SRS-SAB-001` v2.3 |
|---|---|---|---|---|---|
| 1 | `CompWebAppSAB` | Presentación | Interfaz Web Responsiva (`320–1280 px`) | `IAPI_REST_SAB` (`/api/v1`), APIs navegador (`MediaDevices`, `WebAuthn`) | Pantallas de acceso/registro por rol, cámara guiada (solo apellido), QR/código, tableros Aprendiz/Instructor/Superadmin. |
| 2 | `CompAuthRBAC` | Lógica | `IAutenticacion`, `IAutorizacionRBAC` | `IRepoUsuarios`, `IServicioSMTP`, `IServicioAuditoria` | Login, bloqueo 5 fallos/15 min, sesiones 30 min, recuperación 15 min, registro por rol validando ficha en catálogo (`RF-SAB-001..005`, `095..097`). |
| 3 | `CompCatalogosHorarios` | Lógica | `IGestionAcademica`, `IValidadorHorarios` | `IRepoAcademico`, `IServicioAuditoria` | Sedes, programas, ambientes, jornadas, fichas, líder, instructores, competencias y asignación de horarios con detección de cruces (`RF-SAB-006..010`, `065..068`, `083`, `085..088`). |
| 4 | `CompSesionesCodigos` | Lógica | `IGestionSesiones`, `IEmisorCodigos` | `IRepoSesiones`, `IRelojNTP`, `IServicioAuditoria` | Apertura/cierre sin solapamiento, QR rotativo `15 s`, código manual `60 s`, cancelación con soporte y consolidación de ausencias (`RF-SAB-018..023`, `038`, `055`, `063`). |
| 5 | `CompAsistenciaVerificacion` | Lógica | `IRegistroAsistencia`, `IEstrategiaVerificacionIdentidad` | `IGestionSesiones`, `IAdaptadorFacial`, `IAdaptadorWebAuthn`, `IRepoAsistencia`, `IServicioIncidencias` | Orden código → identidad (`60 s`), estrategias Facial/WebAuthn/Manual, reintento técnico sin sumar fallo, idempotencia, puntualidad y contingencia manual (`RF-SAB-024..030`, `036..039`, `056..064`, `079`, `080`). |
| 6 | `CompAdaptadorIdentidad` | Integración | `IAdaptadorFacial`, `IAdaptadorWebAuthn` | Servicio externo de cotejo facial (HTTPS), credenciales WebAuthn | Aísla al proveedor facial candidato (con interruptor de desactivación `RF-SAB-070`) y valida desafíos WebAuthn de un solo uso sin almacenar imágenes. |
| 7 | `CompIncidenciasExcusas` | Lógica | `IGestionIncidencias`, `IGestionExcusas` | `IRepoIncidenciasExcusas`, `IAlmacenPrivado`, `IServicioNotificaciones`, `IServicioAuditoria` | Incidencias (3 fallos o novedad operativa), recepción/resolución de excusas con soportes privados `PDF/JPG/PNG ≤ 10 MB` (`RF-SAB-031..035`, `040..043`, `073..076`, `081`). |
| 8 | `CompNovedadesNotificaciones` | Lógica | `IGestionNovedades`, `IServicioNotificaciones` | `IRepoNovedades`, `IServicioAuditoria` | Borrador, publicación, fijación y retiro de novedades institucionales; buzón de notificaciones por rol (`RF-SAB-074`, `084`, `089..092`, `094`). |
| 9 | `CompReportesAuditoria` | Lógica | `IGeneradorReporte` (`PDF`/`XLSX`), `IServicioAuditoria`, `IEstadoSalud` | `IRepoAsistencia`, `IRepoAuditoria`, `IRepoDatos` | Reportes de sesión y consolidados depurados de datos biométricos (`RF-SAB-044..054`, `075`, `078`), supresión biométrica Ley 1581 y auditoría de solo lectura. |
| 10 | `CompDatosYAlmacen` | Datos | `IRepo*`, `IAlmacenPrivado` | PostgreSQL 16 + volumen cifrado de archivos | Persistencia ACID en 3FN (`21` tablas), archivos de soportes con control de acceso autenticado y copias cifradas. |
