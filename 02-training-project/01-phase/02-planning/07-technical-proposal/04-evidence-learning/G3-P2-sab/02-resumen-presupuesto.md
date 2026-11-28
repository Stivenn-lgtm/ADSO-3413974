# B2 · Resumen del Presupuesto Integral de Software y Hardware — SAB (v2.3 · Variante B)

**Producto:** G3-P2 · **Libro Excel con fórmulas vivas (`4` pestañas: `Presupuesto_SAB`, `Riesgos`, `TCO_36m_B1`, `Presupuesto_v1_1`):** [02-presupuesto-software-hardware.xlsx](./02-presupuesto-software-hardware.xlsx)

---

## 1. Síntesis Financiera v1.0 (100 % Coherente con `G3-P1` A4/A6 y `G3-P2` B1/B3)

| Concepto | Año 1 (COP) | Año 2 (COP) | Año 3 (COP) | Total 36 Meses (COP) |
|---|---:|---:|---:|---:|
| **Software y Servicios** (Talento `592 h`, Licencias/API facial, Nube VPS, Capacitación, Soporte) | `$39.288.000` | `$10.728.000` | `$10.728.000` | `$60.744.000` |
| **Hardware** (`4` cámaras Full HD USB + `2` estaciones de trabajo de aula) | `$6.320.000` | `$0` | `$0` | `$6.320.000` |
| **Costos Indirectos Prorrateados** | `$2.160.000` | `$2.160.000` | `$2.160.000` | `$6.480.000` |
| **Subtotal Directos + Indirectos (sin contingencia ni IVA)** | **`$47.768.000`** | **`$12.888.000`** | **`$12.888.000`** | **`$73.544.000`** |
| **Reserva de Contingencia** (`Σ Valores Esperados R1..R5 = 7,03 %`) | `$3.360.000` | `$0` | `$0` | `$3.360.000` |
| **Costo Total del Proyecto (Subtotal + Contingencia, sin IVA)** | **`$51.128.000`** | **`$12.888.000`** | **`$12.888.000`** | **`$76.904.000`** |
| **Utilidad / Margen sobre el precio (`10 %`: `Costo / (1 - 0,10) - Costo`)** | `$5.680.889` | `$1.432.000` | `$1.432.000` | `$8.544.889` |
| **Precio de Venta antes de IVA** | **`$56.808.889`** | **`$14.320.000`** | **`$14.320.000`** | **`$85.448.889`** |
| **IVA (`19 %` aplicado al final sobre Precio antes de IVA)** | `$10.793.689` | `$2.720.800` | `$2.720.800` | `$16.235.289` |
| **PRECIO FINAL DE VENTA AL CLIENTE v1.0 (CON IVA 19 %)** | **`$67.602.578`** | **`$17.040.800`** | **`$17.040.800`** | **`$101.684.178`** |
| **Holgura frente al tope Variante B Año 1 (`$70.000.000 COP`)** | **`$2.397.422`** | *(v1.1 post-validación: **`$69.268.578`**, holgura `$731.422`)* | — | — |

---

## 2. Trazabilidad Arquitectura (`G2-P1`) ↔ Presupuesto (`B2`)
Cada nodo del diagrama [03-diagrama-despliegue-propuesta.svg](./03-diagrama-despliegue-propuesta.svg) está ligado en la columna `F` de `Presupuesto_SAB`:
- **Nodo Cliente — Móvil aprendiz:** Excluido justificadamente (operación BYOD).
- **Nodo Cliente — Estación de aula (`×2` sedes):** Cubierto por `4` cámaras web Full HD (`$1.120.000`) + `2` estaciones de trabajo (`$5.200.000`).
- **Nodo Servidor de Aplicación + Nodo Servidor de Datos:** Cubierto por desarrollo (`$26.640.000`), VPS DigitalOcean + Backups (`$3.072.000/año`), dominio/SLA (`$240.000/año`) y soporte mensual (`$5.400.000/año`).
- **Nodo Servicios Externos (Cotejo Facial + SMTP):** Cubierto por API facial candidato (`$720.000/año`) + SMTP en rubro dominio/SLA.
