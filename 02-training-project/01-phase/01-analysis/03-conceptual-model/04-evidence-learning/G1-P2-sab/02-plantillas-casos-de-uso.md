# Plantillas Extendidas de Casos de Uso — SAB (v2.3)

**Producto:** G1-P2 · **Enfoque:** Análisis puro centrado en intención del actor y respuesta del sistema, **sin detalles técnicos de implementación** (no se citan tablas SQL, frameworks ni endpoints).

---

## Plantilla 1 · `CU-08` Registrar asistencia *(incluye `CU-07 Validar QR o código` y `CU-06 Verificar identidad`)*

| Campo | Contenido |
|---|---|
| **ID y Nombre** | `CU-08` — Registrar asistencia |
| **Actor primario** | Aprendiz |
| **Actores secundarios** | Servicio de Cotejo Facial; Autenticador WebAuthn; Reloj institucional sincronizado |
| **Descripción breve** | Permite al aprendiz registrar de forma única su asistencia a una sesión activa validando primero el QR o código manual y luego su identidad (facial, WebAuthn o ruta supervisada). |
| **Precondiciones** | 1. El aprendiz tiene una cuenta activa y ya inició sesión en SAB.<br>2. El aprendiz está vinculado a una ficha activa del catálogo institucional.<br>3. Existe una sesión abierta para su ficha. |
| **Flujo principal** | 1. El aprendiz selecciona la opción para registrar asistencia en su sesión activa.<br>2. El sistema solicita escanear el código QR proyectado o ingresar el código manual temporal vigente.<br>3. El aprendiz presenta el código QR o digita el código manual.<br>4. El sistema verifica que el código sea auténtico, esté vigente y corresponda a la sesión activa y a la ficha del aprendiz; al validarlo, habilita una transacción temporal de identidad (60 segundos propuestos).<br>5. El sistema muestra las modalidades disponibles según el dispositivo y la autorización registrada (captura facial guiada mostrando solo el apellido, autenticador del dispositivo o alternativa supervisada) e informa claramente el método real sin llamarlo huella si solo valida credencial del dispositivo.<br>6. El aprendiz completa la verificación de identidad elegida.<br>7. El sistema valida la respuesta de identidad, comprueba que la sesión siga abierta y verifica que el aprendiz no tenga ya una asistencia registrada en esa sesión.<br>8. El sistema compara la hora institucional oficial con el límite de puntualidad de la sesión, registra la asistencia única (puntual o retardo) con su origen y muestra una confirmación clara sin exponer datos sensibles. |
| **Flujos alternos** | • **FA-01 (Alternativa supervisada — paso 5):** Si el aprendiz no autorizó biometría, no tiene cámara disponible o deniega el permiso de cámara, elige la alternativa supervisada y el sistema deriva el caso al instructor para registro manual con motivo.<br>• **FA-02 (Solicitud repetida por pérdida de señal — paso 7):** Si el aprendiz reenvía la misma confirmación por caída momentánea de conexión, el sistema detecta la operación ya completada y devuelve el registro existente sin duplicarlo.<br>• **FA-03 (Error técnico o de conexión — paso 6):** Si ocurre una falla técnica del servicio o de red, el sistema informa la causa sin incrementar el contador de fallos de identidad y permite reintentar o usar contingencia. |
| **Excepciones** | • **EX-01 (Código vencido, alterado o de otra ficha — paso 4):** El sistema rechaza el código y solicita uno vigente sin habilitar la verificación de identidad.<br>• **EX-02 (Ventana de identidad vencida — paso 7):** Si pasan los 60 segundos sin completar la identidad, el sistema exige validar un nuevo código.<br>• **EX-03 (Tres fallos de identidad — paso 7):** Al completar tres verificaciones fallidas en la misma sesión, el sistema detiene nuevos intentos, crea una incidencia y alerta al instructor (`CU-09`).<br>• **EX-04 (Sesión cerrada durante el proceso — paso 7):** El sistema rechaza el registro ordinario e informa que la sesión ya cerró. |
| **Postcondiciones** | Queda registrada exactamente una asistencia (puntual o retardo) con hora oficial y origen, o una incidencia/rechazo trazable sin almacenar imágenes faciales en bitácoras. |
| **Requisitos relacionados** | `RF-SAB-024` a `030`, `056` a `059`, `062`, `064`, `070`, `079`, `080`, `098` a `100`; `RN-003` a `006`, `013` a `016`, `018`, `021`, `022`, `024`. |

