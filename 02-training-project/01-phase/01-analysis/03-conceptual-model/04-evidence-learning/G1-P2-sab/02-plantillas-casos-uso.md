# Plantillas Extendidas de Casos de Uso Críticos (Anexo A)
## Producto G1-P2 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Nota de calidad:** Redactadas estrictamente a nivel de intención de negocio (sin nombres de tablas, SQL, endpoints ni frameworks, conforme al criterio C2 y la regla de arbitraje #10 de `Rubricas_G1.md`). Todas las ramas coinciden 1-a-1 con los diagramas de actividades `01a` y `01b`.

---

## Plantilla 1 · `CU-07 · Registrar asistencia biométrica y QR`

| Campo | Contenido |
|---|---|
| **Identificador y nombre** | `CU-07 · Registrar asistencia biométrica y QR` (incluye `CU-08 Verificar huella digital` y `CU-09 Validar código QR temporal`; extendido por `CU-10 Escalar incidencia por intentos fallidos`) |
| **Requisitos que atiende** | `RF-BIO-024`, `RF-BIO-025`, `RF-BIO-026`, `RF-BIO-027`, `RF-BIO-028`, `RF-BIO-029`, `RF-BIO-030`, `RF-BIO-031`, `RF-BIO-032`, `RF-BIO-050` |
| **Actor primario / secundarios** | Primario: **Aprendiz** · Secundario: **Servicio biométrico** |
| **Objetivo del actor** | Confirmar su identidad mediante huella digital y código QR vigente para registrar su asistencia ordinaria en una sesión activa de su ficha. |
| **Precondiciones** | 1. El aprendiz inició sesión en el sistema con una cuenta activa.<br>2. El aprendiz está vinculado a la ficha y cuenta con enrolamiento biométrico autorizado vigente.<br>3. Existe una sesión de formación activa abierta por el instructor de la ficha. |
| **Disparador** | El aprendiz selecciona la sesión activa de su ficha y solicita iniciar la marcación de asistencia. |
| **Flujo principal** | 1. El aprendiz elige la sesión activa correspondiente a su ficha.<br>2. El sistema confirma que la sesión está abierta y que el aprendiz posee enrolamiento biométrico habilitado.<br>3. El aprendiz presenta su huella digital ante el lector compatible.<br>4. El sistema solicita al Servicio biométrico el cotejo de la muestra contra la plantilla protegida del aprendiz (`CU-08`).<br>5. El Servicio biométrico confirma coincidencia válida y el sistema habilita la etapa de lectura de código QR con una ventana de 10 segundos.<br>6. El aprendiz escanea el código QR temporal proyectado en el ambiente por el instructor.<br>7. El sistema valida que el código QR pertenece a la sesión activa, es auténtico y no ha expirado (`CU-09`), y comprueba que no existe una asistencia previa del aprendiz para esa sesión.<br>8. El sistema registra la asistencia válida con origen ordinario biométrico-QR, anota el evento en la bitácora de auditoría sin almacenar ni exponer datos biométricos, y muestra confirmación clara al aprendiz. |
| **Flujos alternos** | **4a. Reintento dentro del límite permitido (intento 1 o 2 fallido):** Si la huella no coincide o se presenta un error temporal de lectura, el sistema incrementa el contador de intentos del proceso, informa una razón genérica sin exponer datos biométricos y permite reintentar desde el paso 3 mientras el contador sea menor a 3.<br>**7a. Reintento por código QR expirado dentro del límite permitido:** Si el código QR rotó justo antes del escaneo (más de 15 s) o venció la ventana de 10 s y el aprendiz aún tiene intentos disponibles (< 3), el sistema contabiliza el intento, informa la expiración y permite escanear el nuevo código vigente regresando al paso 5. |
| **Excepciones** | **4b / 7b. Límite de 3 intentos fallidos superado (`CU-10`):** Si el aprendiz acumula 3 fallos consecutivos de huella o QR, el sistema bloquea el flujo ordinario para esa sesión, genera automáticamente una incidencia vinculada a la sesión y al aprendiz, notifica al instructor líder en su tablero de alertas y finaliza sin registrar asistencia.<br>**7c. Asistencia duplicada (`RN-06`):** Si el sistema comprueba que el aprendiz ya posee una asistencia válida registrada para la misma sesión, rechaza el duplicado, conserva intacto el registro original e informa al aprendiz que su asistencia ya fue confirmada.<br>**4c. Falla de disponibilidad del lector biométrico:** Si el Servicio biométrico responde con error técnico persistente, el sistema registra una novedad operativa y notifica al aprendiz e instructor para activar el flujo de contingencia (`CU-11`). |
| **Postcondiciones** | Queda registrada una única asistencia válida del aprendiz en la sesión activa con su marca de tiempo y origen ordinario, reflejada en el tablero del instructor y en la bitácora de auditoría. |
| **Reglas de negocio** | `RN-03`, `RN-04`, `RN-05`, `RN-06`, `RN-12` |
| **Pantalla del prototipo** | [pantalla-02-cu07-asistencia-huella-qr.svg](./05-prototipo-inicial/pantalla-02-cu07-asistencia-huella-qr.svg) |

