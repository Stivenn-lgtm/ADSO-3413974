# B3 · Propuesta Técnica Integral (Versión 1.0)
## Sistema de Asistencia Biométrica (SAB) · Variante B · Ficha 3413974

**Código:** `PT-SAB-2026-001` · **Versión:** `1.0` · **Fecha:** `2026-11-27`  
**Proponente (Autor):** `@Stivenn-lgtm` (ADSO — Ficha 3413974)  
**Cliente objetivo:** SENA — Centro de la Industria, la Empresa y los Servicios (CIES · Sedes Comercio e Industria de Neiva)

---

## 1. Resumen Ejecutivo
La presente propuesta técnica y económica ofrece el diseño, desarrollo, suministro de infraestructura biométrica, despliegue en nube, capacitación y soporte del **Sistema de Asistencia Biométrica (SAB)** bajo los parámetros de la **Variante B** (`120` usuarios totales, `30` usuarios concurrentes en pico, `2` sedes y disponibilidad objetivo del **`99,5 %` mensual**). SAB sustituye el llamado a lista manual por un registro digital web responsivo con **doble validación (huella digital + código QR rotativo cada 15 segundos)**, gestión de incidencias, contingencia manual auditada, excusas con soporte, exportación PDF/XLSX y cumplimiento integral de la Ley 1581 de 2012.

- **Duración total del proyecto:** `80` días hábiles (`16` semanas) con ruta crítica calculada.
- **Inversión total Año 1 (Precio de venta con IVA 19 % incluido):** **`$67.921.955 COP`**, respetando el tope presupuestal de **`$70.000.000 COP`** con una holgura de `$2.078.045 COP`.
- **Operación recurrente Años 2 y 3 (con IVA):** `$16.454.455 COP / año`.

---

## 2. Entendimiento de la Necesidad
En las sedes Comercio e Industria de Neiva del SENA CIES, la verificación de asistencia mediante planillas físicas o llamado a lista manual consume tiempo efectivo de formación en cada sesión, incrementa la carga administrativa del instructor, expone los registros a extravío o inconsistencias y dificulta la consolidación de novedades, excusas y estadísticas para coordinación académica (`SRS-SAB-001` v1.1, sección 1.1).

Se requiere una solución web centralizada y confiable que:
1. Valide la identidad presencial del aprendiz mediante **huella digital + QR temporal** (`RN-03`, `RN-04`) sin depender de geolocalización GPS.
2. Detecte anomalías tras **3 intentos fallidos** generando alertas al instructor (`RN-05`) e impida asistencias duplicadas (`RN-06`).
3. Mantenga la continuidad ante fallos de energía, red o lector mediante registro manual auditado o cancelación con soporte (`RN-07`, `RN-08`).
4. Proteja los datos biométricos sensibles con consentimiento previo y supresión verificable al egreso (`RN-11`, Ley 1581 de 2012).

---

## 3. Alcance (Inclusiones, Exclusiones y Supuestos)
### 3.1 Inclusiones
- Desarrollo completo de los **10 módulos** de `SRS-SAB-001` v1.1 (`RF-BIO-001` a `RF-BIO-054`, 14 tablas en 3FN, API REST `/api/v1` y SPA web responsiva para 4 roles: Aprendiz, Instructor líder, Coordinador y Administrador).
- Suministro e integración de **`4` lectores biométricos ópticos USB** (2 activos + 2 respaldo) y **`2` estaciones de trabajo** (1 por sede) configuradas con el Agente SDK local.
- Aprovisionamiento de nube en producción (`DigitalOcean` 4 vCPU / 8 GB RAM / 160 GB NVMe + backups diarios cifrados + TLS 1.3 + NTP).
- Ejecución de la suite de pruebas (`CP-01` a `CP-12`, prueba de carga a `30` concurrentes), `16` horas de capacitación presencial en las 2 sedes y `12` meses de soporte bajo ANS.

### 3.2 Exclusiones
- Integración directa con plataformas externas institucionales (Sofía Plus / Zajuna) en esta v1.0.
- Desarrollo de aplicación móvil nativa iOS/Android (se entrega SPA web responsiva), geolocalización GPS o reconocimiento facial productivo.
- Obras civiles, cableado estructurado, video beams y suministro de teléfonos móviles para aprendices (operación BYOD).

### 3.3 Supuestos
- TRM de referencia `$4.000 COP/USD`; conectividad a Internet y proyectores disponibles en las 2 sedes; aprobación oportuna de política interna de tratamiento biométrico (Ley 1581) en el Sprint 1; póliza institucional cubre hurto físico en aulas.

