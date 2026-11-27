# Matriz Requisito → Caso de Uso y Clasificación de Requisitos
## Producto G1-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Fuente:** `SRS-SAB-001` v1.1 (54 Requisitos Funcionales y 24 Requisitos No Funcionales)  
**Cobertura funcional:** **54 / 54 (100 %)** — supera el mínimo exigible del 90 %.

---

## 1. Distinción entre Requisitos Funcionales (RF) y No Funcionales (RNF)

En la ingeniería de requisitos (ISO/IEC/IEEE 29148), los **requisitos funcionales** y los **no funcionales** cumplen papeles distintos en el modelado de casos de uso:

- **Requisitos Funcionales (`RF-BIO-001` a `RF-BIO-054`):** Describen *qué hace* el sistema — servicios, acciones observables y transformaciones de negocio solicitadas por los actores (por ejemplo, abrir una sesión, verificar huella, validar QR, emitir reportes). **Cada RF se mapea directamente a uno o más Casos de Uso.**
- **Requisitos No Funcionales (`RNF-BIO-001` a `RNF-BIO-024`):** Describen *cómo debe comportarse* el sistema en términos de calidad, restricciones y atributos transversales (seguridad, rendimiento, disponibilidad, usabilidad, mantenibilidad y privacidad). **No se modelan como casos de uso aislados**, sino como restricciones y criterios de aceptación que condicionan varios casos de uso y la arquitectura posterior (Guía 2).

### Resumen de RNF (no modelados como CU, sí trazados como restricciones)
| Categoría RNF | Identificadores | Naturaleza (por qué son RNF y no CU) | Casos de uso impactados |
|---|---|---|---|
| Seguridad de la información | `RNF-BIO-001` a `RNF-BIO-006` | Controles transversales (RBAC en servidor, HTTPS/TLS, hash+sal en contraseñas, cifrado de plantillas, inmutabilidad de bitácora, validación de adjuntos). | `CU-01` a `CU-15` (especialmente `CU-01`, `CU-05`, `CU-08`, `CU-13`, `CU-14`, `CU-15`) |
| Rendimiento y disponibilidad | `RNF-BIO-007` a `RNF-BIO-011` | Atributos medibles (p95 ≤ 3 s, 100 concurrentes, 99 % disponibilidad, respaldos/restauración, reloj NTP sincronizado). | `CU-06`, `CU-07`, `CU-08`, `CU-09`, `CU-12`, `CU-14` |
| Usabilidad y accesibilidad | `RNF-BIO-012` a `RNF-BIO-015` | Cualidades de interfaz (responsivo móvil/escritorio, mensajes claros, contraste/teclado, mínima fricción). | `CU-01`, `CU-06`, `CU-07`, `CU-11`, `CU-13` |
| Mantenibilidad y escalabilidad | `RNF-BIO-016` a `RNF-BIO-019` | Cualidades internas de diseño (modularidad, observabilidad sin fugas, pruebas automatizadas, parámetros externos). | `CU-02`, `CU-06`, `CU-07`, `CU-10`, `CU-14` |
| Privacidad y compatibilidad | `RNF-BIO-020` a `RNF-BIO-024` | Restricciones legales y técnicas (minimización, retención/supresión, certificación SDK lector, consentimiento Ley 1581, API versionada). | `CU-04`, `CU-05`, `CU-08`, `CU-12`, `CU-15` |

---

## 2. Matriz Completa Requisito Funcional → Caso de Uso (`54 / 54 = 100 %`)

