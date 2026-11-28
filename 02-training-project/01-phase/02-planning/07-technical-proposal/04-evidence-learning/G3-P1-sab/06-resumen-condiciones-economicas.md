# A6 · Resumen de Estimación Preliminar de Condiciones Económicas — SAB (v2.3 · Variante B)

**Producto:** G3-P1 · **Libro Excel con fórmulas vivas:** [06-estimacion-economica-preliminar.xlsx](./06-estimacion-economica-preliminar.xlsx) *(2 pestañas: `Esfuerzo_Modulos` y `Resumen_12_36m`)*

---

## 1. Método de Estimación y Rango de Error
- **Método declarado:** Estimación ascendente de **horas por módulo** (`10` ítems cubriendo los `7` módulos de `SRS-SAB-001` v2.3, pruebas `CP-001..100` y despliegue Docker) refinada con **tres puntos PERT**: `(Optimista + 4 × Probable + Pesimista) / 6` = **`592` horas** × `$45.000 COP/hora` = **`$26.640.000 COP`**.
- **Rango de incertidumbre preliminar:** **`−15 % / +20 %`** (propio de la fase de especificaciones antes de cotizar proveedores en G3-P2).
- **Supuestos:** Valores en COP sin IVA; TRM de referencia **`$4.000 COP/USD`**; IVA **`19 %`** aplicado al final sobre costo con contingencia (sin margen comercial aún, el cual se añade en el presupuesto de venta `G3-P2 B2`); tope Variante B Año 1 = **`$70.000.000 COP`**.
- **Exclusiones:** Teléfonos móviles personales de aprendices (BYOD), proyectores existentes en aula, obras civiles e integración con SOFIA Plus.

---

## 2. Síntesis Preliminar a 12 y 36 Meses (Coherente con Excel `Resumen_12_36m`)

| Rubro | Clasificación | Periodicidad | Total 12 Meses (COP) | Total 36 Meses (COP) |
|---|---|---|---:|---:|
| Talento humano desarrollo (`10` módulos, `592` h PERT) | Directo | Único | `$26.640.000` | `$26.640.000` |
| Licencias SaaS y API de cotejo facial (`A4`) | Directo | Recurrente | `$2.256.000` | `$6.768.000` |
| Hardware aulas (`4` cámaras Full HD USB + `2` estaciones) | Directo | Único | `$6.320.000` | `$6.320.000` |
| Nube y operación (VPS `4 vCPU/8 GB/160 GB NVMe` + Backups) | Directo | Recurrente | `$3.072.000` | `$9.216.000` |
| Capacitación presencial 2 sedes (`16` horas) | Directo | Único | `$1.920.000` | `$1.920.000` |
| Soporte técnico mensual y pruebas de restauración | Directo | Recurrente | `$5.400.000` | `$16.200.000` |
| Costos indirectos prorrateados (servicios/gestión) | Indirecto | Recurrente | `$2.160.000` | `$6.480.000` |
| **Subtotal Directos + Indirectos (sin contingencia ni IVA)** | — | — | **`$47.768.000`** | **`$73.544.000`** |
| Reserva de contingencia preliminar (`Σ R1..R5 = 7,03 %`) | Directo | Único | `$3.360.000` | `$3.360.000` |
| **Total Costo con Contingencia (sin IVA)** | — | — | **`$51.128.000`** | **`$76.904.000`** |
| IVA estimado (`19 %` sobre costo con contingencia) | Impuesto | Único/Rec | `$9.714.320` | `$14.611.760` |
| **Total Estimado Preliminar (Costo + IVA, sin margen comercial)** | — | — | **`$60.842.320`** | **`$91.515.760`** |
| **Holgura preliminar frente a Tope Variante B (`$70.000.000`)** | — | — | **`$9.157.680`** | *(Rango −15 %: `$51.715.972` · +20 %: `$73.010.784`)* |
