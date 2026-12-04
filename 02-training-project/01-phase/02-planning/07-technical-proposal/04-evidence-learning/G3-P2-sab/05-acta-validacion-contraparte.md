# B5 · Acta de Validación con Contraparte, Sugerencias y Ajustes — SAB (v2.3)

## 1. Datos de la Sesión

| Campo | Valor |
|---|---|
| **Código del acta** | `ACT-VAL-SAB-2026-01` |
| **Propuesta evaluada** | `PT-SAB-2026-001` v1.0 (`SRS-SAB-001` v2.3 · Variante B) |
| **Fecha y hora de la reunión** | `2026-12-04` · `11:10 – 11:30 COT` *(anterior a la fecha límite del 2026-12-05 06:00 a. m.)* |
| **Medio** | Revisión colaborativa con confirmación escrita vía mensajería del equipo |
| **Proponente (Autor)** | `@Stivenn-lgtm` (Rol: Líder Técnico SAB) |
| **Contraparte (Cliente / Revisor)** | `@pascuasjhorman-rgb` (Rol: Representante cliente / par evaluador Ficha `3413974`, distinto del autor) |
| **Documentos revisados** | `G3-P1-sab/` (`A1`–`A6`), `01-analisis-comparativo-proveedores.md`, `02-presupuesto-software-hardware.xlsx`, `03-propuesta-tecnica-v1.0.md`, `04-presentacion-contraparte.md` |

---

## 2. Sugerencias Clasificadas (`4` Sugerencias Verificables ≥ `4` Exigidas)

| ID | Sugerencia u objeción recibida | Requisito verificable formulado | Clasificación | Prioridad | Efecto costo base (COP, sin IVA) | Efecto plazo | Justificación técnica y de negocio |
|---|---|---|---|---|---:|---|---|
| **SUG-01** | *«Un respaldo cada 24 horas puede hacernos perder la asistencia de toda la mañana si ocurre una falla en la tarde.»* | Programar respaldos automáticos cifrados de PostgreSQL **dos veces al día** (`12:30` y `22:30`), reduciendo el `RPO` máximo de `24 h` a **`12 h`** y el `RTO` a **`2 h`**, verificable mediante log de `pg_dump` y prueba periódica de restauración. | **Aceptada** | Alta | **`+$660.000`** Año 1 (`$180.000` config. 4 h + `$480.000/año` storage); `+$480.000/año` Años 2–3 | `0` días hábiles (en paralelo en `T11`) | Protege la integridad de registros por jornada académica con un costo marginal que cabe dentro del tope Variante B. |
| **SUG-02** | *«Cuatro horas para atender una caída crítica es mucho durante clases; queremos atención en 1 hora 24/7.»* | Reducir el tiempo máximo de primera respuesta para incidentes **Severidad 1 (Críticos)** de `4 h` a **`2 horas hábiles`** dentro de la franja académica (`lunes a sábado, 06:30 a 21:30`), manteniendo `4 h` fuera de franja, verificable en mesa de ayuda. | **Negociada** | Alta | **`+$600.000`** Año 1 (`+$50.000/mes` en soporte ANS); `+$600.000/año` Años 2–3 | `0` días hábiles | Atención `1 h 24/7` exigiría guardia nocturna (`+$14 M/año`), inviable en Variante B. Cubrir `2 h` en franja académica protege el 100 % de las clases sin exceder el presupuesto. |
| **SUG-03** | *«Queremos disponibilidad contractual del 99,9 % mensual con servidores activo-activo.»* | Desplegar clúster activo-activo multi-nodo con balanceador y réplica síncrona PostgreSQL para garantizar `99,9 %` mensual (`≤ 43,8 min/mes`). | **Rechazada** | Baja | `+$6.600.000` costo base (`+$8.726.667` precio venta con margen `10 %` e IVA `19 %`) | `+8` días hábiles | **Argumento técnico-financiero objetivo:** Llevaría el precio Año 1 a **`$76.329.245 COP`**, excediendo en **`+$6.329.245 COP`** el tope Variante B (`$70.000.000`). Además, `99,9 %` es parámetro de Variante D (`500` usuarios) y SAB cuenta con contingencia manual (`RN-007/015`). |
| **SUG-04** | *«Necesitamos evidencia trimestral de depuración biométrica y actas de prueba de restauración.»* | Incluir en el servicio de soporte la entrega trimestral de constancia de supresión biométrica (`RN-011`, `RF-SAB-052`, Ley 1581) junto con el acta de prueba de restauración (`RNF-SAB-028`). | **Aceptada** | Media | **`$0`** (incluido en `E-08` y soporte ANS) | `0` días hábiles | Fortalece cumplimiento legal ante la SIC y mitiga `R4` sin costo adicional. |

---

## 3. Tabla de Ajustes de Parámetros Técnicos (`2` Ajustes Cuantificados y Propagados)

| ID | Parámetro técnico modificado | Antes (v1.0) | Después (v1.1) | Motivo | Impacto en precio de venta Año 1 (con margen `10 %` e IVA `19 %`) | Impacto en plazo | Impacto en riesgo | Propagado en |
|---|---|---|---|---|---:|---|---|---|
| **AJ-01** | **RPO / RTO de respaldos de BD** | `RPO ≤ 24 h` / `RTO ≤ 4 h` | **`RPO ≤ 12 h`** (2 copias/día) / **`RTO ≤ 2 h`** | `SUG-01` (proteger media jornada) | `+$872.667 COP` (costo `+$660.000`) | `0` días | Reduce en `50 %` la pérdida potencial ante siniestro | `Presupuesto_v1_1`, `B6` (ANS M4), `B7` (v1.1) |
| **AJ-02** | **Primera respuesta incidentes críticos (Sev. 1)** | `≤ 4 horas hábiles` | **`≤ 2 horas hábiles`** (`L–S 06:30–21:30`) | `SUG-02` (continuidad en clases) | `+$793.333 COP` (costo `+$600.000`) | `0` días | Reduce tiempo de exposición operativa de `R2` y `R5` | `Presupuesto_v1_1`, `B6` (ANS M3), `B7` (v1.1) |

- **Total v1.0 Año 1 (IVA incl.):** `$67.602.578 COP` → **Incremento neto (`AJ-01 + AJ-02`):** `+$1.666.000 COP` → **Nuevo Total v1.1 Año 1 (IVA incl.):** **`$69.268.578 COP`** (holgura restante **`$731.422 COP`** bajo el tope de `$70.000.000`).

---

## 4. Acuerdos y Confirmación Escrita de la Contraparte

1. Ambas partes aprueban la versión ajustada **`v1.1`** ([07-propuesta-ajustada-v1.1.md](./07-propuesta-ajustada-v1.1.md)), el presupuesto actualizado en la pestaña `Presupuesto_v1_1` de [02-presupuesto-software-hardware.xlsx](./02-presupuesto-software-hardware.xlsx) y el ANS actualizado ([06-contrato-tdr-y-ans.md](./06-contrato-tdr-y-ans.md)).
2. La contraparte (`@pascuasjhorman-rgb`) acepta el rechazo técnico-financiero de `SUG-03` (`99,9 %`) al verificarse que superaría el tope oficial de `$70.000.000 COP`.

| Rol | Usuario GitHub | Confirmación escrita | Fecha |
|---|---|---|---|
| **Proponente (Autor)** | `@Stivenn-lgtm` | Confirmado | `2026-12-04` |
| **Contraparte (Cliente / Revisor)** | `@pascuasjhorman-rgb` | Validado y confirmado por escrito vía mensajería del equipo | `2026-12-04` |