---

## Plantilla 2 · `CU-05` Abrir sesión y gestionar contingencias *(extendido por `CU-11` y `CU-12`)*

| Campo | Contenido |
|---|---|
| **ID y Nombre** | `CU-05` — Abrir sesión y gestionar contingencias |
| **Actor primario** | Instructor |
| **Actor secundario** | Reloj institucional sincronizado |
| **Descripción breve** | Permite al instructor abrir una sesión asignada a su ficha, proyectar el código QR rotativo y código manual, atender contingencias manuales o cancelar la clase con soporte, y cerrar la sesión consolidando resultados. |
| **Precondiciones** | 1. El instructor tiene cuenta activa y sesión iniciada.<br>2. El instructor está asignado a la ficha y al horario correspondiente. |
| **Flujo principal** | 1. El instructor selecciona la ficha, el ambiente y el horario asignado para iniciar clase.<br>2. El sistema verifica que el instructor tenga permiso sobre la ficha y que no exista otra sesión incompatible abierta.<br>3. El sistema abre la sesión con hora oficial institucional y genera un código QR que se renueva cada 15 segundos junto con un código manual temporal (60 segundos propuestos).<br>4. El instructor proyecta el código y supervisa en tiempo real el listado de aprendices confirmados, pendientes y rechazados sin visualizar datos biométricos.<br>5. Al finalizar el tiempo de registro, el instructor solicita cerrar la sesión.<br>6. El sistema bloquea nuevos registros ordinarios, marca como ausentes a los aprendices sin asistencia válida y habilita la consulta y exportación de reportes en PDF y XLSX identificando el origen de cada marca. |
| **Flujos alternos** | • **FA-01 (Registro manual por contingencia — paso 4, `CU-11`):** Si un aprendiz no puede validar por falla técnica o cuenta con alternativa supervisada, el instructor registra su asistencia manual indicando el motivo obligatorio; el registro queda marcado con origen manual y responsable.<br>• **FA-02 (Corrección de marca — paso 4):** Si el instructor corrige un estado de asistencia, ingresa un motivo y el sistema conserva el valor anterior y el nuevo en el historial.<br>• **FA-03 (Cancelar clase — paso 4, `CU-12`):** Si la clase debe suspenderse, el instructor ingresa el motivo y adjunta el soporte requerido; el sistema marca la sesión como cancelada y no genera ausencias. |
| **Excepciones** | • **EX-01 (Sesión incompatible activa o ficha no asignada — paso 2):** El sistema impide abrir la sesión y explica la razón.<br>• **EX-02 (Falta motivo o soporte en contingencia/cancelación — FA-01/FA-03):** El sistema rechaza la operación hasta completar los campos obligatorios. |
| **Postcondiciones** | La sesión queda cerrada con asistencias, ausencias y reportes consistentes, o cancelada sin generar ausencias y con soporte archivado. |
| **Requisitos relacionados** | `RF-SAB-018` a `023`, `034`, `036` a `039`, `044` a `046`, `055`, `063`, `071`, `078`, `093`; `RN-001`, `004`, `007`, `008`, `010`, `016`, `017`, `020`. |

---

## Plantilla 3 · `CU-25` Asignar y consultar horarios sin cruces