---

## Plantilla 2 · `CU-06 · Abrir y gestionar sesión con QR`

| Campo | Contenido |
|---|---|
| **Identificador y nombre** | `CU-06 · Abrir y gestionar sesión con QR` (extendido por `CU-11 Registrar asistencia manual o cancelar sesión`; precede a `CU-12 Cerrar sesión y exportar reporte`) |
| **Requisitos que atiende** | `RF-BIO-018`, `RF-BIO-019`, `RF-BIO-020`, `RF-BIO-021`, `RF-BIO-023`, `RF-BIO-032`, `RF-BIO-033`, `RF-BIO-044` |
| **Actor primario / secundarios** | Primario: **Instructor líder** · Secundarios: Ninguno |
| **Objetivo del actor** | Abrir una sesión de formación para una de sus fichas asignadas, proyectar un código QR rotativo y supervisar las asistencias e incidencias en tiempo real. |
| **Precondiciones** | 1. El instructor inició sesión con cuenta activa y rol autorizado.<br>2. La ficha seleccionada se encuentra activa y asignada al instructor. |
| **Disparador** | El instructor accede a su panel de fichas y selecciona la opción de abrir una nueva sesión de asistencia. |
| **Flujo principal** | 1. El instructor selecciona la ficha y confirma el inicio de la sesión de formación.<br>2. El sistema verifica los permisos del instructor sobre la ficha y valida que no exista otra sesión incompatible abierta de forma superpuesta.<br>3. El sistema crea la sesión en estado activa con identificador único y marca horaria oficial del servidor.<br>4. El sistema genera el primer código QR vinculado exclusivamente a la sesión activa y activa el tablero de seguimiento en tiempo real.<br>5. El instructor proyecta el código QR en el ambiente de formación para los aprendices.<br>6. El sistema renueva automáticamente el código QR cada 15 segundos (invalidando inmediatamente los códigos anteriores) mientras actualiza el listado de asistentes e incidencias.<br>7. El instructor revisa y resuelve las incidencias registradas (clasificándolas con trazabilidad) hasta decidir cerrar la sesión (`CU-12`). |
| **Flujos alternos** | **6a. Resolución de incidencia de un aprendiz:** Si aparece una alerta en el buzón de incidencias por 3 intentos fallidos, el instructor selecciona la incidencia, registra su decisión clasificada y observación; el sistema guarda responsable, fecha y decisión sin convertir automáticamente una incidencia rechazada en asistencia válida.<br>**6b. Activación de contingencia operativa (`CU-11`):** Si durante la sesión falla la conectividad, la energía o el lector biométrico, el instructor invoca el flujo de contingencia para tomar asistencia manual digital o cancelar la clase. |
| **Excepciones** | **2a. Sesión superpuesta prohibida (`RF-BIO-019`):** Si ya existe una sesión activa para la misma ficha que entra en conflicto según la política institucional, el sistema impide abrir la nueva sesión y muestra el identificador de la sesión abierta.<br>**2b. Ficha no autorizada:** Si el instructor intenta abrir sesión sobre una ficha no asignada a su cuenta, el sistema deniega la operación y registra el intento en auditoría. |
| **Postcondiciones** | La sesión queda abierta y trazada con emisión periódica de códigos QR vigentes y seguimiento auditable de asistencias e incidencias. |
| **Reglas de negocio** | `RN-03`, `RN-04`, `RN-05`, `RN-12` |
| **Pantalla del prototipo** | [pantalla-01-cu06-abrir-sesion-qr.svg](./05-prototipo-inicial/pantalla-01-cu06-abrir-sesion-qr.svg) |

---

## Plantilla 3 · `CU-11 · Registrar asistencia manual o cancelar sesión`

