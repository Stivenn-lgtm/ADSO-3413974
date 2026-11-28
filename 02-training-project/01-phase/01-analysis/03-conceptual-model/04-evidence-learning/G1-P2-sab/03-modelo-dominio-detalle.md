# Modelo de Dominio — Detalle de Clases Conceptuales SAB (v2.3)

**Producto:** G1-P2 · **Diagrama:** [03-modelo-dominio.svg](./03-modelo-dominio.svg) · **Fuente editable:** [03-modelo-dominio.drawio](./03-modelo-dominio.drawio)

> **Criterio aplicado:** El modelo de dominio representa únicamente **conceptos del negocio, sus atributos esenciales y sus relaciones** (sin métodos, sin tipos SQL y sin llaves foráneas `id_*`).

---

## 1. Catálogo de Clases Conceptuales (`20` Clases)

| # | Clase conceptual | Atributos del negocio | Relación con `SRS-SAB-001` v2.3 |
|---|---|---|---|
| 1 | `Usuario` *(superclase abstracta)* | nombreCompleto, apellido, documento, correo, estadoCuenta, rol | Generaliza los 3 roles reales (`CU-01`, `CU-30`) |
| 2 | `Aprendiz` *(hereda de `Usuario`)* | estadoAcademico, alternativaSinBiometria | Rol primario (`RF-SAB-012..016`, `082`, `095..097`) |
| 3 | `Instructor` *(hereda de `Usuario`)* | especialidad, materiasHabilitadas | Rol primario (`RF-SAB-008`, `085`, `018..023`) |
| 4 | `Superadmin` *(hereda de `Usuario`)* | alcanceSede | Rol primario institucional (`RF-SAB-006..011`, `048`) |
| 5 | `Sede` | codigoSede, nombreSede, direccion, estado | Catálogo institucional (`RF-SAB-006`: Comercio e Industria Neiva) |
| 6 | `ProgramaFormacion` | codigoPrograma, nombrePrograma, nivelFormacion, estado | Catálogo académico (`RF-SAB-065`, `068`) |
| 7 | `Ambiente` | codigoAmbiente, nombreAmbiente, capacidad, estado | Espacios de clase por sede (`RF-SAB-066`) |
| 8 | `Jornada` | nombreJornada, horaInicio, horaFin | Franjas horarias válidas (`RF-SAB-067`, `RN-026`) |
| 9 | `Ficha` | numeroFicha, fechaInicio, fechaFin, estado | Grupo formativo (`RF-SAB-007`, `096`) |
| 10 | `AsignacionLiderazgo` *(clase de asociación `Ficha`–`Instructor`)* | esLider, fechaAsignacion, fechaFin, activa | Control de líder de ficha con historial (`RF-SAB-009`, `RN-001`, `RN-002`) |
| 11 | `Competencia` | codigoCompetencia, nombreCompetencia, resultadoAprendizaje, estado | Consulta académica por ficha (`RF-SAB-083`, `RN-029`) |
| 12 | `Horario` | diaSemana, horaInicio, horaFin, materia, estado | Programación sin cruces por ficha/instructor/ambiente (`RF-SAB-086..088`, `RN-027`) |
| 13 | `Sesion` | fechaHoraApertura, fechaHoraCierre, limiteRetardoMin, estado, motivoCancelacion, soporteCancelacion | Clase abierta para registrar asistencia (`RF-SAB-018..023`, `038`, `RN-016`, `RN-017`) |
| 14 | `CodigoTemporal` | tipoCodigo *(QR / Manual)*, valorCodigo, emitidoEn, venceEn, activo | Código QR (15 s) y código manual (60 s) (`RF-SAB-020`, `021`, `055`, `RN-004`) |
| 15 | `ConsentimientoBiometrico` | versionAviso, fundamento, decisionAutorizacion, fechaDecision, fechaRetiro | Cumplimiento Ley 1581 y retiro (`RF-SAB-017`, `051`, `077`, `RN-014`) |
| 16 | `CredencialIdentidad` | modalidad *(Facial / WebAuthn)*, referenciaProtegida, estadoCredencial, fechaRegistro, fechaRevocacion | Identidad verificable sin guardar imágenes de huellas (`RF-SAB-024`, `057`, `061`, `072`) |
| 17 | `Asistencia` | fechaHoraServidor, estadoPuntualidad *(Puntual/Retardo/Ausente)*, origenRegistro *(Facial/WebAuthn/Manual)*, motivoManual, valorAnterior, claveIdempotencia | Registro único por aprendiz y sesión (`RF-SAB-029`, `036`, `039`, `059`, `079`, `RN-006`, `RN-020`) |
| 18 | `Incidencia` | tipo *(3 fallos / Novedad operativa)*, descripcion, intentosFallidos, estado, decision, motivoResolucion, fechaResolucion | Escalamiento y novedades de sesión (`RF-SAB-028`, `031..035`, `076`, `RN-005`) |
| 19 | `Excusa` | fechaInasistencia, motivoTexto, rutaSoportePrivado, tipoArchivo, tamanoBytes, estado *(Pendiente/Recibida/Aprobada/Rechazada)*, motivoResolucion | Gestión de excusas con soporte ≤ 10 MB (`RF-SAB-040..043`, `073`, `081`, `RN-009`) |
| 20 | `NovedadInstitucional` *(y `Notificacion` / `Auditoria` / `ParametroSistema` como soporte)* | titulo, contenido, destinatarioRol, estado *(Borrador/Publicada/Retirada)*, fijada, fechaPublicacion | Comunicaciones oficiales y trazabilidad (`RF-SAB-084`, `089..092`, `094`, `050`, `010`) |

## 2. Relaciones y Multiplicidades Clave
- `Sede` `1` — `0..*` `Ambiente` y `Sede` `1` — `0..*` `Ficha` (una sede agrupa ambientes y fichas).
- `ProgramaFormacion` `1` — `0..*` `Ficha` y `ProgramaFormacion` `1` — `1..*` `Competencia`.
- `Ficha` `1` — `0..*` `Aprendiz` (cada aprendiz pertenece a una ficha válida del catálogo, `RF-SAB-096`).
- `Ficha` `0..*` — `1..*` `Instructor` a través de la clase de asociación `AsignacionLiderazgo`.
- `Horario` se asocia a exactamente `1` `Ficha`, `1` `Instructor`, `1` `Ambiente` y `1` `Jornada` (sin solapamientos, `RN-027`).
- `Sesion` `1` ◆— `0..*` `CodigoTemporal` (**composición:** los códigos temporales no existen fuera de su sesión).
- `Sesion` `1` — `0..*` `Asistencia` y `Aprendiz` `1` — `0..*` `Asistencia` (regla de unicidad por par sesión-aprendiz).
- `Aprendiz` `1` — `0..*` `ConsentimientoBiometrico`, `0..*` `CredencialIdentidad`, `0..*` `Excusa` y `0..*` `Incidencia`.
