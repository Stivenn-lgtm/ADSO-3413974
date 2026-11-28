# Notas de los Diagramas de Actividades — SAB (v2.3)

**Producto:** G1-P2 · **Base:** Procesos BPMN y casos de uso de `SRS-SAB-001` v2.3

---

## 1. Diagrama A · Registrar Asistencia (`CU-07` + `CU-06` + `CU-08` + `CU-09`)
- **Archivos:** [01a-actividad-registrar-asistencia.svg](./01a-actividad-registrar-asistencia.svg) · [01a-actividad-registrar-asistencia.drawio](./01a-actividad-registrar-asistencia.drawio)
- **Carriles (*swimlanes*):** `Aprendiz`, `Sistema SAB`, `Servicio Facial / WebAuthn`, `Instructor`.
- **Reglas clave modeladas:**
  1. Primero el aprendiz escanea el **QR (15 s)** o digita el **código manual temporal (60 s)** (`RN-003`, `RN-004`). Si está vencido, alterado o es de otra ficha, el sistema rechaza y solicita un código vigente.
  2. Si el código es válido, se abre una **transacción temporal de 60 s** (`RF-SAB-027`) y el sistema muestra las modalidades disponibles (cámara guiada mostrando solo el apellido, autenticador WebAuthn o **alternativa supervisada sin biometría**, `RN-015`).
  3. Ante un **error técnico o de cámara/red**, el sistema **no aumenta** el contador de intentos de identidad (`RN-005`, `RF-SAB-062`) y ofrece reintentar o pasar a alternativa supervisada (`RNF-SAB-034`).
  4. Ante **fallo de identidad**, suma al contador; al completar **3 fallos**, dispara en paralelo (`fork`/`join`) la creación de la incidencia y la notificación al `Instructor` (`CU-09`), sin crear asistencia automática (`RF-SAB-035`).
  5. Si la identidad se confirma dentro de los `60 s`, el sistema revalida que la sesión siga abierta (`RF-SAB-080`), aplica control de unicidad/idempotencia (`RN-006`, `RF-SAB-079`), clasifica puntualidad o retardo según la **hora del servidor** (`RN-013`) y muestra la confirmación sin exponer datos sensibles (`RF-SAB-030`).

---

## 2. Diagrama B · Planificación de Horarios sin Cruces y Ciclo de Sesión (`CU-25` + `CU-05` + `CU-10` + `CU-11` + `CU-12`)
- **Archivos:** [01b-actividad-horarios-y-sesion.svg](./01b-actividad-horarios-y-sesion.svg) · [01b-actividad-horarios-y-sesion.drawio](./01b-actividad-horarios-y-sesion.drawio)
- **Carriles (*swimlanes*):** `Superadmin`, `Sistema SAB`, `Instructor`.
- **Reglas clave modeladas:**
  1. En planificación académica, el `Superadmin` asigna ficha, instructor, ambiente, materia e intervalo (`hora_inicio < hora_fin`, `RN-026`). El sistema verifica si existe **cruce por ficha, instructor o ambiente** (`RN-027`, `RF-SAB-087`); si hay conflicto, bloquea y explica cuál recurso se cruza.
  2. El `Instructor` abre una sesión asignada (`CU-05`). El sistema valida que no haya sesión incompatible activa (`RF-SAB-019`) y habilita en paralelo el QR rotativo cada `15 s` y el código manual temporal (`60 s`).
  3. Durante la sesión, el instructor puede aplicar **contingencia manual** (con motivo y responsable, `RN-007`) o **cancelar la clase** (con motivo y soporte obligatorio, `RN-008`, sin generar ausencias, `RN-017`).
  4. Al cerrar la sesión (`CU-10`), el sistema bloquea nuevas marcas ordinarias (`RN-016`), consolida puntuales/retardos/ausencias y habilita exportación `PDF` y `XLSX` identificando el origen de cada registro (`RF-SAB-037`, `RF-SAB-045`, `RF-SAB-046`).