---

## 4. Solución y Arquitectura
SAB adopta una **arquitectura cliente-servidor en 3 capas + API REST modular** (sin saltos de capa) desarrollada en **Python 3.12 / FastAPI**, frontend **React 18 / TypeScript** y base de datos relacional **PostgreSQL 16** (14 tablas normalizadas en 3FN), incorporando los patrones GoF **Strategy** (verificación Huella+QR / contingencia manual; reportes PDF / XLSX) y **Facade** (`FachadaAsistenciaSAB`).

![Vista de despliegue ajustada de SAB](./03-diagrama-despliegue-propuesta.svg)

*Fuente editable reutilizada y ajustada desde G2-P1 A6:* [03-diagrama-despliegue-propuesta.drawio](./03-diagrama-despliegue-propuesta.drawio)

| Nodo de despliegue | Artefactos alojados | Protocolo / Puerto | Rubro presupuestal asociado (B2) |
|---|---|---|---|
| **Nodo Cliente (PC / Móvil)** | `WebAppSAB` SPA + cámara QR | `HTTPS / TLS 1.3 (443)` | Desarrollo WebAppSAB (móviles aprendices excluidos por BYOD) |
| **Nodo Estación Biométrica (×2 sedes)** | `Agente SDK Local` + Lector USB | `mTLS / HTTPS (8443)` | 4 lectores USB (`$1.920.000`) + 2 estaciones (`$5.200.000`) |
| **Nodo Servidor de Aplicación** | `Nginx TLS`, `API FastAPI`, cliente `NTP` | `443`, `8443`, `UDP 123`, `TLS 5432` | VPS DigitalOcean (`$3.072.000/año`) + Dominio/SLA (`$240.000/año`) |
| **Nodo Servidor de Datos (Red Privada)** | `PostgreSQL 16` + Storage cifrado + Backups | `TCP + TLS 5432` (solo interno) | Incluido en infraestructura cloud + soporte restauración mensual |

---

## 5. Especificaciones Técnicas
Las especificaciones detalladas, fichas técnicas neutras, marco legal, dimensionamiento de licencias y parámetros de capacidad se encuentran completamente documentados en el **Producto 1 (`G3-P1-sab/`)**:
- Formato de ficha técnica (14 campos): `../G3-P1-sab/01-formato-ficha-tecnica.md`
- 4 Fichas técnicas diligenciadas (`FT-SAB-SW-01`, `SW-02`, `HW-01`, `HW-02`): `../G3-P1-sab/02-fichas-tecnicas-diligenciadas.md`
- Referente técnico legal y estándares (5 normas vigentes): `../G3-P1-sab/03-referente-tecnico-normatividad.md`
- Dimensionamiento de licencias (8 componentes + 7 dependencias + licencia propia): `../G3-P1-sab/04-dimensionamiento-licencias.md`
- Condiciones técnicas Variante B (7 parámetros): `../G3-P1-sab/05-condiciones-tecnicas.md`

---

## 6. Metodología y Cronograma (EDT con 12 Tareas y Ruta Crítica Calculada)
Se ejecuta bajo **Scrum** en iteraciones quincenales con *Sprint Reviews* junto a la contraparte del SENA CIES. A continuación se detalla la **Estructura de Desglose de Trabajo (EDT — 12 tareas ≥ 10 exigidas)** con cálculo CPM (*Critical Path Method*: `ES`, `EF`, `LS`, `LF` y holgura `H = LS − ES`):

