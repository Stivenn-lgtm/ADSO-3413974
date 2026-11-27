# Caracterización de la Solución y Selección de Metodología
## Producto G1-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Proyecto:** Sistema de Asistencia Biométrica (SAB) — Ficha 3413974 (SENA CIES)  
**Fuente de verdad:** `SRS-SAB-001` (v1.1, 26/10/2026)

---

## 1. Caracterización de la Solución de Software

A partir del análisis del documento `SRS-SAB-001` v1.1 y de los avances previos en el fork (`03-execute/16-week` y `17-week`), el proyecto **SAB** se caracteriza en los cuatro aspectos clave exigidos por la guía:

| Aspecto | Caracterización específica del proyecto SAB | Implicación para la metodología |
|---|---|---|
| **1. Tipo de proyecto** | Aplicación web responsiva cliente-servidor (escritorio y móvil) orientada a la gestión institucional de asistencia educativa en el SENA (sedes Comercio e Industria de Neiva), con control de acceso RBAC (4 roles), doble validación **huella digital + código QR rotativo**, contingencia manual, excusas, reportes PDF/XLSX, auditoría y protección de datos biométricos sensibles (Ley 1581 de 2012). | Requiere trazabilidad documental mínima y mitigación temprana de riesgos técnicos (integración con lector/SDK biométrico y sincronización del QR), sin burocracia excesiva. |
| **2. Tamaño del equipo** | Equipo pequeño de **3 aprendices** de ADSO (Ficha 3413974) durante la fase de levantamiento del SRS, con ejecución individual en los artefactos de análisis y diseño de esta competencia. | No se adapta a metodologías pesadas con docenas de roles formales; exige roles ligeros, coordinación directa y ciclos cortos. |
| **3. Estabilidad de los requisitos** | **Estabilidad media / evolutiva.** Aunque existen 54 requisitos funcionales (`RF-BIO-001` a `054`) y 24 no funcionales (`RNF-BIO-001` a `024`), el SRS está en estado *Borrador técnico para validación* con parámetros preliminares por ajustar en campo: rotación de QR (15 s), ventana de escaneo (10 s), límite de intentos (3), modelo de lector biométrico por certificar y validación de política institucional de datos (Anexo A del SRS). | Se necesita un enfoque iterativo e incremental que permita ajustar parámetros y pantallas a partir de pruebas piloto sin paralizar el proyecto. |
| **4. Disponibilidad del cliente** | **Disponibilidad periódica y directa (media-alta).** Los usuarios expertos (instructor líder de ficha, coordinación académica y aprendices) pertenecen al mismo centro de formación (CIES Neiva), lo que permite revisiones planificadas al cierre de cada iteración, aunque no dedicación de tiempo completo junto al desarrollador. | Se requieren demostraciones frecuentes al final de ciclos cortos (cada 1 o 2 semanas), no presencia permanente en el puesto de programación. |

---

## 2. Comparación de Metodologías de Desarrollo

Se comparan las cuatro metodologías de referencia de la guía (**RUP**, **Scrum**, **XP** y **RAD**) utilizando **cuatro criterios tomados directamente de la caracterización de SAB**:

