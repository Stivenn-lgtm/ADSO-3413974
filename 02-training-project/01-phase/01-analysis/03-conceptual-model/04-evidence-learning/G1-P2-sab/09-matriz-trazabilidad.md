# Matriz de Trazabilidad Requisito → Artefactos de Análisis (Anexo C)
## Producto G1-P2 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Cobertura funcional verificada:** **54 / 54 RF (100 %)** trazados hasta Caso de Uso, Diagrama/Plantilla, Clase de Dominio, Entidad del MER y Pantalla del prototipo (en los casos críticos).

| Requisito | Caso de uso | Diagrama de actividades | Plantilla extendida | Clase de dominio | Entidad del MER | Pantalla del prototipo |
|---|---|---|---|---|---|---|
| `RF-BIO-001` | `CU-01` | N/A (flujo auxiliar) | N/A (críticos priorizados) | `Usuario` | `USUARIO` | N/A (base S17 Login) |
| `RF-BIO-002` | `CU-01` | N/A | N/A | `Usuario` | `USUARIO` | N/A |
| `RF-BIO-003` | `CU-01` | `01b` (verif. rol ficha) | `CU-06`, `CU-11`, `CU-13` | `Usuario`, `Ficha` | `USUARIO`, `FICHA_INSTRUCTOR` | Pantallas 1, 3, 4 |
| `RF-BIO-004` | `CU-01` | N/A | N/A | `Usuario` | `USUARIO` | N/A |
| `RF-BIO-005` | `CU-01` | N/A | N/A | `Usuario`, `EventoAuditoria` | `USUARIO`, `AUDITORIA` | N/A |
| `RF-BIO-006` | `CU-02` | N/A | N/A | `Sede`, `Administrador` | `SEDE` | N/A |
| `RF-BIO-007` | `CU-02` | N/A | N/A | `Ficha`, `Sede` | `FICHA`, `SEDE` | N/A |
| `RF-BIO-008` | `CU-02` | N/A | N/A | `Instructor`, `Coordinador` | `USUARIO` | N/A |
| `RF-BIO-009` | `CU-03` | N/A | N/A | `AsignacionLiderazgo`, `EventoAuditoria` | `FICHA_INSTRUCTOR`, `AUDITORIA` | N/A |
| `RF-BIO-010` | `CU-02` | `01a`, `01b` (parámetros) | `CU-06`, `CU-07` | `SesionFormacion`, `TokenQR` | `PARAMETRO_SISTEMA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-011` | `CU-14` | N/A | N/A | `Sede`, `Ficha`, `SesionFormacion` | `SEDE`, `FICHA`, `SESION` | Pantalla 1 (`CU-06`) |
| `RF-BIO-012` | `CU-04` | N/A | N/A | `Instructor`, `Aprendiz`, `Ficha` | `USUARIO`, `APRENDIZ`, `FICHA` | N/A |
| `RF-BIO-013` | `CU-04` | N/A | N/A | `Usuario`, `Aprendiz` | `USUARIO`, `APRENDIZ` | N/A |
| `RF-BIO-014` | `CU-04` | N/A | N/A | `Usuario`, `Aprendiz` | `USUARIO`, `APRENDIZ` | N/A |
| `RF-BIO-015` | `CU-04` | N/A | N/A | `Aprendiz`, `Ficha` | `APRENDIZ`, `FICHA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-016` | `CU-02` / `CU-04` | N/A | N/A | `Aprendiz`, `EventoAuditoria` | `APRENDIZ`, `AUDITORIA` | N/A |
| `RF-BIO-017` | `CU-05` | `01a` (precondición) | `CU-07` (precondición) | `Aprendiz`, `RegistroBiometrico` | `APRENDIZ`, `REGISTRO_BIOMETRICO` | Pantalla 2 (`CU-07`) |
| `RF-BIO-018` | `CU-06` | `01b-actividad-sesion` | `CU-06` | `SesionFormacion`, `Ficha`, `Instructor` | `SESION`, `FICHA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-019` | `CU-06` | `01b-actividad-sesion` | `CU-06` (Exc. 2a) | `SesionFormacion`, `Ficha` | `SESION` | Pantalla 1 (`CU-06`) |
| `RF-BIO-020` | `CU-06` | `01b-actividad-sesion` | `CU-06` | `SesionFormacion`, `TokenQR` | `SESION`, `TOKEN_QR` | Pantalla 1 (`CU-06`) |
| `RF-BIO-021` | `CU-06` | `01b-actividad-sesion` | `CU-06` | `TokenQR` | `TOKEN_QR`, `PARAMETRO_SISTEMA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-022` | `CU-12` | `01b-actividad-sesion` | `CU-06` (cierre) | `SesionFormacion`, `Asistencia` | `SESION`, `ASISTENCIA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-023` | `CU-06` / `CU-14` | `01b-actividad-sesion` | `CU-06` | `SesionFormacion`, `Instructor` | `SESION`, `FICHA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-024` | `CU-08` (en `CU-07`) | `01a-actividad-asistencia` | `CU-07` | `Aprendiz`, `RegistroBiometrico` | `REGISTRO_BIOMETRICO` | Pantalla 2 (`CU-07`) |
| `RF-BIO-025` | `CU-07` | `01a-actividad-asistencia` | `CU-07` | `Aprendiz`, `TokenQR`, `Asistencia` | `REGISTRO_BIOMETRICO`, `TOKEN_QR` | Pantalla 2 (`CU-07`) |
| `RF-BIO-026` | `CU-09` (en `CU-07`) | `01a-actividad-asistencia` | `CU-07` | `TokenQR`, `SesionFormacion` | `TOKEN_QR`, `SESION` | Pantalla 2 (`CU-07`) |
| `RF-BIO-027` | `CU-09` (en `CU-07`) | `01a-actividad-asistencia` | `CU-07` (Alt. 7a) | `TokenQR` | `TOKEN_QR`, `PARAMETRO_SISTEMA` | Pantalla 2 (`CU-07`) |
| `RF-BIO-028` | `CU-10` (ext. `CU-07`) | `01a-actividad-asistencia` | `CU-07` (Exc. 4b/7b) | `Incidencia`, `Aprendiz`, `SesionFormacion` | `INCIDENCIA`, `PARAMETRO_SISTEMA` | Pantallas 2 y 3 |
| `RF-BIO-029` | `CU-07` | `01a-actividad-asistencia` | `CU-07` (Exc. 7c) | `Asistencia`, `SesionFormacion`, `Aprendiz` | `ASISTENCIA` (`UK1`) | Pantalla 2 (`CU-07`) |
| `RF-BIO-030` | `CU-07` | `01a-actividad-asistencia` | `CU-07` | `Asistencia`, `Incidencia` | `ASISTENCIA`, `INCIDENCIA` | Pantalla 2 (`CU-07`) |
| `RF-BIO-031` | `CU-10` | `01a-actividad-asistencia` | `CU-07` (Exc. 4b/7b) | `Incidencia`, `SesionFormacion`, `Aprendiz` | `INCIDENCIA` | Pantalla 3 (`CU-11/10`) |
| `RF-BIO-032` | `CU-10` | `01a-actividad-asistencia` | `CU-06`, `CU-07` | `Incidencia`, `Instructor` | `INCIDENCIA`, `SESION` | Pantallas 1 y 3 |
| `RF-BIO-033` | `CU-10` | `01b-actividad-sesion` | `CU-06` (Alt. 6a) | `Incidencia`, `EventoAuditoria` | `INCIDENCIA`, `AUDITORIA` | Pantalla 3 (`CU-11/10`) |
| `RF-BIO-034` | `CU-11` | `01b-actividad-sesion` | `CU-11` | `SesionFormacion`, `Incidencia` | `INCIDENCIA`, `SESION` | Pantalla 3 (`CU-11/10`) |
| `RF-BIO-035` | `CU-10` | `01b-actividad-sesion` | `CU-06` (Alt. 6a) | `Incidencia`, `Asistencia` | `INCIDENCIA`, `ASISTENCIA` | Pantalla 3 (`CU-11/10`) |
| `RF-BIO-036` | `CU-11` | `01b-actividad-sesion` | `CU-11` | `Asistencia`, `SesionFormacion`, `Instructor` | `ASISTENCIA`, `SESION` | Pantalla 3 (`CU-11/10`) |
| `RF-BIO-037` | `CU-11` / `CU-12` | `01b-actividad-sesion` | `CU-11` | `Asistencia` (`origenRegistro`) | `ASISTENCIA` (`origen`) | Pantallas 1 y 3 |
| `RF-BIO-038` | `CU-11` | `01b-actividad-sesion` | `CU-11` (Alt. 3a) | `SesionFormacion` (`motivoCancelacion`) | `SESION` | Pantalla 3 (`CU-11/10`) |
| `RF-BIO-039` | `CU-11` | `01b-actividad-sesion` | `CU-11` (Exc. 5a) | `Asistencia`, `EventoAuditoria` | `ASISTENCIA`, `AUDITORIA` | Pantalla 3 (`CU-11/10`) |
| `RF-BIO-040` | `CU-13` | N/A | `CU-13` | `Excusa`, `Aprendiz`, `SesionFormacion` | `EXCUSA` | Pantalla 4 (`CU-13`) |
| `RF-BIO-041` | `CU-13` | N/A | `CU-13` (Exc. 4a) | `Excusa` (`soporteAdjunto`) | `EXCUSA` (`ruta_soporte`) | Pantalla 4 (`CU-13`) |
| `RF-BIO-042` | `CU-13` | N/A | `CU-13` | `Excusa`, `Instructor` | `EXCUSA`, `AUDITORIA` | Pantalla 4 (`CU-13`) |
| `RF-BIO-043` | `CU-13` | N/A | `CU-13` | `Excusa`, `Aprendiz` | `EXCUSA` | Pantalla 4 (`CU-13`) |
| `RF-BIO-044` | `CU-12` | `01b-actividad-sesion` | `CU-06` | `SesionFormacion`, `Asistencia`, `Incidencia` | `SESION`, `ASISTENCIA`, `INCIDENCIA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-045` | `CU-12` | `01b-actividad-sesion` | `CU-06` (cierre) | `SesionFormacion`, `Asistencia` | `SESION`, `ASISTENCIA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-046` | `CU-12` | `01b-actividad-sesion` | `CU-06` (cierre) | `SesionFormacion`, `Asistencia` | `SESION`, `ASISTENCIA` | Pantalla 1 (`CU-06`) |
| `RF-BIO-047` | `CU-14` | N/A | N/A | `Sede`, `Ficha`, `Instructor`, `Asistencia` | `SEDE`, `FICHA`, `SESION`, `ASISTENCIA` | N/A (base S17 Reportes) |
| `RF-BIO-048` | `CU-14` | N/A | N/A | `Coordinador`, `Sede`, `Ficha` | `USUARIO`, `SEDE`, `FICHA` | N/A |
| `RF-BIO-049` | `CU-14` | N/A | `CU-06` | `Instructor`, `Ficha`, `SesionFormacion` | `FICHA_INSTRUCTOR`, `SESION` | Pantalla 1 (`CU-06`) |
| `RF-BIO-050` | `CU-03`, `11`, `12`, `14` | `01a`, `01b` (auditoría) | `CU-07`, `CU-11`, `CU-13` | `EventoAuditoria`, `Usuario` | `AUDITORIA` | Pantallas 2, 3, 4 |
| `RF-BIO-051` | `CU-05` | `01a` (precondición) | `CU-07` (precondición) | `Aprendiz` (`consentimientoBiometrico`) | `APRENDIZ` (`consentimiento_ley1581`) | Pantalla 2 (`CU-07`) |
| `RF-BIO-052` | `CU-15` | N/A | N/A | `RegistroBiometrico`, `Aprendiz`, `EventoAuditoria` | `REGISTRO_BIOMETRICO`, `AUDITORIA` | N/A |
| `RF-BIO-053` | `CU-12`, `14`, `15` | `01a` (sin huella en log) | `CU-07` | `RegistroBiometrico`, `EventoAuditoria` | `REGISTRO_BIOMETRICO`, `AUDITORIA` | Pantalla 3 (`CU-11/10`) |
| `RF-BIO-054` | `CU-14` | N/A | N/A | `EventoAuditoria`, `Administrador` | `AUDITORIA`, `USUARIO` | N/A |
