# Informe de Análisis del Modelo Conceptual (Anexo E)
## Sistema de Asistencia Biométrica (SAB) · Guía 1 · Ficha 3413974

**Autor:** `@Stivenn-lgtm`  
**Fecha:** 2026-11-27  
**Documento base:** `SRS-SAB-001` (v1.1, 26 de octubre de 2026)  
**Metodología de análisis seleccionada:** Scrum (ver justificación en `G1-P1-sab/01-caracterizacion-y-metodologia.md`)

---

## 1. Interpretación de Requisitos (Funcionales y No Funcionales)

El **Sistema de Asistencia Biométrica (SAB)** responde a la necesidad del SENA (Centro de la Industria, la Empresa y los Servicios — sedes Comercio e Industria de Neiva) de sustituir el llamado a lista manual y las planillas en papel por una solución web responsiva con **doble verificación operativa (huella digital + código QR rotativo)**, mecanismos formales de contingencia y cumplimiento de protección de datos personales (Ley 1581 de 2012).

Al interpretar `SRS-SAB-001` v1.1 se clasificaron e incorporaron al modelo conceptual:

- **54 Requisitos Funcionales (`RF-BIO-001` a `RF-BIO-054`)** distribuidos en 10 módulos funcionales: autenticación y RBAC (`001–005`), administración institucional de sedes, fichas y líderes (`006–011`), gestión y enrolamiento de aprendices (`012–017`), apertura, rotación de QR y cierre de sesiones (`018–023`), verificación biométrica y lectura QR con límite de 3 intentos y unicidad (`024–030`), gestión de incidencias (`031–035`), contingencia manual y cancelación con soporte (`036–039`), radicación y recepción de excusas (`040–043`), reportes PDF/XLSX y supervisión por alcance (`044–049`) y auditoría inmutable con baja biométrica al egreso (`050–054`). Todos fueron cubiertos al **100 %** en 15 casos de uso orientados a objetivos reales de 4 actores primarios (`Aprendiz`, `Instructor líder`, `Coordinador`, `Administrador`) y 1 actor secundario (`Servicio biométrico`).
- **24 Requisitos No Funcionales (`RNF-BIO-001` a `RNF-BIO-024`)**, diferenciados expresamente de los requisitos funcionales para no contaminar el modelado de casos de uso:
  - *Seguridad (`001–006`):* validación RBAC en servidor, HTTPS obligatorio, hash robusto con sal en contraseñas, minimización y cifrado de plantillas biométricas, bitácora protegida contra alteración y validación estricta de adjuntos.
  - *Rendimiento y disponibilidad (`007–011`):* p95 ≤ 3 s en consultas simples, 100 usuarios concurrentes en piloto, disponibilidad mensual ≥ 99 %, respaldos con restauración probada y reloj sincronizado del servidor para caducidad de QR.
  - *Usabilidad y accesibilidad (`012–015`):* diseño responsivo escritorio/móvil, mensajes genéricos útiles, contraste y navegación por teclado, mínima fricción.
  - *Mantenibilidad y privacidad (`016–024`):* modularidad por dominios, observabilidad sin datos sensibles, pruebas automatizadas de reglas críticas, parámetros operativos externos configurables, consentimiento Ley 1581, supresión biométrica verificable y certificación previa del lector/SDK.
- **12 Reglas de Negocio (`RN-01` a `RN-12`)**, reflejadas directamente en las guardas de los diagramas de actividades, en las excepciones de las plantillas extendidas y en las restricciones del MER (en especial `RN-03` doble factor, `RN-04` rotación 15 s / ventana 10 s, `RN-05` máximo 3 intentos → incidencia, `RN-06` unicidad sesión-aprendiz y `RN-11` baja biométrica al egreso).

---

## 2. Catálogo de Modelos y Artefactos Elaborados

