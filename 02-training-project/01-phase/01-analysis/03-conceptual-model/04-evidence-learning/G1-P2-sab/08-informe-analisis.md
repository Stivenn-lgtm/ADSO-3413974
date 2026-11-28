# Informe de Análisis del Modelo Conceptual — SAB (v2.3)

**Producto:** G1-P2 · **Proyecto:** Sistema de Asistencia Biométrica (SAB) · **Ficha:** `3413974` · **Base:** `SRS-SAB-001` v2.3

---

## 1. Resumen del Problema y Alcance Validado
En las sedes Comercio e Industria del SENA CIES en Neiva (y en instituciones educativas con dinámica similar), registrar la asistencia en planillas físicas o archivos sueltos consume tiempo de formación, dificulta consolidar retardos, excusas y novedades, y deja poca trazabilidad. **SAB** resuelve este problema mediante una aplicación web responsiva (`320 px` a escritorio, sobre HTTPS) centrada en tres roles reales: **Aprendiz**, **Instructor** y **Superadmin**.

El alcance analizado cubre los **7 módulos**, **100 requisitos funcionales (`RF-SAB-001..100`)**, **40 requisitos no funcionales (`RNF-SAB-001..040`)**, **29 reglas de negocio (`RN-001..029`)** y **30 casos de uso (`CU-01..30`)**. Quedan explícitamente fuera del alcance la geolocalización GPS, la vigilancia facial continua, las aplicaciones móviles nativas, el almacenamiento de imágenes de huellas y la integración oficial con SOFIA Plus.

---

## 2. Coherencia de los Artefactos Modelados
1. **Planeación y Casos de Uso (`G1-P1`):** Se justificó **Scrum** como metodología porque somos un equipo de 3 aprendices, el centro puede revisar avances cada dos semanas y el SRS mantiene parámetros por validar en piloto (código manual `60 s`, ventana de identidad `60 s`, proveedor facial y tolerancia de retardo). El diagrama UML de casos de uso refleja los 3 roles heredando de `Usuario`, 3 actores secundarios reales (`Servicio de Cotejo Facial`, `Autenticador WebAuthn`, `Servidor SMTP / Reloj NTP`) y relaciones `«include»` y `«extend»` sin ciclos.
2. **Dinámica de Procesos (`01a`, `01b` y `02`):** Los diagramas de actividades y las 4 plantillas extendidas detallan sin detalles técnicos los flujos críticos: (a) validación de QR (`15 s`) o código manual (`60 s`) antes de habilitar identidad facial/WebAuthn o alternativa supervisada, separando fallos técnicos (que no suman intento) de 3 fallos de identidad (que crean incidencia); (b) ciclo completo de sesión con contingencia manual y cancelación con soporte; (c) asignación de horarios con bloqueo automático de cruces por ficha, instructor o ambiente; y (d) registro de cuenta por rol validando la ficha contra el catálogo institucional.
3. **Estructura de Conceptos y Datos (`03` y `04`):** El modelo de dominio reúne **20 clases conceptuales** sin métodos ni llaves foráneas. El MER en notación pata de gallo consolida **21 entidades**, resolviendo la relación `N:M` entre fichas e instructores en `FICHA_INSTRUCTOR` y modelando `CODIGO_TEMPORAL` como entidad débil dependiente de `SESION`.
4. **Prototipo Inicial (`05`):** Las 4 pantallas SVG rotuladas por caso de uso retoman la estética limpia del proyecto y se alinean al mockup BioSENA descrito en v2.3: campo de ficha exclusivo para `Aprendiz`, cámara con marco guiado mostrando solo el apellido, aclaración honesta de WebAuthn y ruta visible a alternativa supervisada.

---

## 3. Resultado de la Verificación y Puntos Abiertos para Diseño (G2)
Al aplicar la lista de chequeo de `18` criterios (`06-lista-chequeo-verificacion.md`), se corrigieron `7` brechas heredadas de la versión anterior v1.1 (`07-registro-ajustes.md`), logrando **18/18 criterios cumplidos** en segunda pasada y **100/100 RF trazados** (`09-matriz-trazabilidad.md`).

Antes de pasar a producción quedan formalmente documentados los puntos que `SRS-SAB-001` v2.3 deja sujetos a aprobación institucional: selección definitiva de pila tecnológica y proveedor de comparación facial, umbrales de error facial (`RNF-SAB-033`), límites de retardo por sesión (`RN-024`) y tiempos oficiales de retención y supresión de datos (`RNF-SAB-021`). Con esta base coherente se avanza a la fase de diseño de la solución (**G2**).
