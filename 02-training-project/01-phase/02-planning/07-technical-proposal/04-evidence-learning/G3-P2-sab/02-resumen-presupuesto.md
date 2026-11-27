# B2 · Resumen del Presupuesto Integral de Software y Hardware (Variante B)
## Producto G3-P2 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Libro Excel con fórmulas vivas (4 pestañas: `Presupuesto_SAB`, `Riesgos`, `TCO_36m_B1`, `Presupuesto_v1_1`):** [02-presupuesto-software-hardware.xlsx](./02-presupuesto-software-hardware.xlsx)

---

## 1. Síntesis Financiera v1.0 (100 % Coherente con G3-P1 A4/A6 y G3-P2 B1/B3)

| Concepto | Año 1 (COP) | Año 2 (COP) | Año 3 (COP) | Total 36 Meses (COP) |
|---|---:|---:|---:|---:|
| **Software y Servicios (Talento, Licencias, Nube, Capacitación, Soporte)** | `$37.488.000` | `$10.008.000` | `$10.008.000` | `$57.504.000` |
| **Hardware (4 Lectores biométricos USB + 2 Estaciones aula)** | `$7.120.000` | `$0` | `$0` | `$7.120.000` |
| **Costos Indirectos Prorrateados** | `$2.160.000` | `$2.160.000` | `$2.160.000` | `$6.480.000` |
| **Subtotal Costos Directos + Indirectos (sin contingencia ni IVA)** | **`$46.768.000`** | **`$12.168.000`** | **`$12.168.000`** | **`$71.104.000`** |
| **Reserva de Contingencia (= Σ Valores Esperados R1..R5 = `7,40 %`)** | `$3.460.000` | `$0` | `$0` | `$3.460.000` |
| **Costo Total del Proyecto (Subtotal + Contingencia, sin IVA)** | **`$50.228.000`** | **`$12.168.000`** | **`$12.168.000`** | **`$74.564.000`** |
| **Utilidad / Margen sobre el precio (`12 %`: `Costo / (1 - 0,12) - Costo`)** | `$6.849.273` | `$1.659.273` | `$1.659.273` | `$10.167.818` |
| **Precio de Venta antes de IVA** | **`$57.077.273`** | **`$13.827.273`** | **`$13.827.273`** | **`$84.731.818`** |
| **IVA (`19 %` aplicado al final)** | `$10.844.682` | `$2.627.182` | `$2.627.182` | `$16.099.045` |
| **PRECIO FINAL DE VENTA AL CLIENTE (CON IVA 19 %)** | **`$67.921.955`** | **`$16.454.455`** | **`$16.454.455`** | **`$100.830.864`** |
| **Tope Presupuesto Variante B (Año 1)** | **`$70.000.000`** | *(Holgura: **`$2.078.045`**)* | — | — |

## 2. Trazabilidad Completa Arquitectura (G2) ↔ Presupuesto (B2)
Cada nodo del diagrama [03-diagrama-despliegue-propuesta.svg](./03-diagrama-despliegue-propuesta.svg) está ligado a un rubro en la columna `F` de la hoja `Presupuesto_SAB`:
- **Nodo Cliente (Aprendiz móvil):** Excluido justificadamente (esquema BYOD: los aprendices usan sus propios teléfonos para escanear QR).
- **Nodo Estación Biométrica (2 sedes):** Cubierto por `4` lectores USB (`$1.920.000`) + `2` estaciones de aula (`$5.200.000`).
- **Nodo Servidor de Aplicación + Nodo Servidor de Datos:** Cubierto por desarrollo API/Web (`$25.560.000`), VPS DigitalOcean + Backups (`$3.072.000/año`), dominio/SLA (`$240.000/año`) y soporte mensual (`$5.400.000/año`).