| ID | Tarea EDT | Duración (días hábiles) | Predecesoras | ES | EF | LS | LF | Holgura (`H`) | ¿Ruta crítica? | Hito / Entregable |
|---|---|---:|---|---:|---:|---:|---:|---:|---|---|
| **T01** | Acta de inicio, validación política Ley 1581 y arquitectura final | 5 | — | 0 | 5 | 0 | 5 | **0** | **Sí** | **H1:** Línea base aprobada |
| **T02** | Adquisición y recepción de 4 lectores biométricos y 2 estaciones | 12 | T01 | 5 | 17 | 13 | 25 | 8 | No | Hardware recibido en sedes |
| **T03** | Aprovisionamiento nube DigitalOcean, TLS 1.3, NTP y BD PostgreSQL 16 | 6 | T01 | 5 | 11 | 19 | 25 | 14 | No | Ambiente cloud listo |
| **T04** | Desarrollo módulo Autenticación RBAC, Argon2id y gestión institucional | 10 | T01 | 5 | 15 | 5 | 15 | **0** | **Sí** | Sprint 1: Auth + Sedes/Fichas |
| **T05** | Desarrollo módulo Aprendices, consentimiento Ley 1581 y sesiones/QR 15 s | 10 | T04 | 15 | 25 | 15 | 25 | **0** | **Sí** | **H2:** Sesiones y QR rotativo |
| **T06** | Integración Agente SDK biométrico y flujo doble validación Huella+QR | 15 | T02, T03, T05 | 25 | 40 | 25 | 40 | **0** | **Sí** | **H3:** Piloto biométrico+QR |
| **T07** | Desarrollo módulo Incidencias (3 fallos) y Contingencia manual/cancelación | 10 | T06 | 40 | 50 | 40 | 50 | **0** | **Sí** | Contingencia auditable |
| **T08** | Desarrollo módulo Excusas con soportes y validación MIME/tamaño | 8 | T05 | 25 | 33 | 42 | 50 | 17 | No | Bandeja de excusas |
| **T09** | Desarrollo módulo Reportes PDF/XLSX, supervisión y baja biométrica | 10 | T07, T08 | 50 | 60 | 50 | 60 | **0** | **Sí** | **H4:** Sistema integrado |
| **T10** | Pruebas integrales (`CP-01..12`), seguridad RBAC y carga 30 concurrentes | 10 | T09 | 60 | 70 | 60 | 70 | **0** | **Sí** | Informe QA aprobado |
| **T11** | Despliegue en producción (2 sedes), configuración respaldos y manuales | 5 | T10 | 70 | 75 | 70 | 75 | **0** | **Sí** | **H5:** Go-Live sedes Neiva |
| **T12** | Capacitación presencial (16 h en 2 sedes) y acta de aceptación final | 5 | T11 | 75 | 80 | 75 | 80 | **0** | **Sí** | **H6:** Cierre y paso a ANS |

- **Ruta Crítica calculada:** **`T01 → T04 → T05 → T06 → T07 → T09 → T10 → T11 → T12`** = **`80` días hábiles (`16` semanas)** con holgura `0`.

---

## 7. Equipo y Roles
| Rol | Dedicación | Responsabilidad principal |
|---|---|---|
| **Líder Técnico / Arquitecto Backend** (`@Stivenn-lgtm`) | Tiempo completo (16 sem) | Arquitectura 3 capas, API FastAPI, PostgreSQL 16, integración SDK biométrico y seguridad. |
| **Desarrollador Frontend & UX** | Tiempo completo (14 sem) | Interfaz responsiva `WebAppSAB`, lector QR móvil, accesibilidad WCAG 2.2 y tableros por rol. |
| **Ingeniero QA, Despliegue y Documentación** | Medio tiempo / QA final | Suite `pytest`, pruebas de carga 30 concurrentes, Docker/TLS, respaldos, capacitación y manuales. |

---

## 8. Costos y Presupuesto
El desglose completo con fórmulas vivas se entrega en [02-presupuesto-software-hardware.xlsx](./02-presupuesto-software-hardware.xlsx) y [02-resumen-presupuesto.md](./02-resumen-presupuesto.md):
- **Subtotal costos directos + indirectos Año 1:** `$46.768.000 COP` (Software/servicios `$37.488.000` + Hardware `$7.120.000` + Indirectos `$2.160.000`).
- **Reserva de contingencia (Σ riesgos cubiertos R1..R5 = `7,40 %`):** `$3.460.000 COP`.
- **Costo total con contingencia (sin IVA):** `$50.228.000 COP`.
- **Precio de venta antes de IVA (margen `12 %` sobre el precio = `Costo / (1 - 0,12)`):** `$57.077.273 COP`.
- **IVA (`19 %`):** `$10.844.682 COP`.
- **Precio Final de Venta Año 1 (IVA incluido):** **`$67.921.955 COP`** (dentro del tope de `$70.000.000 COP`).
- **Renovación anual operación + soporte + nube (Años 2 y 3, con IVA):** `$16.454.455 COP / año`.

---