| ID RF | Módulo SRS | Descripción resumida del requisito funcional | Prioridad | Caso(s) de Uso asignado(s) | Actor principal |
|---|---|---|---|---|---|
| `RF-BIO-001` | 4.1 Autenticación | Iniciar sesión con credenciales válidas y registrar último acceso | A | `CU-01 Iniciar y cerrar sesión` | Usuario autenticado |
| `RF-BIO-002` | 4.1 Autenticación | Finalizar sesión e invalidar token o identificador | A | `CU-01 Iniciar y cerrar sesión` | Usuario autenticado |
| `RF-BIO-003` | 4.1 Autenticación | Aplicar permisos por rol y alcance de ficha/sede | A | `CU-01 Iniciar y cerrar sesión` | Usuario autenticado |
| `RF-BIO-004` | 4.1 Autenticación | Restablecimiento seguro de credenciales sin revelar cuentas | M | `CU-01 Iniciar y cerrar sesión` | Usuario autenticado |
| `RF-BIO-005` | 4.1 Autenticación | Bloquear o limitar intentos fallidos de inicio de sesión | A | `CU-01 Iniciar y cerrar sesión` | Usuario autenticado |
| `RF-BIO-006` | 4.2 Admin. institucional | Crear, consultar y actualizar sedes institucionales | A | `CU-02 Gestionar sedes, fichas y usuarios` | Administrador |
| `RF-BIO-007` | 4.2 Admin. institucional | Crear y gestionar fichas vinculadas a una sede | A | `CU-02 Gestionar sedes, fichas y usuarios` | Administrador |
| `RF-BIO-008` | 4.2 Admin. institucional | Crear o desactivar cuentas de instructor y coordinador | A | `CU-02 Gestionar sedes, fichas y usuarios` | Administrador |
| `RF-BIO-009` | 4.2 Admin. institucional | Asignar o reasignar líderes de ficha con histórico de cambios | A | `CU-03 Reasignar líder de ficha` | Administrador |
| `RF-BIO-010` | 4.2 Admin. institucional | Configurar parámetros permitidos de intentos y caducidad del QR | M | `CU-02 Gestionar sedes, fichas y usuarios` | Administrador |
| `RF-BIO-011` | 4.2 Admin. institucional | Consultar estado general de usuarios, grupos y sesiones | M | `CU-14 Consultar reportes, historial y auditoría` | Administrador / Coordinador |
| `RF-BIO-012` | 4.3 Gestión aprendices | El líder crea cuenta de aprendiz en una ficha a cargo | A | `CU-04 Inscribir aprendiz en ficha` | Instructor líder |
| `RF-BIO-013` | 4.3 Gestión aprendices | Validar unicidad de documento e identificador de cuenta | A | `CU-04 Inscribir aprendiz en ficha` | Instructor líder |
| `RF-BIO-014` | 4.3 Gestión aprendices | Actualizar datos básicos del aprendiz con permisos | A | `CU-04 Inscribir aprendiz en ficha` | Instructor líder |
| `RF-BIO-015` | 4.3 Gestión aprendices | Consultar listado de aprendices y estado de vinculación por ficha | A | `CU-04 Inscribir aprendiz en ficha` | Instructor líder |
| `RF-BIO-016` | 4.3 Gestión aprendices | Desactivar o desvincular aprendices preservando trazabilidad | M | `CU-02 Gestionar sedes, fichas y usuarios` / `CU-04` | Administrador / Instructor líder |
| `RF-BIO-017` | 4.3 Gestión aprendices | Habilitar proceso controlado de enrolamiento de huella | A | `CU-05 Enrolar huella biométrica` | Aprendiz / Instructor líder |
| `RF-BIO-018` | 4.4 Sesiones formación | Abrir sesión de asistencia para una ficha autorizada | A | `CU-06 Abrir y gestionar sesión con QR` | Instructor líder |
| `RF-BIO-019` | 4.4 Sesiones formación | Evitar abrir sesiones superpuestas si la política lo prohíbe | A | `CU-06 Abrir y gestionar sesión con QR` | Instructor líder |
| `RF-BIO-020` | 4.4 Sesiones formación | Generar QR único vinculado a una sesión activa | A | `CU-06 Abrir y gestionar sesión con QR` | Instructor líder |
| `RF-BIO-021` | 4.4 Sesiones formación | Renovar QR automáticamente cada 15 segundos (configurable) | A | `CU-06 Abrir y gestionar sesión con QR` | Instructor líder |
| `RF-BIO-022` | 4.4 Sesiones formación | Cerrar una sesión con consolidación de resultados | A | `CU-12 Cerrar sesión y exportar reporte` | Instructor líder |
| `RF-BIO-023` | 4.4 Sesiones formación | Consultar sesiones propias por ficha, fecha y estado | A | `CU-06 Abrir y gestionar sesión con QR` / `CU-14` | Instructor líder |
| `RF-BIO-024` | 4.5 Verif. biométrica/QR | Solicitar cotejo de huella al proveedor biométrico compatible | A | `CU-08 Verificar huella digital` (incluido en `CU-07`) | Aprendiz (sec: Servicio biométrico) |
| `RF-BIO-025` | 4.5 Verif. biométrica/QR | Permitir etapa QR únicamente tras verificación biométrica exitosa | A | `CU-07 Registrar asistencia biométrica y QR` | Aprendiz |
| `RF-BIO-026` | 4.5 Verif. biométrica/QR | Validar identidad de sesión, vencimiento y firma/aleatoriedad del QR | A | `CU-09 Validar código QR temporal` (incluido en `CU-07`) | Aprendiz |
| `RF-BIO-027` | 4.5 Verif. biométrica/QR | Conceder ventana de 10 segundos para lectura QR tras habilitación | A | `CU-09 Validar código QR temporal` (incluido en `CU-07`) | Aprendiz |
| `RF-BIO-028` | 4.5 Verif. biométrica/QR | Limitar a 3 intentos el proceso ordinario; al límite bloquear y crear incidencia | A | `CU-10 Escalar incidencia por intentos fallidos` (extiende `CU-07`) | Aprendiz / Instructor líder |
| `RF-BIO-029` | 4.5 Verif. biométrica/QR | Registrar una única asistencia válida por aprendiz y sesión | A | `CU-07 Registrar asistencia biométrica y QR` | Aprendiz |
| `RF-BIO-030` | 4.5 Verif. biométrica/QR | Mostrar resultado de validación y razón genérica de rechazo sin exponer biometría | A | `CU-07 Registrar asistencia biométrica y QR` | Aprendiz |
| `RF-BIO-031` | 4.6 Incidencias | Crear incidencia ante fallas reiteradas o actividad sospechosa | A | `CU-10 Escalar incidencia por intentos fallidos` | Instructor líder (disparado desde `CU-07`) |
| `RF-BIO-032` | 4.6 Incidencias | Notificar al instructor sobre nuevas incidencias de su sesión | A | `CU-10 Escalar incidencia por intentos fallidos` | Instructor líder |
| `RF-BIO-033` | 4.6 Incidencias | Permitir clasificación y resolución auditada de incidencias | A | `CU-10 Escalar incidencia por intentos fallidos` | Instructor líder |
| `RF-BIO-034` | 4.6 Incidencias | Registrar novedades operativas de sesión, lector o conectividad | M | `CU-11 Registrar asistencia manual o cancelar sesión` | Instructor líder |
| `RF-BIO-035` | 4.6 Incidencias | Impedir que incidencia rechazada se convierta automáticamente en asistencia | A | `CU-10 Escalar incidencia por intentos fallidos` | Instructor líder |
| `RF-BIO-036` | 4.7 Contingencia manual | Habilitar registro manual digital cuando el método regular no esté disponible | A | `CU-11 Registrar asistencia manual o cancelar sesión` | Instructor líder |
| `RF-BIO-037` | 4.7 Contingencia manual | Distinguir en reportes registros manuales de verificaciones ordinarias | A | `CU-11` / `CU-12 Cerrar sesión y exportar reporte` | Instructor líder |
| `RF-BIO-038` | 4.7 Contingencia manual | Permitir cancelar clase registrando motivo y soporte | A | `CU-11 Registrar asistencia manual o cancelar sesión` | Instructor líder |
| `RF-BIO-039` | 4.7 Contingencia manual | Restringir modificaciones de asistencia a roles autorizados con auditoría | A | `CU-11 Registrar asistencia manual o cancelar sesión` | Instructor líder / Administrador |
| `RF-BIO-040` | 4.8 Excusas y soportes | Permitir al aprendiz enviar excusa relacionada con fecha/sesión | A | `CU-13 Gestionar excusas y soportes` | Aprendiz |
| `RF-BIO-041` | 4.8 Excusas y soportes | Validar formato, tamaño y acceso autorizado a los adjuntos | A | `CU-13 Gestionar excusas y soportes` | Aprendiz |
| `RF-BIO-042` | 4.8 Excusas y soportes | Permitir al instructor confirmar recepción de una excusa | A | `CU-13 Gestionar excusas y soportes` | Instructor líder |
| `RF-BIO-043` | 4.8 Excusas y soportes | Consultar estado e historial de excusas propias | M | `CU-13 Gestionar excusas y soportes` | Aprendiz |
| `RF-BIO-044` | 4.9 Reportes y supervisión | Generar lista de asistencias, ausencias e incidencias por sesión | A | `CU-12 Cerrar sesión y exportar reporte` | Instructor líder |
| `RF-BIO-045` | 4.9 Reportes y supervisión | Exportar reporte de cierre en formato PDF | A | `CU-12 Cerrar sesión y exportar reporte` | Instructor líder |
| `RF-BIO-046` | 4.9 Reportes y supervisión | Exportar reporte de cierre en formato XLSX | A | `CU-12 Cerrar sesión y exportar reporte` | Instructor líder |
| `RF-BIO-047` | 4.9 Reportes y supervisión | Filtrar estadísticas por sede, ficha, instructor y fechas | M | `CU-14 Consultar reportes, historial y auditoría` | Coordinador / Instructor líder |
| `RF-BIO-048` | 4.9 Reportes y supervisión | Permitir al coordinador consultar registros globales según alcance | A | `CU-14 Consultar reportes, historial y auditoría` | Coordinador |
| `RF-BIO-049` | 4.9 Reportes y supervisión | Permitir al instructor consultar historial solo de sus fichas/sesiones | A | `CU-14 Consultar reportes, historial y auditoría` | Instructor líder |
| `RF-BIO-050` | 4.10 Auditoría y privacidad | Registrar altas, reasignaciones, correcciones y cierres en bitácora | A | `CU-03`, `CU-11`, `CU-12`, `CU-14` | Administrador / Instructor líder |
| `RF-BIO-051` | 4.10 Auditoría y privacidad | Registrar aceptación del aviso de tratamiento antes del enrolamiento biométrico | A | `CU-05 Enrolar huella biométrica` | Aprendiz |
| `RF-BIO-052` | 4.10 Auditoría y privacidad | Eliminar plantilla biométrica al finalizar programa según política | A | `CU-15 Ejecutar baja biométrica al egreso` | Administrador (sec: Servicio biométrico) |
| `RF-BIO-053` | 4.10 Auditoría y privacidad | Evitar exponer imágenes y plantillas de huella en reportes o logs | A | `CU-12`, `CU-14`, `CU-15` | Instructor líder / Administrador |
| `RF-BIO-054` | 4.10 Auditoría y privacidad | Permitir consulta filtrable de bitácora por personal autorizado | M | `CU-14 Consultar reportes, historial y auditoría` | Administrador / Coordinador |

---

## 3. Resumen de Cobertura
- **Total de requisitos funcionales del SRS:** 54
- **Requisitos funcionales cubiertos por casos de uso:** **54 (100 %)**
- **Requisitos funcionales no cubiertos:** **0**
- **Requisitos no funcionales identificados y diferenciados:** **24 (`RNF-BIO-001` a `RNF-BIO-024`)**
