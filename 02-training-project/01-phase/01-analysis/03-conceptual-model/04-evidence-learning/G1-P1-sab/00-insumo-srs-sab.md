# Insumo Oficial Base — Especificación de Requisitos de Software (`SRS-SAB-001` v2.3)

**Proyecto:** Sistema de Asistencia Biométrica (SAB)  
**Institución:** SENA — Centro de la Industria, la Empresa y los Servicios (CIES), Sedes Comercio e Industria, Neiva (Huila)  
**Versión de referencia:** `SRS-SAB-001` v2.3 (`2026-11-27`) · **Estado:** Borrador revisado por Equipo SAB (Ficha `3413974`)  
**Prototipo visual de referencia:** Mockup web BioSENA (`https://biosena-asistencia-biom-trica.ai.studio/`) — referencia visual de pantallas, no evidencia de funcionalidad construida.

---

## 1. Síntesis del Proyecto Real

- **Problema:** En el SENA y en algunos colegios, la toma de asistencia mediante llamado a lista o planillas separadas consume tiempo de clase, genera errores de transcripción, aumenta el papeleo y dificulta consultar horarios, asistencias, retardos, ausencias y novedades.
- **Solución:** Aplicación web responsiva (desde `320 px` hasta escritorio, navegadores Chrome, Edge, Firefox y Safari sobre HTTPS) que centraliza asistencia, horarios, fichas, ambientes, competencias, incidencias, excusas, novedades institucionales, reportes PDF/XLSX y auditoría.
- **Flujo real de asistencia (`RN-003`, `RN-004`, `RN-015`):**
  1. El **Instructor** abre una sesión asignada y el sistema genera un **QR rotativo cada 15 s** y un **código manual temporal (60 s propuestos)**.
  2. El **Aprendiz** valida primero el QR o código manual (pertenece a su ficha y sesión activa) y luego confirma su identidad dentro de la ventana propuesta de **60 s** mediante **reconocimiento facial (cámara guiada con marco y solo el apellido del usuario)** o **WebAuthn** (credencial del dispositivo; sin llamarlo «huella» si solo confirma WebAuthn, `RN-021`/`RF-SAB-100`).
  3. En computador se priorizan **código manual + cámara**. Si no hay dispositivo compatible, permiso de cámara o autorización biométrica, siempre existe una **alternativa supervisada sin biometría** (`RN-015`, `RNF-SAB-034`).
  4. **Control de errores y unicidad:** Un fallo técnico o de red **no** suma intento fallido (`RN-005`, `RF-SAB-062`). Tres fallos de identidad en la misma sesión crean una incidencia para el instructor. Cada aprendiz tiene como máximo una asistencia por sesión (`RN-006`) con soporte de idempotencia (`RF-SAB-079`) y puntualidad definida por la hora del servidor (`RN-013`, `RF-SAB-059`).
- **Exclusiones explícitas:** No incluye geolocalización GPS, vigilancia facial continua, almacenamiento de imágenes de huellas, aplicaciones móviles nativas ni integración oficial con SOFIA Plus (las competencias, resultados y novedades se registran directamente en SAB).

## 2. Objetivos de Negocio (`ON-001` a `ON-008`)
- `ON-001` Digitalizar el registro de asistencia.
- `ON-002` Evitar duplicados y reducir la suplantación mediante controles autorizados.
- `ON-003` Reducir el tiempo de registro.
- `ON-004` Centralizar información de asistencia y horarios.
- `ON-005` Facilitar seguimiento de novedades y retardos.
- `ON-006` Permitir acceso multidispositivo.
- `ON-007` Mantener trazabilidad de operaciones.
- `ON-008` Proteger los datos personales.

## 3. Roles Reales (`3` Roles)
1. **Aprendiz:** Crea su cuenta indicando su número de ficha (validada contra el catálogo institucional y vinculada por ID interno), registra asistencia (QR/código + facial/WebAuthn o alternativa), envía excusas con soporte (`PDF/JPG/PNG ≤ 10 MB`), y consulta únicamente su historial, indicadores, competencias de su ficha, novedades aplicables y notificaciones.
2. **Instructor:** Abre, gestiona y cierra sesiones asignadas; proyecta QR/código manual; consulta marcas y estados de validación; registra contingencia manual con motivo o cancela sesiones con motivo y soporte; revisa y resuelve incidencias y excusas de sus fichas; genera reportes PDF/XLSX y consulta competencias/novedades de su alcance.
3. **Superadmin:** Administra cuentas de personal y roles (autorizados en servidor), sedes, programas, fichas, asignación de líder, ambientes, jornadas, instructores, horarios con bloqueo automático de cruces (ficha/instructor/ambiente), parámetros del sistema, novedades institucionales (borrador, publicar, fijar, retirar), supresión de datos biométricos, reportes institucionales y auditoría de solo lectura.

## 4. Volumen Completo de Especificación (`SRS-SAB-001` v2.3)
- **Requisitos Funcionales:** `100` (`RF-SAB-001` a `RF-SAB-100`).
- **Requisitos No Funcionales:** `40` (`RNF-SAB-001` a `RNF-SAB-040`).
- **Reglas de Negocio:** `29` (`RN-001` a `RN-029`).
- **Casos de Uso:** `30` (`CU-01` a `CU-30`), distribuidos en `7` módulos funcionales.
- **Procesos BPMN:** `3` (Planificación académica y horarios; Apertura de sesión y código; Registro de asistencia por aprendiz).
- **Entorno piloto propuesto en SRS:** Servidor `4 vCPU`, `8 GB RAM`, `80 GB SSD`, `100` concurrentes piloto (`200` tras prueba de carga), `99 %` disponibilidad piloto (`99,5 %` en Variante B de G3), `RPO 24 h / RTO 4 h`, `p95 ≤ 3 s`, `WCAG 2.1 AA`, `Docker Compose`, `OpenAPI`.