## 9. Matriz de Riesgos (6 Riesgos · Anexo B)
| N.º | Riesgo | Causa | Prob. | Impacto (COP) | Valor esperado (COP) | ¿Reserva? | Respuesta | Responsable |
|---|---|---|---:|---:|---:|---|---|---|
| `R1` | Retraso o incompatibilidad de SDK del lector biométrico | Controladores USB en estaciones de aula | 25 % | `$4.000.000` | `$1.000.000` | Sí | Mitigar (prueba piloto temprana) | Líder Técnico |
| `R2` | Falla de conectividad o energía en sedes Neiva | Cortes locales durante clases | 30 % | `$2.000.000` | `$600.000` | Sí | Mitigar (contingencia manual digital) | Infraestructura |
| `R3` | Alza de TRM sobre `$4.000 COP/USD` | Volatilidad cambiaria en nube y SaaS | 35 % | `$1.600.000` | `$560.000` | Sí | Aceptar con reserva cambiaria | Gerente Proyecto |
| `R4` | Ajustes por revisión legal de política Ley 1581 | Observaciones jurídicas sobre biometría | 20 % | `$3.500.000` | `$700.000` | Sí | Mitigar (validación en T01) | Analista / Cliente |
| `R5` | Degradación con 30 concurrentes en pico 07:00 | Escaneo simultáneo con QR de 15 s | 25 % | `$2.400.000` | `$600.000` | Sí | Mitigar (índices BD + pruebas carga) | QA / Backend |
| `R6` | Daño físico o hurto de lector/estación en aula | Exposición en ambientes compartidos | 10 % | `$3.200.000` | `$320.000` | No | Transferir (póliza institucional) | Administración SENA |
| | **TOTAL RESERVA DE CONTINGENCIA (R1..R5)** | | | | **`$3.460.000`** | *(7,40 % subtotal)* | | |

---

## 10. Garantías y Soporte
- **Garantía de software:** `6` meses sin costo adicional por defectos funcionales o de seguridad atribuibles al desarrollo, contados desde el acta de aceptación (`H6`).
- **Garantía de hardware:** `12` meses sobre lectores biométricos y estaciones de trabajo con reposición en ≤ `5` días hábiles.
- **Soporte técnico y ANS:** Cobertura incluida por `12` meses en Año 1 (renovación opcional Años 2–3), con tiempos de respuesta y métricas formales definidas en [06-contrato-tdr-y-ans.md](./06-contrato-tdr-y-ans.md).

---

## 11. Condiciones Comerciales y de Propiedad Intelectual
- **Forma e hitos de pago (sobre `$67.921.955 COP` IVA incluido):**
  - `30 %` (`$20.376.587`) a la firma del contrato y aprobación de `H1` (cubre compra inmediata de hardware y arranque).
  - `30 %` (`$20.376.587`) contra aprobación del piloto biométrico + QR (`H3`, semana 8).
  - `25 %` (`$16.980.489`) contra entrega del sistema integrado y pruebas QA (`H4`–`H5`, semana 15).
  - `15 %` (`$10.188.292`) contra capacitación en 2 sedes y acta de aceptación final (`H6`, semana 16).
- **Propiedad intelectual (Ley 23 de 1982 y Decisión Andina 351 de 1993):** Al completarse los pagos pactados, los **derechos patrimoniales** del código fuente a la medida y documentación de SAB se ceden por escrito al contratante; los autores conservan sus **derechos morales** irrenunciables. Las dependencias open source se rigen por sus licencias permisivas (`THIRD_PARTY_NOTICES.md`).
- **Confidencialidad y Ley 1581 de 2012:** Acuerdo bilateral de confidencialidad y contrato de transmisión de datos como encargado con el proveedor de nube; eliminación verificable de plantillas biométricas al egreso.

---

## 12. Vigencia de la Oferta y Anexos
- **Vigencia de la propuesta:** `30` días calendario contados desde el `2026-11-27` (válida hasta el `2026-12-27`), sujeta a variación de TRM superior al `±5 %`.
- **Anexos que integran esta propuesta:**
  - Anexo 1: Especificaciones técnicas, fichas, referentes y licencias (`../G3-P1-sab/`)
  - Anexo 2: Análisis comparativo de proveedores (`01-analisis-comparativo-proveedores.md`)
  - Anexo 3: Presupuesto formulado, riesgos y TCO (`02-presupuesto-software-hardware.xlsx`)
  - Anexo 4: Presentación de negociación (`04-presentacion-contraparte.md`)
  - Anexo 5: Acta de validación (`05-acta-validacion-contraparte.md`)
  - Anexo 6: Checklist de contrato, matriz TdR y ANS (`06-contrato-tdr-y-ans.md`)
  - Anexo 7: Propuesta ajustada v1.1 con control de cambios (`07-propuesta-ajustada-v1.1.md`)
