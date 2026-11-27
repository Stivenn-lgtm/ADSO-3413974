# A5 · Vista de Componentes e Interfaces
## Producto G2-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Diagramas:** [04-vista-componentes.drawio](./04-vista-componentes.drawio) · [04-vista-componentes.svg](./04-vista-componentes.svg)

## Tabla de Mapeo de Componentes, Interfaces, Clases y Requisitos (8 componentes ≥ 5 exigidos)

| Componente | Interfaz provista | Interfaz requerida | Clases del diagrama A2 que agrupa | Requisitos que atiende |
|---|---|---|---|---|
| `WebAppSAB` | `UI Responsiva (SPA)` | `IAuthAPI`, `IAcademicoAPI`, `ISesionAPI`, `IAsistenciaAPI`, `IReporteAPI`, `IExcusaAPI` | Vistas cliente por rol (sin lógica de negocio ni persistencia) | `RNF-BIO-012` a `015` |
| `CompAutenticacionRBAC` | `IAuthAPI`, `IAutorizacion` | `IRepositorioDatos`, `IAuditoria` | `Usuario`, `Aprendiz`, `Instructor`, `Coordinador`, `Administrador` | `RF-BIO-001` a `005`, `RNF-BIO-001` a `003` |
| `CompGestionAcademica` | `IAcademicoAPI` | `IAutorizacion`, `IRepositorioDatos`, `IAuditoria` | `Sede`, `Ficha`, `Aprendiz`, `Instructor`, `Administrador` | `RF-BIO-006` a `016` |
| `CompSesionesYQR` | `ISesionAPI`, `IValidadorQR` | `IAutorizacion`, `IRepositorioDatos`, `IAuditoria` | `SesionFormacion`, `TokenQR` | `RF-BIO-018` a `023`, `RNF-BIO-011` |
| `CompAsistenciaYContingencia` | `IAsistenciaAPI` | `IAutorizacion`, `IValidadorQR`, `IProveedorBiometrico`, `IRepositorioDatos`, `IAuditoria` | `FachadaAsistenciaSAB`, `ServicioAsistencia`, `IEstrategiaVerificacion`, `VerificacionBiometricaQR`, `VerificacionManualContingencia`, `Asistencia`, `Incidencia` | `RF-BIO-024` a `039` |
| `CompReportesYExcusas` | `IReporteAPI`, `IExcusaAPI` | `IAutorizacion`, `IRepositorioDatos`, `IAuditoria` | `IGeneradorReporte`, `GeneradorReportePDF`, `GeneradorReporteXLSX`, `Excusa`, `Coordinador` | `RF-BIO-040` a `049`, `RNF-BIO-006` |
| `CompAdaptadorBiometrico` | `IProveedorBiometrico` | `Contrato SDK Lector` | `RegistroBiometrico` | `RF-BIO-017`, `024`, `052`, `053`, `RNF-BIO-004`, `022` |
| `CompAuditoriaYPrivacidad` | `IAuditoria`, `IBajaBiometrica` | `IRepositorioDatos`, `IProveedorBiometrico` | `ServicioAuditoria`, `RegistroBiometrico` | `RF-BIO-050` a `054`, `RNF-BIO-005`, `017`, `021` |
| `RepositorioDatosSAB` | `IRepositorioDatos` | Motor PostgreSQL 16 + Storage | Capa de persistencia (13 tablas 3FN + soportes cifrados) | `RNF-BIO-004`, `006`, `010` |
