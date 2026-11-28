# B3 · Propuesta Técnica Integral (Versión 1.0) — SAB (v2.3)
## Sistema de Asistencia Biométrica (SAB) · Variante B · Ficha 3413974

**Código:** `PT-SAB-2026-001` · **Versión:** `1.0` · **Fecha:** `2026-11-27`  
**Proponente (Autor):** `@Stivenn-lgtm` (ADSO — Ficha `3413974`)  
**Cliente objetivo:** SENA — Centro de la Industria, la Empresa y los Servicios (CIES · Sedes Comercio e Industria de Neiva)

---

## 1. Resumen Ejecutivo
Esta propuesta técnica y económica presenta el diseño, desarrollo, despliegue reproducible, suministro de equipamiento de aula, capacitación y soporte del **Sistema de Asistencia Biométrica (SAB)** alineado con `SRS-SAB-001` v2.3 y los parámetros de la **Variante B** (`120` usuarios totales, `30` usuarios concurrentes pico, `2` sedes Neiva y disponibilidad objetivo **`99,5 %` mensual**). SAB digitaliza la toma de asistencia mediante **código QR rotativo (15 s) o código manual temporal (60 s)** seguido de verificación de identidad con **cámara guiada (solo apellido) o WebAuthn**, ofreciendo siempre una **alternativa supervisada sin biometría**, e integrando planificación de horarios sin cruces, gestión de excusas, incidencias, novedades institucionales, reportes PDF/XLSX y auditoría.

- **Duración total:** `80` días hábiles (`16` semanas) con ruta crítica CPM calculada.
- **Precio final de venta Año 1 v1.0 (IVA `19 %` incluido):** **`$67.602.578 COP`**, cumpliendo el tope Variante B de **`$70.000.000 COP`** con una holgura de `$2.397.422 COP`.
- **Operación recurrente Años 2 y 3 (IVA incluido):** `$17.040.800 COP / año`.

---

## 2. Entendimiento de la Necesidad
En las sedes Comercio e Industria del SENA CIES en Neiva, tomar asistencia llamando a lista o usando planillas sueltas consume tiempo efectivo de formación, favorece errores de digitación y dificulta consultar horarios, retardos, excusas y novedades (`SRS-SAB-001` v2.3, Sec. 2.1). El centro necesita una solución web accesible desde móvil o computador que:
1. Valide primero un código temporal de sesión (QR 15 s o código manual 60 s) y luego la identidad (`RN-003`), con alternativa supervisada para quien no tenga dispositivo compatible o no autorice biometría (`RN-015`).
2. Evite duplicados (`RN-006`, `RNF-SAB-025`), distinga errores técnicos de fallos de identidad (`RN-005`) y determine puntualidad con la hora oficial del servidor (`RN-013`).
3. Centralice catálogos académicos y bloquee automáticamente cruces de horario por ficha, instructor o ambiente (`RN-027`).
4. Proteja los datos personales bajo Ley 1581 de 2012, sin almacenar imágenes de huellas ni imágenes faciales en bitácoras (`RN-022`).

---

## 3. Alcance (Inclusiones, Exclusiones y Supuestos)
### 3.1 Inclusiones
- Construcción completa de los **7 módulos** de `SRS-SAB-001` v2.3 (`RF-SAB-001` a `RF-SAB-100`, `40 RNF`, `21` tablas 3FN, API REST `/api/v1` con OpenAPI y SPA web responsiva `320–1280 px` para `Aprendiz`, `Instructor` y `Superadmin`).
- Suministro de **`4` cámaras web Full HD 1080p USB UVC** con obturador físico (2 activas + 2 respaldo) y **`2` estaciones de trabajo** de aula (1 por sede).
- Aprovisionamiento de servidor cloud **Docker Compose** (`4 vCPU / 8 GB RAM / 160 GB NVMe`, Nginx TLS 1.3, PostgreSQL 16, NTP y respaldos diarios cifrados) + integración del adaptador de cotejo facial candidato (desactivable por `RF-SAB-070` si aún no está aprobado).
- Pruebas integrales (`CP-001..100`, cobertura `≥ 80 %`, carga a `30` concurrentes Variante B y validación piloto `100`), `16` horas de capacitación presencial en las 2 sedes y `12` meses de soporte bajo ANS.