| Campo | Contenido |
|---|---|
| **Identificador y nombre** | `CU-11 · Registrar asistencia manual o cancelar sesión` |
| **Requisitos que atiende** | `RF-BIO-034`, `RF-BIO-036`, `RF-BIO-037`, `RF-BIO-038`, `RF-BIO-039`, `RF-BIO-050` |
| **Actor primario / secundarios** | Primario: **Instructor líder** · Secundarios: Ninguno |
| **Objetivo del actor** | Garantizar la continuidad del control de asistencia mediante registro manual auditado o cancelación justificada de la sesión cuando fallen los medios tecnológicos. |
| **Precondiciones** | 1. El instructor inició sesión con rol autorizado sobre la ficha.<br>2. Existe una sesión abierta o programada afectada por una novedad operativa (energía, conectividad o lector). |
| **Disparador** | El instructor activa la opción de contingencia en su sesión debido a una falla técnica verificable. |
| **Flujo principal** | 1. El instructor selecciona el modo de contingencia dentro de la sesión de la ficha.<br>2. El sistema solicita indicar el tipo de contingencia (registro manual digital o cancelación de clase) y la causa operativa.<br>3. El instructor elige el registro manual digital e ingresa la causa detallada.<br>4. El sistema presenta el listado de aprendices inscritos en la ficha para marcación manual.<br>5. El instructor marca el estado de asistencia de los aprendices afectados y confirma el envío.<br>6. El sistema guarda cada asistencia identificando explícitamente su origen manual de contingencia, el responsable y la causa.<br>7. El sistema registra la operación en la bitácora de auditoría (conservando valor anterior y nuevo si hubo corrección) y actualiza el tablero de la sesión. |
| **Flujos alternos** | **3a. Cancelación de clase por contingencia (`RN-08`):** Si no es viable continuar la clase ni realizar registro manual, el instructor elige cancelar la sesión, escribe el motivo y adjunta un documento o evidencia de soporte; el sistema valida el adjunto, cambia el estado de la sesión a cancelada, conserva la evidencia y registra el evento en auditoría. |
| **Excepciones** | **3b. Causa o soporte omitido:** Si el instructor intenta registrar asistencia manual sin indicar causa, o cancelar la clase sin motivo o soporte válido, el sistema impide guardar y solicita completar los datos obligatorios.<br>**5a. Permiso insuficiente:** Si un usuario sin rol autorizado sobre la ficha intenta modificar una asistencia existente, el sistema rechaza la modificación y deja registro de seguridad en auditoría. |
| **Postcondiciones** | Las asistencias manuales quedan registradas con distinción de origen en reportes, o la sesión queda formalmente cancelada con evidencia y trazabilidad completa en bitácora. |
| **Reglas de negocio** | `RN-07`, `RN-08`, `RN-12` |
| **Pantalla del prototipo** | [pantalla-03-cu11-contingencia-incidencias.svg](./05-prototipo-inicial/pantalla-03-cu11-contingencia-incidencias.svg) |

---

## Plantilla 4 · `CU-13 · Gestionar excusas y soportes`

| Campo | Contenido |
|---|---|
| **Identificador y nombre** | `CU-13 · Gestionar excusas y soportes` |
| **Requisitos que atiende** | `RF-BIO-040`, `RF-BIO-041`, `RF-BIO-042`, `RF-BIO-043`, `RF-BIO-050` |
| **Actor primario / secundarios** | Primarios: **Aprendiz** (envía y consulta) e **Instructor líder** (confirma recepción) |
| **Objetivo del actor** | Permitir al aprendiz presentar una justificación con soporte por una ausencia y al instructor confirmar su recepción de manera auditable. |
| **Precondiciones** | 1. El aprendiz o el instructor inició sesión con cuenta activa.<br>2. Existe una fecha o sesión de formación registrada asociada a la ficha del aprendiz. |
| **Disparador** | El aprendiz consulta su historial de asistencias, ubica una ausencia y selecciona enviar excusa. |
| **Flujo principal** | 1. El aprendiz selecciona la fecha o sesión asociada a su ausencia.<br>2. El sistema despliega el formulario de excusa solicitando tipo, explicación y documento de soporte.<br>3. El aprendiz ingresa la justificación y adjunta el archivo de soporte correspondiente.<br>4. El sistema valida que el formato y el tamaño del adjunto cumplan las políticas permitidas y restringe su acceso únicamente a roles autorizados.<br>5. El sistema crea la excusa en estado pendiente, la vincula al aprendiz y a la sesión, y notifica al instructor líder de la ficha.<br>6. El instructor consulta la excusa desde su panel de novedades y confirma su recepción.<br>7. El sistema actualiza el estado de la excusa a recibida con fecha y responsable (sin aprobar automáticamente la falta), registra la acción en auditoría y permite al aprendiz consultar el nuevo estado. |
| **Flujos alternos** | **3a. Envío de excusa sin archivo adjunto:** Cuando el tipo de justificación no requiere documento soporte, el aprendiz envía únicamente el texto explicativo; el sistema guarda la excusa en estado pendiente sin exigir adjunto y continúa en el paso 5. |
| **Excepciones** | **4a. Archivo de soporte no permitido (`RF-BIO-041`):** Si el archivo adjunto supera el tamaño máximo o corresponde a un formato prohibido, el sistema rechaza la carga sin almacenar ni publicar el archivo y solicita un documento válido.<br>**6a. Acceso a excusa ajena:** Si un aprendiz o instructor intenta consultar o confirmar una excusa fuera de su alcance de usuario o ficha, el sistema deniega el acceso. |
| **Postcondiciones** | La excusa queda registrada con su soporte validado (si aplica) y su estado actualizado a pendiente o recibida con trazabilidad de fecha y responsable. |
| **Reglas de negocio** | `RN-09`, `RN-12` |
| **Pantalla del prototipo** | [pantalla-04-cu13-excusas-y-soportes.svg](./05-prototipo-inicial/pantalla-04-cu13-excusas-y-soportes.svg) |
