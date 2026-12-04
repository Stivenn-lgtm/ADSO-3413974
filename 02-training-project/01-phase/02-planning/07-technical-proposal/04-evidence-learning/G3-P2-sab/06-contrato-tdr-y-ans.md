# B6 · Lista de Verificación para Contrato, Matriz de Términos de Referencia (TdR) y ANS — SAB (v2.3 · Alineado a v1.1)

**Producto:** G3-P2 · **Propuesta verificada:** `PT-SAB-2026-001` v1.1 ([B3](./03-propuesta-tecnica-v1.0.md) + [B7](./07-propuesta-ajustada-v1.1.md))

---

## Parte A · Lista de Verificación para Contrato (`14` Elementos ≥ `10` Exigidos)

| # | Elemento contractual | Estado | Sección donde se cumple | Síntesis verificable |
|---|---|---|---|---|
| 01 | **Partes** | Cumple | `B3` Encabezado y Sec. 1 | Proponente (`@Stivenn-lgtm`, ADSO 3413974) y Contratante (SENA CIES Neiva). |
| 02 | **Objeto** | Cumple | `B3` Sec. 1 y 3.1 | Desarrollo, equipamiento de aula (cámaras y estaciones), despliegue Docker, capacitación y soporte 12 m de SAB. |
| 03 | **Alcance (inclusiones, exclusiones, supuestos)** | Cumple | `B3` Sec. 3.1–3.3 | `7` módulos (`100 RF`), `4` cámaras UVC, `2` estaciones, VPS + API facial; excluye SOFIA Plus, GPS, huellas USB y app nativa. |
| 04 | **Valor total e IVA** | Cumple | `B3` Sec. 8; `B2` (`Presupuesto_v1_1`); `B7` Sec. 3 | Precio final v1.1 Año 1: **`$69.268.578 COP`** (subtotal `$49.028.000`, contingencia `$3.360.000`, margen `10 %` `$5.820.889`, IVA `19 %` `$11.059.689`). |
| 05 | **Forma e hitos de pago** | Cumple | `B3` Sec. 11; `B7` Sec. 3.2 | `30 %` (`H1`), `30 %` (`H3`), `25 %` (`H4–H5`), `15 %` (`H6`) contra entregables verificados. |
| 06 | **Plazos y cronograma** | Cumple | `B3` Sec. 6 | `80` días hábiles (`16` semanas) con EDT de `12` tareas y ruta crítica CPM. |
| 07 | **Entregables** | Cumple | `B3` Sec. 3.1, 5 y 6 | Código documentado, `docker-compose.yml`, OpenAPI, BD 3FN (`21` tablas), `4` cámaras + `2` estaciones, manuales y `16 h` capacitación. |
| 08 | **Criterios de aceptación** | Cumple | `B3` Sec. 3.1 y 6 (`T10`, `T12`); `G3-P1` A2 | `CP-001..100` aprobados, cobertura `≥ 80 %`, carga `30` concurrentes (`p95 ≤ 3 s`), `WCAG 2.1 AA`, cero defectos críticos (`RNF-SAB-040`). |
| 09 | **Garantías** | Cumple | `B3` Sec. 10 | `6` meses software sin costo; `12` meses hardware con reposición `≤ 5` días hábiles. |
| 10 | **Propiedad intelectual y titularidad** | Cumple | `B3` Sec. 11; `G3-P1` A3 y A4 | Cesión expresa y escrita de derechos patrimoniales al contratante al completar pagos (Ley 23/1982, Dec. 351/1993); derechos morales irrenunciables. |
| 11 | **Confidencialidad y datos personales** | Cumple | `B3` Sec. 11; `G3-P1` A3; `B5` (`SUG-04`) | Ley 1581/2012 y Decreto 1074/2015: consentimiento previo, contrato de transmisión, cero imágenes en logs y constancia trimestral de supresión. |
| 12 | **ANS / SLA** | Cumple | `B6` Parte C; `B7` Sec. 4 | `4` métricas medibles con ventana, fuente objetiva y créditos de compensación. |
| 13 | **Terminación y control de cambios** | Cumple | `B3` Sec. 11–12; `B7` Sec. 1 | Terminación por mutuo acuerdo o incumplimiento reiterado (> `3` meses); cambios de alcance mediante acta firmada. |
| 14 | **Vigencia y ley aplicable** | Cumple | `B3` Sec. 12; `G3-P1` A3 | Oferta válida `30` días (`2026-11-27` a `2026-12-27`, TRM `±5 %`); legislación colombiana. |

---

## Parte B · Matriz de Cumplimiento de Términos de Referencia (`8` Requisitos ≥ `6` Exigidos)