### 3.2 Exclusiones
- Integración oficial con SOFIA Plus (competencias, resultados y novedades se gestionan dentro de SAB).
- Geolocalización GPS, vigilancia facial continua, lectores USB de huella digital y aplicaciones móviles nativas iOS/Android.
- Teléfonos personales de aprendices (operación BYOD), proyectores de aula y obras civiles.

### 3.3 Supuestos
- TRM de referencia `$4.000 COP/USD`; aprobación oportuna de política de tratamiento de datos, proveedor facial (`RNF-SAB-033`) y parámetros de puntualidad/retención antes de salida a producción; conectividad a Internet y proyectores disponibles en las 2 sedes; póliza institucional cubre hurto físico en aulas.

---

## 4. Solución y Arquitectura
SAB implementa una **arquitectura cliente-servidor modular en 3 capas + API REST `/api/v1`** (propuesta técnica sobre Python 3.12/FastAPI, React 18/TypeScript y PostgreSQL 16 en Docker Compose), aplicando los patrones GoF **Strategy** (`VerificacionFacial`, `VerificacionWebAuthn`, `VerificacionManualSupervisada`; reportes `PDF`/`XLSX`) y **Facade** (`FachadaAsistenciaSAB`).

![Vista de despliegue ajustada de SAB v2.3](./03-diagrama-despliegue-propuesta.svg)

*Fuente editable reutilizada y ajustada desde G2-P1 A6:* [03-diagrama-despliegue-propuesta.drawio](./03-diagrama-despliegue-propuesta.drawio)

| Nodo de despliegue | Artefactos alojados | Protocolo / Puerto | Rubro presupuestal asociado (B2) |
|---|---|---|---|
| **Nodo Cliente (PC Aula ×2 / Móvil BYOD)** | `WebAppSAB` SPA + Cámara UVC + WebAuthn | `HTTPS / TLS 1.3 (443)` | `4` cámaras Full HD (`$1.120.000`) + `2` estaciones (`$5.200.000`); móviles excluidos (BYOD) |
| **Nodo Servidor de Aplicación (Docker)** | `Nginx TLS`, `API FastAPI /api/v1`, `NTP` | `443`, `UDP 123`, `TLS 5432` | Desarrollo (`$26.640.000`) + VPS DigitalOcean (`$3.072.000/año`) + Dominio/SLA (`$240.000/año`) |
| **Nodo Servidor de Datos (Red Privada)** | `PostgreSQL 16` (`21` tablas) + Storage soportes + Backups | `TCP + TLS 5432` (privado) | Incluido en VPS/Spaces + Soporte técnico mensual (`$5.400.000/año`) |
| **Nodo Servicios Externos** | API Cotejo Facial candidato + SMTP | `HTTPS (443)`, `STARTTLS (587)` | Servicio API facial (`$720.000/año`) + SMTP en rubro dominio/SLA |

---

## 5. Especificaciones Técnicas
Las fichas técnicas neutras, marco legal, licencias y condiciones técnicas se encuentran completas en **`G3-P1-sab/`**:
- Formato (`14` campos): `../G3-P1-sab/01-formato-ficha-tecnica.md`
- `4` Fichas técnicas (`FT-SAB-SW-01`, `SW-02`, `HW-01`, `HW-02`): `../G3-P1-sab/02-fichas-tecnicas-diligenciadas.md`
- Referente legal y estándares (`6` normas verificadas): `../G3-P1-sab/03-referente-tecnico-normatividad.md`
- Licencias e inventario (`8` componentes, `8` dependencias, licencia propia): `../G3-P1-sab/04-dimensionamiento-licencias.md`
- Condiciones técnicas Variante B (`7` parámetros): `../G3-P1-sab/05-condiciones-tecnicas.md`

---

## 6. Metodología y Cronograma (EDT de `12` Tareas y Ruta Crítica CPM)
Ejecución bajo **Scrum** en iteraciones quincenales con *Sprint Reviews* junto al centro. Cálculo CPM (`H = LS − ES`):

