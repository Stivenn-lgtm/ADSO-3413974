# Insumo de Referencia del Análisis — SRS-SAB-001 (v1.1, Resumen Trazable)
## Sistema de Asistencia Biométrica (SAB) · Ficha 3413974

> Este archivo consolida de forma anonimizada la especificación base del proyecto formativo del equipo (**SRS-SAB-001 v1.1**, 26 de octubre de 2026) para que todas las referencias a `RF-BIO-001..054`, `RNF-BIO-001..024`, `RN-01..12` y `CU-01..18` sean verificables directamente dentro del fork sin exponer datos personales.

## 1. Propósito y Alcance
- **Proyecto:** Sistema de Asistencia Biométrica (SAB) para el SENA (Centro de la Industria, la Empresa y los Servicios — sedes Comercio e Industria de Neiva, extensible a otras sedes configurables).
- **Problema:** Reemplazar el llamado a lista manual y planillas en papel por un registro digital ágil, confiable y auditable mediante **doble validación (huella digital + código QR rotativo de sesión)**, con plan de contingencia ante fallos técnicos y cumplimiento de la Ley 1581 de 2012.
- **Exclusiones v1.1:** Sin integración nativa garantizada con Sofía Plus/Zajuna, sin geolocalización GPS, sin reconocimiento facial y sin fase de menores de edad en colegios.

## 2. Actores
- **Primarios:** Aprendiz, Instructor líder de ficha, Coordinador, Administrador.
- **Secundario:** Servicio biométrico (componente externo/local de enrolamiento y cotejo de plantillas).

## 3. Reglas de Negocio (`RN-01` a `RN-12`)
| Código | Regla |
|---|---|
| `RN-01` | Solo el instructor líder asignado registra aprendices en sus fichas. |
| `RN-02` | El administrador puede asignar o reasignar el liderazgo dejando constancia en bitácora. |
| `RN-03` | Una asistencia ordinaria requiere verificación biométrica válida y QR de la misma sesión. |
| `RN-04` | El QR rota cada 15 segundos; la ventana de escaneo asignada al aprendiz es de 10 segundos (parámetros preliminares configurables). |
| `RN-05` | Se permiten hasta 3 intentos de validación fallidos por proceso; al superar el límite se crea incidencia para el instructor. |
| `RN-06` | Un aprendiz no puede generar dos asistencias válidas para la misma sesión. |
| `RN-07` | El instructor puede registrar asistencia manual de emergencia indicando motivo y dejando auditoría. |
| `RN-08` | Ante cancelación de clase por contingencia se exige registrar motivo y adjuntar soporte. |
| `RN-09` | El aprendiz puede presentar excusa; el instructor confirma recepción sin que ello implique aprobación automática. |
| `RN-10` | Al cerrar una sesión quedan disponibles exportaciones PDF y XLSX de su reporte. |
| `RN-11` | La biometría se elimina al finalizar el programa conforme a política documentada; los datos básicos pueden conservarse según reglas institucionales. |
| `RN-12` | Toda operación administrativa sensible deja usuario, fecha, recurso y resultado en auditoría. |