| ID | Requisito de TdR (Cliente SENA CIES — `SRS v2.3` + Variante B) | Estado | Evidencia verificable | Observaciones |
|---|---|---|---|---|
| **TdR-01** | Soportar `120` usuarios totales y `30` concurrentes pico (`p95 ≤ 3 s`, capacidad piloto `100`). | **Cumple** | `G3-P1` A2 (`FT-SAB-SW-01/02`) y A5 | Servidor `4 vCPU / 8 GB / 160 GB NVMe` + pruebas de carga en `T10`. |
| **TdR-02** | Operar en `2` sedes con QR `15 s` / código manual `60 s` + facial guiado / WebAuthn y alternativa supervisada sin biometría. | **Cumple** | `G3-P1` A2 (`HW-01`, `HW-02`); `B3` Sec. 3 y 4 | Incluye `4` cámaras Full HD UVC con obturador físico + `2` estaciones de aula. |
| **TdR-03** | Centralizar horarios con bloqueo automático de cruces por ficha, instructor o ambiente (`RN-027`). | **Cumple** | `B3` Sec. 3.1 y 6 (`T05`); `G2-P1/P2` | Validado por `ValidadorCrucesHorario` e índices en tabla `horario`. |
| **TdR-04** | Cumplir Ley 1581/2012, Decreto 1074/2015, Ley 23/1982, Dec. 351/1993, WebAuthn y WCAG 2.1 AA. | **Cumple** | `G3-P1` A3 y A4; `B5` (`SUG-04`) | Fuentes oficiales verificadas al `2026-11-27` + constancia trimestral de depuración. |
| **TdR-05** | Respetar tope presupuestal Año 1 de `≤ $70.000.000 COP` con IVA `19 %` incluido. | **Cumple** | `02-presupuesto-software-hardware.xlsx` (`Presupuesto_v1_1`); `B7` | Precio final v1.1 = **`$69.268.578 COP`** (holgura `$731.422 COP`). |
| **TdR-06** | Garantizar disponibilidad `≥ 99,5 %`, `RPO ≤ 12 h`, `RTO ≤ 2 h` y respuesta crítica `≤ 2 h` en horario académico. | **Cumple** | `B5` (`AJ-01`, `AJ-02`); `B6` Parte C; `B7` Sec. 4 | Ajustado y costeado formalmente en v1.1. |
| **TdR-07** | Fichas técnicas sin marcas y selección de proveedores respaldada por TCO a `36` meses. | **Cumple** | `G3-P1` A2; `B1` (`01-analisis-comparativo-proveedores.md`) | `4` fichas neutras; `2` categorías × `3` alternativas reales con TCO 36 m. |
| **TdR-08** | Integración directa en tiempo real con SOFIA Plus. | **No cumple (Excluido)** | `B3` Sec. 3.2; `SRS-SAB-001` v2.3 Sec. 2.4 | Excluido expresamente del alcance; mitigado con exportación `PDF`/`XLSX` (`RF-SAB-045/046/075`). |

---

## Parte C · Acuerdo de Niveles de Servicio — ANS Formal (`4` Métricas ≥ `3` Exigidas, v1.1)

| ID | Métrica | Valor comprometido (v1.1) | Ventana de medición | Fuente objetiva | Compensación (crédito sobre mensualidad soporte `$500.000` sin IVA) |
|---|---|---|---|---|---|
| **M1** | **Disponibilidad mensual (`/api/v1/health`)** | **`≥ 99,5 %`** mensual (`≤ 3,6 h/mes` de caída no programada) | Mensual calendario (`24×7`, excluyendo mantenimientos anunciados con 48 h en domingo 00:00–04:00) | Monitor HTTP externo (sonda cada `60 s`) + bitácora | `99,0–99,49 %`: `10 %`; `98,0–98,99 %`: `20 %`; `< 98,0 %`: `30 %` + plan correctivo en 5 días hábiles. |
| **M2** | **Latencia API ordinaria (`POST /api/v1/attendance/verify`)** | **`p95 ≤ 3,0 s`** (sin latencia de proveedor externo) bajo `30` concurrentes | Mensual en franjas pico académicas (`06:45–07:30`, `12:45–13:30`, `18:15–19:00`) | Logs estructurados `Nginx` + métricas FastAPI | Si `p95 > 3,0 s` por causa atribuible al software/servidor: crédito del `10 %` + optimización sin costo en 5 días hábiles. |
| **M3** | **Primera respuesta incidentes críticos — Sev. 1** *(v1.1 `AJ-02`)* | **`≤ 2 horas hábiles`** en franja académica (`L–S 06:30–21:30`); `≤ 4 h` fuera de franja *(antes: 4 h general)* | Mensual por cada ticket Sev. 1 (caída total o imposibilidad de validar en ambas sedes) | Mesa de ayuda con sellos de tiempo UTC-5 | `10 %` de crédito por cada ticket Sev. 1 respondido fuera de tiempo (tope acumulado mensual `30 %`). |
| **M4** | **Recuperación de datos (`RPO` y `RTO`)** *(v1.1 `AJ-01`)* | **`RPO ≤ 12 horas`** (`2` backups cifrados/día: `12:30` y `22:30`) y **`RTO ≤ 2 horas`** *(antes: RPO 24 h / RTO 4 h)* | Mensual/trimestral en prueba de restauración y ante siniestro real | Logs de `pg_dump` cifrado + acta de restauración firmada | Remediación prioritaria en `24 h` + crédito del `15 %` sobre la mensualidad de soporte. |

*Tope máximo mensual de créditos:* `40 %` del canon mensual de soporte. Incumplir `M1` o `M4` por `3` meses consecutivos faculta terminación anticipada sin penalidad.