| ID | Tarea EDT | Duración (días hábiles) | Predecesoras | ES | EF | LS | LF | Holgura (`H`) | ¿Ruta crítica? | Hito / Entregable |
|---|---|---:|---|---:|---:|---:|---:|---:|---|---|
| **T01** | Acta de inicio, validación política Ley 1581, parámetros y arquitectura | 5 | — | 0 | 5 | 0 | 5 | **0** | **Sí** | **H1:** Línea base aprobada |
| **T02** | Adquisición e instalación de `4` cámaras Full HD y `2` estaciones | 10 | T01 | 5 | 15 | 25 | 35 | 20 | No | Equipos probados en 2 sedes |
| **T03** | Aprovisionamiento VPS DigitalOcean, Docker Compose, TLS 1.3, NTP y BD | 6 | T01 | 5 | 11 | 29 | 35 | 24 | No | Entorno cloud operativo |
| **T04** | Desarrollo M1 (RBAC, registro por rol con ficha catálogo, Argon2id) | 10 | T01 | 5 | 15 | 5 | 15 | **0** | **Sí** | Sprint 1: Acceso y cuentas |
| **T05** | Desarrollo M6 (sedes, programas, ambientes, jornadas, fichas, horarios sin cruces) | 12 | T04 | 15 | 27 | 15 | 27 | **0** | **Sí** | **H2:** Catálogos y horarios |
| **T06** | Desarrollo M4 (sesiones, QR 15 s, código manual 60 s, cancelación y cierre) | 8 | T05 | 27 | 35 | 27 | 35 | **0** | **Sí** | Sesiones y códigos activos |
| **T07** | Desarrollo M2 (cámara guiada solo apellido, WebAuthn, adaptador facial y alternativa) | 15 | T02, T03, T06 | 35 | 50 | 35 | 50 | **0** | **Sí** | **H3:** Piloto asistencia integral |
| **T08** | Desarrollo M3/M5 (incidencias, contingencia manual, excusas ≤ 10 MB y competencias) | 10 | T06 | 35 | 45 | 40 | 50 | 5 | No | Seguimiento y excusas |
| **T09** | Desarrollo M7 (reportes PDF/XLSX, novedades institucionales, notificaciones y auditoría) | 10 | T07, T08 | 50 | 60 | 50 | 60 | **0** | **Sí** | **H4:** Sistema integrado |
| **T10** | Pruebas integrales (`CP-001..100`, cobertura `≥ 80 %`, WCAG 2.1 AA, carga) | 10 | T09 | 60 | 70 | 60 | 70 | **0** | **Sí** | Informe QA aprobado |
| **T11** | Despliegue en producción (`2` sedes), respaldos cifrados y manuales | 5 | T10 | 70 | 75 | 70 | 75 | **0** | **Sí** | **H5:** Go-Live sedes Neiva |
| **T12** | Capacitación presencial (`16 h` en 2 sedes) y acta de aceptación final | 5 | T11 | 75 | 80 | 75 | 80 | **0** | **Sí** | **H6:** Cierre y paso a ANS |

- **Ruta Crítica calculada:** **`T01 → T04 → T05 → T06 → T07 → T09 → T10 → T11 → T12`** = **`80` días hábiles (`16` semanas)** con holgura `0`.

---

## 7. Equipo y Roles
| Rol | Dedicación | Responsabilidad principal |
|---|---|---|
| **Líder Técnico / Arquitecto Backend** (`@Stivenn-lgtm`) | Tiempo completo (16 sem) | Arquitectura 3 capas, API FastAPI/OpenAPI, PostgreSQL 16 (21 tablas), WebAuthn, adaptador facial y seguridad. |
| **Desarrollador Frontend & UX** | Tiempo completo (14 sem) | `WebAppSAB` responsivo (`320–1280 px`), cámara guiada (solo apellido), accesibilidad `WCAG 2.1 AA` y vistas de 3 roles. |
| **Ingeniero QA, DevOps y Documentación** | Medio tiempo / QA final | Suite `pytest` (`≥ 80 %` cobertura), carga `30–100` concurrentes, `Docker Compose`/TLS, respaldos, capacitación y manuales. |

---

## 8. Costos y Presupuesto
Detalle formulado en [02-presupuesto-software-hardware.xlsx](./02-presupuesto-software-hardware.xlsx) y [02-resumen-presupuesto.md](./02-resumen-presupuesto.md):
- **Subtotal Directos + Indirectos Año 1:** `$47.768.000 COP` (Software/servicios `$39.288.000` + Hardware `$6.320.000` + Indirectos `$2.160.000`).
- **Reserva de contingencia (`Σ R1..R5 = 7,03 %`):** `$3.360.000 COP`.
- **Costo total Año 1 (sin IVA):** `$51.128.000 COP`.
- **Precio de venta antes de IVA (margen `10 %` sobre el precio = `Costo / (1 − 0,10)`):** `$56.808.889 COP`.
- **IVA (`19 %` al final):** `$10.793.689 COP`.
- **Precio Final de Venta Año 1 v1.0 (IVA incluido):** **`$67.602.578 COP`** (holgura `$2.397.422 COP` bajo tope `$70.000.000`).
- **Años 2 y 3 recurrentes (IVA incluido):** `$17.040.800 COP / año`.

