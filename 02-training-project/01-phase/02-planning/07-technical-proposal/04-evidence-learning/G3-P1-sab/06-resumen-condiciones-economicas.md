# A6 · Resumen de Condiciones Económicas Preliminares (12 y 36 Meses)
## Producto G3-P1 · Sistema de Asistencia Biométrica (SAB) · Variante B

**Autor:** `@Stivenn-lgtm`  
**Hoja de cálculo con fórmulas vivas:** [06-estimacion-economica-preliminar.xlsx](./06-estimacion-economica-preliminar.xlsx) *(2 pestañas: `Esfuerzo_Modulos` y `Resumen_12_36m`, 100 % formuladas sin valores pegados)*

---

## 1. Método de Estimación Declarado
- **Método:** **Horas por módulo + Estimación de tres puntos (PERT)**: $E = \frac{O + 4M + P}{6}$ sobre **10 ítems de esfuerzo** derivados directamente de la Hoja de Ruta de semana 17 y los 10 módulos del `SRS-SAB-001` v1.1 (tarifa técnica base: `COP $45.000/hora`).
- **Rango de incertidumbre preliminar:** `-15 %` (escenario optimista) a `+20 %` (escenario pesimista), propio de la fase de planeación técnica.
- **Convenciones:** Valores en **COP sin IVA**; IVA del **19 %** aplicado al final sobre subtotal + contingencia; TRM de referencia **`$4.000 COP/USD`** (Anexo D de `Rubricas_G3.md`).

## 2. Resumen de Costos a 12 y 36 Meses (Coherente con A2, A4 y G3-P2 B2)

| Rubro | Clasificación | Periodicidad | 12 Meses (COP) | 36 Meses (COP) |
|---|---|---|---:|---:|
| Talento humano desarrollo (10 módulos · `568 h` PERT) | Directo | Único | `$25.560.000` | `$25.560.000` |
| Licencias SaaS (Figma, GitHub Team, Dominio/SLA · `A4`) | Directo | Recurrente | `$1.536.000` | `$4.608.000` |
| Hardware (`4` lectores huella + `2` estaciones aula · `A2`) | Directo | Único | `$7.120.000` | `$7.120.000` |
| Nube y operación (VPS 4 vCPU/8 GB/160 GB + backups) | Directo | Recurrente | `$3.072.000` | `$9.216.000` |
| Capacitación presencial en 2 sedes (`16 h`) | Directo | Único | `$1.920.000` | `$1.920.000` |
| Soporte técnico y pruebas mensuales de restauración | Directo | Recurrente | `$5.400.000` | `$16.200.000` |
| Costos indirectos prorrateados (servicios/administración) | Indirecto | Recurrente | `$2.160.000` | `$6.480.000` |
| **Subtotal sin contingencia ni IVA** | — | — | **`$46.768.000`** | **`$71.104.000`** |
| Reserva de contingencia (`7,40 %` · riesgos R1–R5) | Directo | Único | `$3.460.000` | `$3.460.000` |
| **Total costo con contingencia (sin IVA)** | — | — | **`$50.228.000`** | **`$74.564.000`** |
| IVA (`19 %` sobre costo + contingencia) | Impuesto | — | `$9.543.320` | `$14.167.160` |
| **Total estimado costo + IVA (sin margen comercial)** | — | — | **`$59.771.320`** | **`$88.731.160`** |
| **Tope Variante B (Primer año)** | — | — | **`$70.000.000`** | *(Holgura `$10.228.680`)* |

*(En el Producto 2 `B2` se incorpora el margen comercial del `12 %` sobre el precio, obteniendo un precio de venta final con IVA de **`$67.921.955 COP`**, igualmente por debajo del tope de `$70.000.000 COP`.)*

## 3. Supuestos y Exclusiones
- **Supuestos:** TRM estable alrededor de `$4.000/USD`; el SENA dispone de conectividad a Internet y video beam/pantalla en las 2 sedes de Neiva; los aprendices escanean el QR con sus propios teléfonos móviles (BYOD); la póliza institucional cubre hurto físico en aulas.
- **Exclusiones:** No incluye desarrollo de app móvil nativa (se entrega SPA responsiva), integración con Sofía Plus/Zajuna, geolocalización GPS, reconocimiento facial productivo ni renovación de proyectores/cableado estructurado de las sedes.
