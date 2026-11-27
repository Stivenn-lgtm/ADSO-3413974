# A7 · Matriz de Trazabilidad (Análisis → Diseño)
## Producto G2-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Cobertura bidireccional verificada:** **100 % de los requisitos funcionales seleccionados y de los 10 módulos del SRS** (`RF-BIO-001` a `RF-BIO-054`) mapeados a clase(s), tabla(s) del modelo lógico (P2), componente(s) y decisión/patrón de diseño; **0 clases huérfanas** (toda clase de A2 responde al menos a un RF).

| Requisito(s) SRS | Clase(s) de A2 | Tabla(s) de B2 (P2) | Componente(s) de A5 | Decisión / Patrón aplicado |
|---|---|---|---|---|
| `RF-BIO-001` a `005` (Autenticación y RBAC) | `Usuario`, `Aprendiz`, `Instructor`, `Coordinador`, `Administrador` | `usuario`, `auditoria` | `CompAutenticacionRBAC` | Herencia `Usuario`, middleware RBAC en servidor, Argon2id + sal |
| `RF-BIO-006`, `007` (Sedes y fichas) | `Sede`, `Ficha`, `Administrador` | `sede`, `ficha` | `CompGestionAcademica` | Agregación `Sede` o── `Ficha` |
| `RF-BIO-008`, `009`, `010`, `011` (Roles, líderes, parámetros) | `Administrador`, `Instructor`, `Coordinador`, `Ficha`, `ServicioAuditoria` | `usuario`, `ficha_instructor`, `parametro_sistema`, `auditoria` | `CompGestionAcademica`, `CompAuditoriaYPrivacidad` | Entidad asociativa N:M `ficha_instructor` con histórico auditado |
| `RF-BIO-012` a `016` (Gestión de aprendices) | `Instructor`, `Aprendiz`, `Ficha` | `usuario`, `aprendiz`, `ficha` | `CompGestionAcademica` | Validación de líder (`RN-01`) y unicidad de documento |
| `RF-BIO-017`, `051` (Enrolamiento y consentimiento) | `Aprendiz`, `RegistroBiometrico` | `aprendiz`, `registro_biometrico`, `auditoria` | `CompAdaptadorBiometrico`, `CompAuditoriaYPrivacidad` | Bloqueo sin `consentimiento_ley1581 = TRUE` |
| `RF-BIO-018` a `023` (Sesiones y QR rotativo 15 s) | `Instructor`, `Ficha`, `SesionFormacion`, `TokenQR` | `sesion`, `token_qr`, `parametro_sistema` | `CompSesionesYQR` | Composición `SesionFormacion` ◆── `TokenQR` + reloj NTP servidor |
| `RF-BIO-024`, `025`, `026`, `027`, `029`, `030` (Doble validación Huella+QR) | `FachadaAsistenciaSAB`, `ServicioAsistencia`, `IEstrategiaVerificacion`, `VerificacionBiometricaQR`, `Asistencia`, `RegistroBiometrico`, `TokenQR` | `asistencia`, `token_qr`, `registro_biometrico`, `auditoria` | `CompAsistenciaYContingencia`, `CompAdaptadorBiometrico`, `CompSesionesYQR` | **Patrón Strategy #1** (`IEstrategiaVerificacion`) + **Patrón Facade** + `UNIQUE(id_sesion, id_aprendiz)` |
| `RF-BIO-028`, `031` a `035` (Intentos e incidencias) | `ServicioAsistencia`, `Incidencia`, `Instructor`, `ServicioAuditoria` | `incidencia`, `auditoria` | `CompAsistenciaYContingencia`, `CompAuditoriaYPrivacidad` | Bloqueo al 3.er fallo (`RN-05`) sin conversión automática a asistencia |
| `RF-BIO-036` a `039` (Contingencia manual y cancelación) | `FachadaAsistenciaSAB`, `VerificacionManualContingencia`, `SesionFormacion`, `Asistencia`, `ServicioAuditoria` | `asistencia`, `sesion`, `auditoria` | `CompAsistenciaYContingencia`, `CompAuditoriaYPrivacidad` | **Patrón Strategy #1** (`VerificacionManualContingencia`) + columna `origen` (`manual_contingencia`) |
| `RF-BIO-040` a `043` (Excusas y soportes) | `Aprendiz`, `Instructor`, `Excusa` | `excusa`, `auditoria` | `CompReportesYExcusas` | Validación MIME/tamaño en servidor + estado `recibida` (`RN-09`) |
| `RF-BIO-044` a `046` (Reportes PDF y XLSX) | `FachadaAsistenciaSAB`, `IGeneradorReporte`, `GeneradorReportePDF`, `GeneradorReporteXLSX`, `SesionFormacion`, `Asistencia` | `sesion`, `asistencia`, `incidencia` | `CompReportesYExcusas` | **Patrón Strategy #2** (`IGeneradorReporte`) sin datos biométricos (`RF-BIO-053`) |
| `RF-BIO-047` a `049` (Supervisión y consultas por alcance) | `Coordinador`, `Instructor`, `Sede`, `Ficha`, `SesionFormacion` | `sede`, `ficha`, `ficha_instructor`, `sesion`, `asistencia` | `CompReportesYExcusas`, `CompAutenticacionRBAC` | Filtrado obligatorio por alcance RBAC en servidor |
| `RF-BIO-050`, `052`, `053`, `054` (Auditoría y baja biométrica) | `Administrador`, `RegistroBiometrico`, `ServicioAuditoria` | `registro_biometrico`, `auditoria` | `CompAuditoriaYPrivacidad`, `CompAdaptadorBiometrico` | Bitácora protegida + supresión verificable al egreso (`RN-11`) |
| `RNF-BIO-001..006` (Seguridad y privacidad) | `Usuario`, `RegistroBiometrico`, `ServicioAuditoria` | Todas + políticas B6 | `CompAutenticacionRBAC`, `CompAdaptadorBiometrico`, `CompAuditoriaYPrivacidad` | TLS 1.3, Argon2id+sal, AES-256 biométrico, RBAC en servidor |
| `RNF-BIO-007..011` (Rendimiento, disponibilidad, NTP) | `TokenQR`, `SesionFormacion` | Índices y respaldos B5/B6 | `CompSesionesYQR`, `RepositorioDatosSAB` | FastAPI asíncrono, pool conexiones, NTP, respaldos diarios |

## Verificación Inversa (Clases → Requisitos: 0 Clases Huérfanas)
Las **18 clases y 2 interfaces** presentes en [02-diagrama-clases.svg](./02-diagrama-clases.svg) aparecen todas en la columna «Clase(s) de A2» de la tabla anterior, verificando **100 % de trazabilidad bidireccional**.