---

## 9. Matriz de Riesgos (`6` Riesgos · Anexo B)
| N.º | Riesgo | Causa | Prob. | Impacto (COP) | Valor esperado (COP) | ¿Reserva? | Respuesta | Responsable |
|---|---|---|---:|---:|---:|---|---|---|
| `R1` | Retraso en aprobación del proveedor facial (`RNF-SAB-033`) | Evaluación de umbrales y privacidad pendiente | 25 % | `$3.600.000` | `$900.000` | Sí | Mitigar (WebAuthn + alternativa supervisada activos) | Líder Técnico |
| `R2` | Cortes de red/energía o fallas de cámara en aulas Neiva | Infraestructura local en jornadas de clase | 30 % | `$2.000.000` | `$600.000` | Sí | Mitigar (contingencia manual + 2 cámaras respaldo) | Infraestructura |
| `R3` | Incremento de TRM sobre `$4.000 COP/USD` | Volatilidad cambiaria en nube, API facial y SaaS | 35 % | `$1.600.000` | `$560.000` | Sí | Aceptar con reserva cambiaria | Gerente Proyecto |
| `R4` | Observaciones jurídicas sobre política Ley 1581 / Decreto 1074 | Datos biométricos y retención documental | 20 % | `$3.500.000` | `$700.000` | Sí | Mitigar (revisión jurídica en `T01`) | Analista / Cliente |
| `R5` | Degradación de latencia en pico de ingreso con QR `15 s` | Picos simultáneos (`30` Variante B / `100` piloto) | 25 % | `$2.400.000` | `$600.000` | Sí | Mitigar (índices BD + pruebas de carga `T10`) | QA / Backend |
| `R6` | Daño físico o hurto de estaciones o cámaras en aulas | Uso en ambientes compartidos | 10 % | `$3.000.000` | `$300.000` | No | Transferir (póliza institucional SENA) | Administración SENA |
| | **TOTAL RESERVA DE CONTINGENCIA (R1..R5)** | | | | **`$3.360.000`** | *(7,03 % subtotal)* | | |

---

## 10. Garantías y Soporte
- **Garantía de software:** `6` meses sin costo por defectos funcionales o de seguridad atribuibles al desarrollo desde `H6`.
- **Garantía de hardware:** `12` meses sobre las `4` cámaras web y `2` estaciones con reposición en `≤ 5` días hábiles.
- **Soporte y ANS:** `12` meses incluidos en Año 1 (renovación opcional Años 2–3), regidos por las métricas formales de [06-contrato-tdr-y-ans.md](./06-contrato-tdr-y-ans.md).

---

## 11. Condiciones Comerciales y de Propiedad Intelectual
- **Forma e hitos de pago (sobre `$67.602.578 COP` IVA incluido en v1.0):** `30 %` (`$20.280.773`) en `H1`; `30 %` (`$20.280.773`) en `H3`; `25 %` (`$16.900.645`) en `H4–H5`; `15 %` (`$10.140.387`) en `H6`.
- **Propiedad intelectual (Ley 23 de 1982 y Decisión Andina 351 de 1993):** Cesión expresa y escrita de derechos patrimoniales al contratante al completar los pagos; derechos morales irrenunciables para los autores; licencias permisivas documentadas en `THIRD_PARTY_NOTICES.md`.
- **Confidencialidad y Ley 1581:** Contrato de transmisión con proveedor cloud/facial, cero imágenes en logs y supresión verificable al egreso.

---

## 12. Vigencia de la Oferta y Anexos
- **Vigencia:** `30` días calendario desde `2026-11-27` (hasta `2026-12-27`), sujeta a variación de TRM mayor al `±5 %`.
- **Anexos:** `G3-P1-sab/` (`A1`–`A6`), `01-analisis-comparativo-proveedores.md`, `02-presupuesto-software-hardware.xlsx`, `04-presentacion-contraparte.md`, `05-acta-validacion-contraparte.md`, `06-contrato-tdr-y-ans.md` y `07-propuesta-ajustada-v1.1.md`.
