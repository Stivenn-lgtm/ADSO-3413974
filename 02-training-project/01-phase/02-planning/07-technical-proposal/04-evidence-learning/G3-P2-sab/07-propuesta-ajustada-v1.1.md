# B7 · Propuesta Técnica Ajustada (Versión 1.1) y Control de Cambios — SAB (v2.3)

**Código:** `PT-SAB-2026-001` · **Versión:** **`1.1`** *(actualiza v1.0)*  
**Fecha de emisión v1.1:** `2026-12-04`  
**Autor:** `@Stivenn-lgtm` · **Contraparte validadora:** `@pascuasjhorman-rgb`  
**Base:** [03-propuesta-tecnica-v1.0.md](./03-propuesta-tecnica-v1.0.md) · **Acta soporte:** [05-acta-validacion-contraparte.md](./05-acta-validacion-contraparte.md)

---

## 1. Control de Versiones y Lista de Cambios

| Versión | Fecha | Autor | Cambios aplicados | Origen |
|---|---|---|---|---|
| `1.0` | `2026-11-27` | `@Stivenn-lgtm` | Propuesta inicial alineada a `SRS-SAB-001` v2.3 y Variante B (`$67.602.578 COP` con IVA, `RPO 24 h / RTO 4 h`, respuesta crítica `4 h`). | `B3` |
| **`1.1`** | `2026-12-04` | `@Stivenn-lgtm` | **1)** `AJ-01`: `RPO` reducido de `24 h` a **`12 h`** (2 backups diarios `12:30` y `22:30`) y `RTO` a **`2 h`** (`+$660.000` costo base Año 1 / `+$480.000` Años 2–3).<br>**2)** `AJ-02`: Respuesta crítica (Sev. 1) en ANS reducida de `4 h` a **`2 h` en franja académica `L–S 06:30–21:30`** (`+$600.000/año` costo base).<br>**3)** `SUG-04`: Constancia trimestral de supresión biométrica Ley 1581 y acta periódica de restauración (`$0`).<br>**4)** `SUG-03`: Rechazo documentado del clúster `99,9 %` por superar el tope Variante B.<br>**5)** Recálculo completo del presupuesto (`$69.268.578 COP` con IVA), hitos de pago y ANS. | Acta `ACT-VAL-SAB-2026-01` (`2026-12-04`, contraparte `@pascuasjhorman-rgb`) |

---

## 2. Secciones Sin Cambios y Adición al Alcance
Permanecen vigentes las secciones `2`, `3.2`, `3.3`, `4`, `5`, `6` (plazo de `80` días hábiles / `16` semanas sin alteración), `7`, `9` (`6` riesgos y contingencia `$3.360.000`) y `12` de [03-propuesta-tecnica-v1.0.md](./03-propuesta-tecnica-v1.0.md). En la sección `3.1` se suma la entrega trimestral de constancia de depuración biométrica y acta de prueba de restauración (`SUG-04`).

---

## 3. Presupuesto Recalculado v1.1 (Verificado con Fórmulas en `Presupuesto_v1_1`)

| Concepto financiero | v1.0 Año 1 (COP) | Ajuste v1.1 (COP) | **v1.1 Año 1 (COP)** | **v1.1 Años 2 y 3 (c/u)** | **v1.1 Total 36 Meses** |
|---|---:|---:|---:|---:|---:|
| Talento humano (`592 h → 596 h`: `+4 h` config. RPO 12 h) | `$26.640.000` | `+$180.000` | `$26.820.000` | `$0` | `$26.820.000` |
| Licencias SaaS y Servicio API Facial (`A4`) | `$2.256.000` | `$0` | `$2.256.000` | `$2.256.000` | `$6.768.000` |
| Hardware (`4` cámaras Full HD + `2` estaciones aula) | `$6.320.000` | `$0` | `$6.320.000` | `$0` | `$6.320.000` |
| Nube y Operación (VPS + **2 backups/día RPO 12 h**, `+$40k/mes`) | `$3.072.000` | `+$480.000` | `$3.552.000` | `$3.552.000` | `$10.656.000` |
| Capacitación presencial 2 sedes (`16 h`) | `$1.920.000` | `$0` | `$1.920.000` | `$0` | `$1.920.000` |
| Soporte técnico ANS (**respuesta crítica ≤ 2 h**, `+$50k/mes`) | `$5.400.000` | `+$600.000` | `$6.000.000` | `$6.000.000` | `$18.000.000` |
| Costos indirectos prorrateados | `$2.160.000` | `$0` | `$2.160.000` | `$2.160.000` | `$6.480.000` |
| **SUBTOTAL COSTOS (DIRECTOS + INDIRECTOS)** | **`$47.768.000`** | **`+$1.260.000`** | **`$49.028.000`** | **`$13.968.000`** | **`$76.964.000`** |
| Reserva de Contingencia (`Σ R1..R5`, `6,85 %` del subtotal v1.1) | `$3.360.000` | `$0` | `$3.360.000` | `$0` | `$3.360.000` |
| **COSTO TOTAL DEL PROYECTO (SIN IVA)** | **`$51.128.000`** | **`+$1.260.000`** | **`$52.388.000`** | **`$13.968.000`** | **`$80.324.000`** |
| Margen comercial sobre el precio (`10 %`: `Costo / (1 − 0,10) − Costo`) | `$5.680.889` | `+$140.000` | `$5.820.889` | `$1.552.000` | `$8.924.889` |
| **PRECIO DE VENTA ANTES DE IVA** | **`$56.808.889`** | **`+$1.400.000`** | **`$58.208.889`** | **`$15.520.000`** | **`$89.248.889`** |
| IVA (`19 %` aplicado al final) | `$10.793.689` | `+$266.000` | `$11.059.689` | `$2.948.800` | `$16.957.289` |
| **PRECIO FINAL DE VENTA AL CLIENTE (CON IVA 19 %)** | **`$67.602.578`** | **`+$1.666.000`** | **`$69.268.578`** | **`$18.468.800`** | **`$106.206.178`** |
| **Holgura frente al tope Variante B (`$70.000.000 COP`)** | `$2.397.422` | `-$1.666.000` | **`$731.422`** | *(CUMPLE TOPE)* | — |

### 3.2 Nuevos Hitos de Pago v1.1 (sobre `$69.268.578 COP` IVA incluido)
- **Pago 1 (`30 %` — `H1`):** `$20.780.573 COP`
- **Pago 2 (`30 %` — `H3`):** `$20.780.573 COP`
- **Pago 3 (`25 %` — `H4–H5`):** `$17.317.145 COP`
- **Pago 4 (`15 %` — `H6`):** `$10.390.287 COP`
- *(Suma exacta: `20.780.573 + 20.780.573 + 17.317.145 + 10.390.287 = $69.268.578 COP`).*

---

## 4. Propagación a ANS (`06-contrato-tdr-y-ans.md`)
- **`M1` Disponibilidad:** se mantiene en `≥ 99,5 %` mensual (`SUG-03` rechazada objetivamente).
- **`M2` Latencia:** se mantiene en `p95 ≤ 3,0 s` a `30` concurrentes.
- **`M3` Respuesta crítica Sev. 1:** actualizada a **`≤ 2 horas hábiles`** en franja académica `L–S 06:30–21:30` (`AJ-02`).
- **`M4` Recuperación:** actualizada a **`RPO ≤ 12 h`** (2 respaldos diarios) y **`RTO ≤ 2 h`** (`AJ-01`).