| Artefacto | Archivo editable / documento | Imagen / vista | Cobertura verificada |
|---|---|---|---|
| Plan de análisis y metodología | [../G1-P1-sab/01-caracterizacion-y-metodologia.md](../G1-P1-sab/01-caracterizacion-y-metodologia.md) y [02-plan-actividades-analisis.md](../G1-P1-sab/02-plan-actividades-analisis.md) | N/A | 4 aspectos, 4 metodologías, 8 actividades Scrum |
| Diagrama de Casos de Uso | [../G1-P1-sab/04-diagrama-casos-de-uso.drawio](../G1-P1-sab/04-diagrama-casos-de-uso.drawio) | [04-diagrama-casos-de-uso.svg](../G1-P1-sab/04-diagrama-casos-de-uso.svg) | 15 CU, 4 actores primarios, 1 secundario, 2 `«include»`, 2 `«extend»`, generalización |
| Diagramas de Actividades | [01a-actividad-registrar-asistencia.drawio](./01a-actividad-registrar-asistencia.drawio) · [01b-actividad-sesion-y-contingencia.drawio](./01b-actividad-sesion-y-contingencia.drawio) | [01a (.svg)](./01a-actividad-registrar-asistencia.svg) · [01b (.svg)](./01b-actividad-sesion-y-contingencia.svg) | 2 flujos críticos con calles, guardas completas y barras `«fork»`/`«join»` |
| Plantillas Extendidas de CU | [02-plantillas-casos-uso.md](./02-plantillas-casos-uso.md) | N/A | 4 plantillas (`CU-06`, `CU-07`, `CU-11`, `CU-13`), 7–8 pasos, sin detalles técnicos |
| Modelo de Dominio | [03-modelo-dominio.drawio](./03-modelo-dominio.drawio) · [detalle](./03-modelo-dominio-detalle.md) | [03-modelo-dominio.svg](./03-modelo-dominio.svg) | 14 clases conceptuales sin métodos ni FK, generalización `Usuario`, clase asociación `AsignacionLiderazgo` |
| Modelo Entidad-Relación (MER) | [04-modelo-entidad-relacion.drawio](./04-modelo-entidad-relacion.drawio) · [detalle](./04-modelo-entidad-relacion-detalle.md) | [04-modelo-entidad-relacion.svg](./04-modelo-entidad-relacion.svg) | 13 entidades en pata de gallo, N:M resuelta (`FICHA_INSTRUCTOR`), entidad débil (`TOKEN_QR`) |
| Prototipo Inicial (Mockup) | [05-prototipo-inicial/README-prototipo.md](./05-prototipo-inicial/README-prototipo.md) | [P1](./05-prototipo-inicial/pantalla-01-cu06-abrir-sesion-qr.svg) · [P2](./05-prototipo-inicial/pantalla-02-cu07-asistencia-huella-qr.svg) · [P3](./05-prototipo-inicial/pantalla-03-cu11-contingencia-incidencias.svg) · [P4](./05-prototipo-inicial/pantalla-04-cu13-excusas-y-soportes.svg) | 4 pantallas adaptadas desde S17, rotuladas por CU, sin GPS |
| Matriz de Trazabilidad | [09-matriz-trazabilidad.md](./09-matriz-trazabilidad.md) | N/A | 54/54 RF trazados extremo a extremo (100 %) |

---

## 3. Resultados de la Verificación (Lista de Chequeo)

Se construyó y aplicó una lista de chequeo de **18 criterios verificables** ([06-lista-chequeo-verificacion.md](./06-lista-chequeo-verificacion.md)), incluyendo **5 criterios de cobertura y trazabilidad**:

- **Primera verificación:** Cumplieron **12 de 18 criterios (66,7 %)**. No cumplieron 6 criterios (`#4, #6, #9, #11, #13, #15`), evidenciando brechas concretas de trazabilidad de ramas, dirección de flechas UML, filtración de lenguaje técnico en análisis, ausencia de histórico de liderazgo en dominio, clasificación de entidad débil en el MER y desalineación de los mockups de semana 17 con el alcance sin GPS del SRS v1.1.
- **Segunda verificación (post-ajustes):** Tras corregir los 6 hallazgos, se reevaluaron todos los criterios afectados logrando **18 de 18 criterios en estado «Sí» (100 %)**.

---

## 4. Síntesis de Ajustes Realizados y Conclusión

Los seis ajustes documentados con antes y después en [07-registro-ajustes.md](./07-registro-ajustes.md) elevaron la consistencia interna de toda la fase de análisis:
1. Se cerró la brecha entre `01a` y `CU-07` agregando la decisión de duplicidad (`RN-06`).
2. Se corrigió la dirección de `«extend»` (`CU-10 → CU-07` y `CU-11 → CU-06`) con puntos de extensión explícitos.
3. Se depuraron términos de implementación (FastAPI, JWT, llaves foráneas) de las plantillas y del modelo de dominio.
4. Se modeló `AsignacionLiderazgo` como clase de asociación para soportar la reasignación histórica de líderes (`RN-02`).
5. Se reclasificó `TOKEN_QR` como entidad débil de `SESION` en el MER.
6. Se adaptaron los mockups de semana 17 eliminando el mapa GPS y rotulando cada pantalla con su caso de uso.

**Conclusión:** El modelo conceptual de **SAB** queda verificado, consistente y con trazabilidad del **100 %** sobre los 54 requisitos funcionales del SRS, constituyendo una línea base sólida para la fase de diseño de la solución (**Guía 2**) y la propuesta técnica (**Guía 3**).


---

## 5. Contraste con el Prototipo Web Vivo del Equipo (`SAB 2.3`)
Durante la verificación final se inspeccionó el prototipo web demostrativo del equipo (`SAB 2.3`, alojado en Wix Headless sin backend conectado), confirmando plena coincidencia en los parámetros clave (`RN-04` rotación QR 15 s y ventana 10 s, `RN-05` límite de 3 intentos → estado *Sospechoso*, ausencia de GPS). Se documenta como brecha controlada (Riesgo `R-08` del SRS) que dicha demo utiliza validación facial por cámara frontal únicamente como simulación visual, mientras la línea base oficial aprobada en `SRS-SAB-001` v1.1 y modelada en esta guía permanece en **Huella digital + QR** con los 4 roles institucionales, contingencia manual, exportación PDF/XLSX y baja biométrica al egreso.