| Criterio (derivado de la caracterización) | RUP (Proceso Unificado) | Scrum | XP (Programación Extrema) | RAD (Desarrollo Rápido) |
|---|---|---|---|---|
| **Adecuación a equipo pequeño (3 personas / trabajo individual en análisis)** | **Baja.** Exige múltiples roles formales y abundantes artefactos por fase que sobrecargan a un equipo de 3 aprendices. | **Alta.** Funciona de forma óptima en equipos pequeños (3 a 9 personas) con roles claros y ligeros (Product Owner, Scrum Master, Developers). | **Media-Alta.** Orientado a equipos pequeños, pero prácticas como programación en pareja obligatoria son inviables cuando hay entregas individuales o 3 integrantes. | **Media.** Funciona bien en equipos pequeños enfocados en prototipos rápidos, pero exige perfiles senior muy especializados para evitar deuda técnica. |
| **Manejo de requisitos evolutivos y parámetros por validar (QR 15 s / 10 s / SDK huella)** | **Media.** Es iterativo, pero su gestión formal de cambios y líneas base vuelve lentos los ajustes frecuentes de parámetros piloto. | **Alta.** El *Product Backlog* priorizado permite ajustar parámetros (QR, intentos, reglas de contingencia) entre sprints sin rehacer toda la documentación. | **Alta.** Acepta cambios continuos, pero ofrece poca estructura para documentar requisitos institucionales y cumplimiento legal (Ley 1581). | **Media.** Excelente para validar pantallas rápido, pero tiende a descuidar requisitos no funcionales complejos (seguridad biométrica, auditoría, RBAC). |
| **Ajuste a disponibilidad periódica del cliente (instructores y coordinación SENA)** | **Media.** Las validaciones se concentran en hitos largos entre fases (Inicio, Elaboración, Construcción, Transición). | **Alta.** Las *Sprint Reviews* cada 1–2 semanas encajan exactamente con la disponibilidad periódica de instructores y coordinación del CIES. | **Baja.** Exige un *cliente in situ* disponible a tiempo completo con el equipo de desarrollo, condición que el SENA no cumple. | **Media-Baja.** Exige talleres intensivos continuos (JAD) con usuarios clave durante periodos concentrados. |
| **Soporte a riesgos técnicos y cumplimiento normativo (biometría, auditoría, Ley 1581)** | **Alta.** Orientado a arquitectura y reducción temprana de riesgos, con fuerte documentación verificable. | **Alta (con Definición de Terminado).** Permite priorizar spikes técnicos de biometría/QR en el primer sprint e incorporar criterios de seguridad y auditoría en la *Definition of Done*. | **Media.** Fuerte en pruebas automatizadas (`RNF-BIO-018`), pero débil en trazabilidad documental exigida en proyectos institucionales SENA. | **Baja.** Prioriza velocidad de interfaz sobre controles formales de seguridad, trazabilidad y privacidad biométrica. |

---

## 3. Metodología Seleccionada y Justificación

### Metodología seleccionada: **Scrum**

**Justificación alineada con las características de SAB:**
1. **Coherencia con el tamaño del equipo (3 integrantes / entregas individuales):** Scrum elimina la sobrecarga burocrática de RUP y no impone programación en pareja permanente como XP, permitiendo gestionar los 10 módulos del SRS mediante un *Product Backlog* claro y trazable.
2. **Respuesta a requisitos con parámetros preliminares (`Anexo A` del SRS):** Los valores de rotación del QR (15 s), ventana de lectura (10 s), 3 intentos máximos y compatibilidad del lector biométrico pueden validarse de manera incremental en cada *Sprint*, ajustando los criterios de aceptación sin desestabilizar los módulos ya modelados.
3. **Alineación con la disponibilidad real del cliente SENA:** Las ceremonias de *Sprint Review* permiten presentar avances verificables (casos de uso, prototipos de pantallas y modelos de datos) al instructor líder y a coordinación académica en sesiones acotadas, sin requerir un cliente de tiempo completo como XP.
4. **Control de riesgos y trazabilidad sin perder agilidad:** Mediante la priorización del backlog (módulos críticos primero: autenticación RBAC, sesiones/QR y doble validación huella-QR) y una *Definición de Terminado (DoD)* que exige trazabilidad a requisitos y listas de chequeo de seguridad/privacidad (Ley 1581), Scrum equilibra agilidad con el rigor documental exigido en el SENA.

> **Nota sobre reutilización de prácticas complementarias:** No se declara metodología híbrida; se adopta **Scrum** como metodología única, incorporando dentro de la *Definición de Terminado* el estándar UML 2.5.1 y listas de chequeo exigidos por la fase de análisis del programa ADSO.