## 4. Catálogo Resumido de Requisitos Funcionales (`RF-BIO-001` a `RF-BIO-054`)
- **4.1 Autenticación y acceso (`RF-BIO-001` a `005`):** inicio de sesión y último acceso (`001`), cierre e invalidación de token (`002`), permisos RBAC por rol y alcance ficha/sede (`003`), restablecimiento seguro sin enumerar cuentas (`004`), bloqueo/límite configurable de intentos de login (`005`).
- **4.2 Administración institucional (`RF-BIO-006` a `011`):** gestión de sedes (`006`), fichas vinculadas a sede (`007`), crear/desactivar instructores y coordinadores (`008`), asignar/reasignar líderes con histórico (`009`), configurar intentos y caducidad QR (`010`), tablero de estado general (`011`).
- **4.3 Gestión de aprendices (`RF-BIO-012` a `017`):** creación por líder en ficha a cargo (`012`), unicidad de documento/cuenta (`013`), actualización de datos básicos (`014`), consulta de listado y vinculación por ficha (`015`), desactivación/desvinculación preservando trazabilidad (`016`), enrolamiento controlado de huella (`017`).
- **4.4 Sesiones de formación (`RF-BIO-018` a `023`):** abrir sesión por ficha autorizada (`018`), evitar sesiones superpuestas (`019`), generar QR único vinculado a sesión activa (`020`), renovar QR cada 15 s (`021`), cerrar sesión y consolidar resultados (`022`), consultar sesiones por ficha/fecha/estado (`023`).
- **4.5 Verificación biométrica y QR (`RF-BIO-024` a `030`):** solicitar cotejo al proveedor biométrico (`024`), habilitar QR solo tras huella exitosa (`025`), validar sesión/vencimiento/firma del QR (`026`), ventana de 10 s para lectura QR (`027`), límite de 3 intentos con bloqueo e incidencia (`028`), unicidad de asistencia por aprendiz-sesión (`029`), mostrar resultado y razón genérica sin exponer biometría (`030`).
- **4.6 Incidencias y novedades (`RF-BIO-031` a `035`):** crear incidencia por fallos reiterados/sospechosos (`031`), notificar al instructor (`032`), clasificar y resolver con auditoría (`033`), registrar novedades operativas de sesión/lector/red (`034`), impedir conversión automática de incidencia rechazada en asistencia (`035`).
- **4.7 Contingencia y control manual (`RF-BIO-036` a `039`):** registro manual digital con causa y responsable (`036`), distinguir origen manual vs ordinario en reportes (`037`), cancelar clase con motivo y soporte (`038`), restringir correcciones de asistencia a roles autorizados con valor anterior y nuevo en auditoría (`039`).
- **4.8 Excusas y soportes (`RF-BIO-040` a `043`):** envío de excusa vinculada a fecha/sesión (`040`), validación de formato/tamaño/acceso de adjuntos (`041`), confirmación de recepción por instructor (`042`), consulta de historial de excusas propias (`043`).
- **4.9 Reportes y supervisión (`RF-BIO-044` a `049`):** lista de asistencias, ausencias e incidencias por sesión (`044`), exportación PDF (`045`), exportación XLSX (`046`), filtros estadísticos por sede/ficha/instructor/fechas (`047`), consulta global para coordinador (`048`), consulta restringida a fichas propias para instructor (`049`).
- **4.10 Auditoría y privacidad (`RF-BIO-050` a `054`):** registro de eventos sensibles en bitácora (`050`), registro de aceptación del aviso de tratamiento previo al enrolamiento (`051`), eliminación verificable de plantilla biométrica al egreso (`052`), prohibición de exponer imágenes/plantillas en reportes o logs (`053`), consulta filtrable de bitácora inmutable (`054`).

## 5. Catálogo Resumido de Requisitos No Funcionales (`RNF-BIO-001` a `RNF-BIO-024`)
- **Seguridad (`001–006`):** RBAC en servidor (`001`), HTTPS obligatorio (`002`), contraseñas con derivación robusta y sal individual (`003`), minimización y cifrado de plantillas biométricas (`004`), bitácora protegida contra alteración (`005`), validación/restricción de adjuntos (`006`).
- **Rendimiento y disponibilidad (`007–011`):** p95 ≤ 3 s en consultas simples (`007`), 100 usuarios concurrentes piloto (`008`), disponibilidad 99 % mensual (`009`), copias de seguridad y restauración probada (`010`), reloj sincronizado en servidor para vigencia QR (`011`).
- **Usabilidad y accesibilidad (`012–015`):** diseño responsivo escritorio/móvil (`012`), mensajes útiles (`013`), etiquetas/contraste/teclado (`014`), mínima fricción en marcación ordinaria (`015`).
- **Mantenibilidad y escalabilidad (`016–019`):** modularidad por dominio (`016`), observabilidad con correlación sin datos sensibles (`017`), pruebas automatizadas de casos críticos (`018`), parámetros operativos externos configurables (`019`).
- **Privacidad y compatibilidad (`020–024`):** minimización de datos (`020`), política de retención/supresión (`021`), certificación de lector/SDK antes de producción (`022`), consentimiento y transparencia Ley 1581 (`023`), contratos API documentados y versionados (`024`).
