# Caracterización del Proyecto y Selección de Metodología — SAB (v2.3)

**Producto:** G1-P1 · **Proyecto:** Sistema de Asistencia Biométrica (SAB) · **Base:** `SRS-SAB-001` v2.3 (`2026-11-27`)

---

## 1. Caracterización de la Solución de Software

Antes de elegir una metodología de trabajo, caracterizamos el proyecto SAB a partir de cuatro aspectos reales tomados del documento `SRS-SAB-001` v2.3:

| Aspecto | Situación real del proyecto SAB | Implicación para el análisis y el desarrollo |
|---|---|---|
| **1. Tipo y alcance del proyecto** | Aplicación web responsiva (desde `320 px` hasta computador) pensada inicialmente para las sedes Comercio e Industria del SENA CIES en Neiva, y adaptable a otras sedes o colegios. Cubre **7 módulos** (`100 RF`, `40 RNF`, `29 RN`, `30 CU`): acceso por rol, asistencia con QR/código manual + verificación facial o WebAuthn, consultas del aprendiz, sesiones del instructor, seguimiento académico (incidencias, excusas, reportes PDF/XLSX), administración (sedes, fichas, ambientes, instructores, horarios sin cruces) y control institucional (novedades y auditoría). | No es un sistema pequeño ni aislado: tiene reglas estrictas de integridad y privacidad (Ley 1581 de 2012), pero el valor principal se valida primero en los flujos de asistencia y horarios. Conviene entregar por incrementos probables. |
| **2. Tamaño y experiencia del equipo** | Equipo formativo de **3 aprendices** de ADSO (Ficha `3413974`) con dedicación académica compartida entre formación y proyecto. | No es viable sostener procesos pesados con decenas de documentos por fase ni roles administrativos duplicados; se necesita un marco liviano con responsabilidades claras. |
| **3. Estabilidad de los requisitos** | El núcleo del problema está definido en `SRS-SAB-001` v2.3, pero el mismo documento deja **varios parámetros y decisiones sujetos a validación piloto**: duración del código manual (`60 s`), ventana de identidad (`60 s`), proveedor definitivo de comparación facial, umbrales de retardo (`RN-024`), tiempos de retención biométrica y aprobación tecnológica final. | Una metodología rígida que congele todo antes de validar el piloto obligaría a retrabajos costosos cuando el centro de formación ajuste esos parámetros. |
| **4. Disponibilidad del cliente y usuarios** | Los usuarios finales (instructores, aprendices y superadministrador del SENA CIES) están disponibles en sesiones periódicas para revisar pantallas, mockups y avances de piloto, pero **no** pueden sentarse tiempo completo todos los días con el equipo de desarrollo. | Permite revisiones quincenales con demostraciones funcionales, pero descarta metodologías que dependan de tener al cliente presente de forma permanente en el puesto de trabajo. |

---

## 2. Comparación de Metodologías Candidatas

| Metodología | Cómo funciona | Qué encaja con SAB | Qué no encaja con SAB |
|---|---|---|---|
| **Cascada (Waterfall)** | Fases secuenciales cerradas (análisis → diseño → construcción → pruebas) con entrega al final. | Ofrece orden documental claro cuando el alcance está 100 % cerrado. | Inadecuada para SAB porque hay parámetros por ajustar en piloto (códigos temporales, cámara guiada, servicio facial) y los usuarios no verían una versión funcional hasta el final. |
| **RUP (Proceso Unificado Racional)** | Iterativo por 4 fases (*Inicio, Elaboración, Construcción, Transición*), dirigido por arquitectura y riesgos, con documentación formal por hito. | Encaja bien con el modelado UML y el control temprano de riesgos técnicos (seguridad, WebAuthn, cruces de horario). | Su carga documental y cantidad de roles formales es excesiva para un equipo de 3 aprendices en ambiente formativo. |
| **XP (Programación Extrema)** | Iteraciones muy cortas con prácticas técnicas intensivas (programación en parejas permanente, pruebas continuas y cliente en el sitio todos los días). | Las pruebas continuas y la integración frecuente son útiles para evitar errores en reglas críticas (`RNF-SAB-018`, `RNF-SAB-039`). | Exige presencia diaria del cliente junto al equipo, lo cual no es realista con instructores y administración del SENA CIES. |
| **Scrum** | Marco ágil basado en *Sprints* cortos (2 semanas), *Product Backlog* priorizado por valor, entregas incrementales probables y reuniones de revisión (*Sprint Review*) y mejora (*Retrospective*). | Se adapta a un equipo de 3 personas, permite priorizar primero los requisitos `Alta / Must` (`RF-SAB-001` a `094`), validar el piloto con instructores cada dos semanas y absorber ajustes de parámetros sin romper el plan. | Por sí solo no define prácticas técnicas de modelado UML ni pruebas automatizadas; por eso se complementa con artefactos UML del análisis y pruebas unitarias/carga del SRS. |

---

## 3. Decisión Metodológica Justificada

Se selecciona **Scrum** como metodología principal para planear y conducir el análisis y desarrollo de **SAB**, complementado con modelado UML ligero y criterios de aceptación verificables por historia/requisito:

1. **Coherencia con el equipo:** Un equipo de 3 personas puede operar con fluidez en *Sprints* quincenales sin burocracia excesiva.
2. **Validación progresiva de incertidumbre:** Permite validar temprano con el centro los puntos abiertos del `SRS-SAB-001` v2.3 (flujo de registro por rol, cámara con encuadre y solo apellido, WebAuthn vs. alternativa supervisada y detección de cruces de horario).
3. **Protección del alcance en curso:** Cualquier ajuste nuevo que surja durante una revisión se registra en el *Product Backlog* y se prioriza para el siguiente *Sprint*, evitando desorden en las tareas comprometidas.
4. **Coincidencia con la disponibilidad del cliente:** Las *Sprint Reviews* cada dos semanas se ajustan al tiempo real de instructores y responsables del SENA CIES.