| Campo | Contenido |
|---|---|
| **ID y Nombre** | `CU-25` — Asignar y consultar horarios sin cruces |
| **Actor primario** | Superadmin |
| **Descripción breve** | Permite al superadministrador programar horarios académicos asignando ficha, instructor, ambiente, materia e intervalo, evitando automáticamente solapamientos, y consultar el calendario por filtros. |
| **Precondiciones** | 1. El superadministrador tiene cuenta activa y sesión iniciada.<br>2. Existen sedes, fichas, instructores, ambientes y jornadas activas en el catálogo institucional. |
| **Flujo principal** | 1. El superadministrador abre el módulo de horarios y elige registrar una nueva asignación.<br>2. El superadministrador selecciona la ficha, el instructor, el ambiente, la materia/competencia, el día y las horas de inicio y fin.<br>3. El sistema verifica que todas las referencias estén activas y que la hora de inicio sea anterior a la hora de fin.<br>4. El sistema comprueba que el intervalo no se cruce con ningún horario ya guardado para la misma ficha, el mismo instructor ni el mismo ambiente.<br>5. Al no existir conflictos, el sistema guarda el horario, registra la operación en auditoría y actualiza el calendario consultable por ficha, instructor o ambiente.<br>6. El superadministrador confirma la programación visible para instructores y aprendices de la ficha. |
| **Flujos alternos** | • **FA-01 (Consulta filtrada de calendario — paso 1):** El superadministrador aplica filtros por ficha, instructor o ambiente y el sistema muestra únicamente los bloques coincidentes. |
| **Excepciones** | • **EX-01 (Intervalo inválido o referencia inactiva — paso 3):** El sistema bloquea el guardado e indica exactamente el campo por corregir.<br>• **EX-02 (Cruce de horario detectado — paso 4):** El sistema impide guardar el horario y explica claramente cuál recurso presenta conflicto (ficha, instructor o ambiente) junto con el bloque solapado. |
| **Postcondiciones** | El horario queda registrado sin solapamientos y con traza en auditoría, o el intento conflictivo es rechazado manteniendo íntegra la programación existente. |
| **Requisitos relacionados** | `RF-SAB-066`, `067`, `085` a `088`; `RN-012`, `026`, `027`. |

---

## Plantilla 4 · `CU-30` Crear cuenta por rol con validación de ficha

| Campo | Contenido |
|---|---|
| **ID y Nombre** | `CU-30` — Crear cuenta por rol *(incluye `CU-03 Registrar aprendiz`)* |
| **Actor primario** | Aprendiz / Instructor / Superadmin *(según tipo de cuenta y autorización del servidor)* |
| **Descripción breve** | Permite crear una cuenta adaptando los campos al rol seleccionado, validando la ficha contra el catálogo institucional para aprendices y protegiendo la asignación de roles con privilegios. |
| **Precondiciones** | 1. El catálogo institucional cuenta con fichas activas registradas por el superadministrador.<br>2. El solicitante no tiene una sesión activa previa (si se autorregistra como aprendiz) o cuenta con autorización institucional del servidor para crear roles de personal. |
| **Flujo principal** | 1. El solicitante abre la pantalla de creación de cuenta y selecciona el rol correspondiente (`Aprendiz`, `Instructor` o `Superadmin`).<br>2. El sistema adapta el formulario al rol elegido: muestra el campo de número de ficha únicamente para `Aprendiz` y lo oculta para `Instructor` y `Superadmin`.<br>3. El solicitante diligencia sus datos básicos (nombre, documento/identificador, correo, contraseña y, si es aprendiz, el número de ficha) y envía el registro.<br>4. El sistema verifica que el correo y el documento no existan previamente en otra cuenta.<br>5. Si el rol es `Aprendiz`, el sistema valida que el número de ficha exista y esté activo en el catálogo institucional y vincula la cuenta con el identificador interno de esa ficha (sin crear fichas desde texto libre).<br>6. Si el rol solicitado es `Instructor` o `Superadmin`, el sistema verifica que la operación cuente con autorización institucional previa.<br>7. El sistema crea la cuenta, registra el evento relevante y muestra la confirmación de registro. |
| **Flujos alternos** | • **FA-01 (Alta de aprendiz por instructor líder — `RF-SAB-012`):** El instructor líder asignado a la ficha registra directamente al aprendiz dentro de su grupo; el sistema valida el liderazgo vigente antes de vincularlo. |
| **Excepciones** | • **EX-01 (Ficha inexistente o inactiva — paso 5):** El sistema impide el registro e indica que la ficha debe existir en el catálogo institucional.<br>• **EX-02 (Correo o documento duplicado — paso 4):** El sistema rechaza la creación e indica el campo duplicado.<br>• **EX-03 (Intento no autorizado de rol privilegiado — paso 6):** Elegir `Instructor` o `Superadmin` en pantalla sin autorización del servidor es rechazado automáticamente. |
| **Postcondiciones** | La cuenta queda registrada con rol verificado y, en el caso del aprendiz, vinculada al identificador interno de una ficha válida; o el registro es rechazado sin crear datos parciales. |
| **Requisitos relacionados** | `RF-SAB-008`, `012`, `013`, `095` a `097`; `RN-001`, `012`. |
