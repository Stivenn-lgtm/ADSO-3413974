# B1 · Análisis Comparativo de Proveedores y TCO a 36 Meses
## Producto G3-P2 · Sistema de Asistencia Biométrica (SAB) · Variante B

**Autor:** `@Stivenn-lgtm`  
**Fecha de consulta de precios públicos:** `2026-11-27` · **TRM de referencia:** `COP $4.000 / USD`  
**Hoja de cálculo TCO con fórmulas vivas:** [02-presupuesto-software-hardware.xlsx](./02-presupuesto-software-hardware.xlsx) (pestaña `TCO_36m_B1`).

> Todas las alternativas se normalizan exactamente contra las mismas especificaciones neutras de G3-P1: **`FT-SAB-SW-02`** (VPS 4 vCPU, 8 GB RAM, ≥ 160 GB SSD/NVMe, SLA ≥ 99,5 %, backups diarios, ≥ 2.000 GB transferencia) y **`FT-SAB-HW-01`** (`4` lectores biométricos ópticos USB ≥ 500 DPI con SDK documentado royalty-free).

---

## 1. Categoría 1 · Alojamiento en la Nube / VPS + Backups (`FT-SAB-SW-02`)

### 1.1 Alternativas Reales Consultadas (3 alternativas)
| Alternativa | Especificación normalizada | Precio público mensual (USD / COP sin IVA) | Fuente y fecha de consulta |
|---|---|---:|---|
| **A1. DigitalOcean** *(Droplet 4 vCPU / 8 GB RAM / 160 GB NVMe + Automated Backups + Spaces 250 GB)* | 4 vCPU, 8 GB RAM, 160 GB NVMe, 5 TB transferencia, backups automáticos 20 % + storage S3 compatible, SLA 99,99 %. | `USD 64 / mes` = **`$256.000 / mes`** (`$3.072.000 / año`) | `https://www.digitalocean.com/pricing/droplets` (consultado `2026-11-27`) |
| **A2. AWS** *(EC2 t3.large / Lightsail equivalente 4 vCPU / 8 GB + almacenamiento + snapshots diarios + S3)* | 4 vCPU, 8 GB RAM, 160 GB SSD GP3, backups EBS diarios + S3 soportes, SLA 99,99 %. | `USD 100 / mes` = **`$400.000 / mes`** (`$4.800.000 / año`) | `https://aws.amazon.com/lightsail/pricing/` (consultado `2026-11-27`) |
| **A3. Hetzner Cloud** *(CPX31 4 vCPU / 8 GB RAM / 160 GB NVMe + Backups 20 % + Object Storage)* | 4 vCPU, 8 GB RAM, 160 GB NVMe, backups automáticos, centros en EE. UU./UE, SLA 99,9 %. | `USD 32 / mes` = **`$128.000 / mes`** (`$1.536.000 / año`) | `https://www.hetzner.com/cloud/` (consultado `2026-11-27`) |

### 1.2 Matriz de Evaluación Ponderada (5 criterios · Suma = **100 %** · Escala 1 a 5)
| Criterio | Peso | DigitalOcean (A1) | AWS (A2) | Hetzner Cloud (A3) | Justificación de puntajes |
|---|---:|---:|---:|---:|---|
| Cumplimiento ficha `FT-SAB-SW-02` y simplicidad despliegue Docker/PostgreSQL | **30 %** | 5 (1,50) | 5 (1,50) | 4 (1,20) | DigitalOcean y AWS ofrecen regiones US-East de baja latencia a Colombia y gestión sencilla de firewalls/backups; Hetzner exige mayor administración manual. |
| TCO a 36 meses y predictibilidad de cobro | **25 %** | 4 (1,00) | 2 (0,50) | 5 (1,25) | Hetzner es el más económico, DigitalOcean tiene tarifa fija predecible (`$9.216.000` en 36 m), AWS presenta cobros variables de transferencia y mayor TCO (`$14.900.000`). |
| Disponibilidad (SLA ≥ 99,5 %) y soporte | **20 %** | 5 (1,00) | 5 (1,00) | 3 (0,60) | A1 y A2 ofrecen SLA 99,99 % y soporte 24/7 consolidado; A3 tiene soporte limitado en horario europeo. |
| Seguridad, certificaciones ISO 27001 / SOC 2 y cumplimiento Ley 1581 | **15 %** | 4 (0,60) | 5 (0,75) | 4 (0,60) | AWS lidera en certificaciones; DigitalOcean cumple SOC 2 / ISO 27001 y DPA estándar de encargado de tratamiento. |
| Facilidad operativa para equipo de 3 personas | **10 %** | 5 (0,50) | 3 (0,30) | 4 (0,40) | DigitalOcean minimiza la curva operativa frente a la complejidad IAM/VPC de AWS. |
| **PUNTAJE TOTAL PONDERADO** | **100 %** | **4,60** *(Ganadora)* | **4,05** *(Mejor descartada)* | **4,05** | |

### 1.3 TCO a 36 Meses (Recomendada vs Mejor Descartada — pestaña `TCO_36m_B1`)
- **Recomendada — DigitalOcean:** Adquisición/Config `$0` + Operación 36 m (`$7.488.000`) + Backups/Spaces 36 m (`$1.728.000`) = **`$9.216.000 COP`**.
- **Mejor descartada — AWS:** Configuración IAM/VPC inicial (`$300.000`) + Operación 36 m (`$11.520.000`) + Backups/S3 36 m (`$2.880.000`) + Capacitación (`$200.000`) = **`$14.900.000 COP`**.
- **Decisión y descarte:** Se recomienda **DigitalOcean** por ahorrar **`$5.684.000 COP` (38,1 %)** en 36 meses frente a AWS con tarifa predecible y baja latencia hacia Colombia; se descarta **AWS** por mayor TCO y complejidad operativa innecesaria para 30 concurrentes, y **Hetzner** por menor cobertura de soporte en horario de Colombia y menor ecosistema gestionado.

---

## 2. Categoría 2 · Lectores Biométricos Ópticos USB con SDK (`FT-SAB-HW-01`, Cantidad: `4` unidades)

### 2.1 Alternativas Reales Consultadas (3 alternativas)
| Alternativa | Especificación normalizada (4 unidades) | Precio unitario (COP sin IVA) | Total 4 unidades (COP) | Fuente y fecha de consulta |
|---|---|---:|---:|---|
| **B1. HID DigitalPersona U.are.U 4500** | Óptico 512 DPI, USB 2.0, plantilla ANSI 378 / ISO 19794-2, SDK oficial gratuito Windows/Linux, garantía 12 m. | `$480.000` | **`$1.920.000`** | `https://www.hidglobal.com/products/u-are-u-4500` y distribuidores Colombia (`2026-11-27`) |
| **B2. SecuGen Hamster Pro 20** | Óptico 500 DPI, FBI PIV/FAP 20, USB 2.0, ISO 19794-2, SDK gratuito Windows/Linux, IP54, garantía 12 m. | `$540.000` | **`$2.160.000`** | `https://secugen.com/products/hamster-pro-20/` (`2026-11-27`) |
| **B3. ZKTeco SLK20R** | Óptico 500 DPI, USB 2.0, detección dedo vivo, SDK propietario Windows/Linux, garantía 12 m. | `$410.000` | **`$1.640.000`** | `https://www.zkteco.com/en/product_detail/SLK20R.html` (`2026-11-27`) |

### 2.2 Matriz de Evaluación Ponderada (5 criterios · Suma = **100 %** · Escala 1 a 5)
| Criterio | Peso | HID U.are.U 4500 (B1) | SecuGen Pro 20 (B2) | ZKTeco SLK20R (B3) | Justificación de puntajes |
|---|---:|---:|---:|---:|---|
| Cumplimiento ficha `FT-SAB-HW-01` y madurez del SDK | **30 %** | 5 (1,50) | 5 (1,50) | 3 (0,90) | B1 y B2 tienen amplia documentación SDK Python/C++/REST en Linux y Windows; B3 presenta documentación menos uniforme en Linux. |
| TCO a 36 meses (compra + soporte + capacitación) | **25 %** | 4 (1,00) | 3 (0,75) | 5 (1,25) | B3 es más económico de entrada, B1 ofrece el mejor balance (`$2.270.000` TCO), B2 es 12,8 % más costoso (`$2.560.000`). |
| Garantía y disponibilidad de repuestos en Colombia | **20 %** | 5 (1,00) | 4 (0,80) | 4 (0,80) | B1 cuenta con amplia disponibilidad local en Colombia para reposición rápida (≤ 5 días hábiles). |
| Calidad biométrica (FAR/FRR) e interoperabilidad ISO | **15 %** | 5 (0,75) | 5 (0,75) | 4 (0,60) | B1 y B2 soportan ISO 19794-2 / ANSI 378 sin almacenar imagen cruda. |
| Resistencia ambiental para aulas cálidas (Neiva) | **10 %** | 4 (0,40) | 5 (0,50) | 4 (0,40) | B2 destaca por sello IP54; B1 y B3 cumplen holgadamente 0–45 °C. |
| **PUNTAJE TOTAL PONDERADO** | **100 %** | **4,65** *(Ganadora)* | **4,30** *(Mejor descartada)* | **3,95** | |

### 2.3 TCO a 36 Meses (Recomendada vs Mejor Descartada — pestaña `TCO_36m_B1`)
- **Recomendada — HID U.are.U 4500 (×4):** Compra (`$1.920.000`) + Mantenimiento/cables 36 m (`$200.000`) + Capacitación uso (`$150.000`) = **`$2.270.000 COP`**.
- **Mejor descartada — SecuGen Hamster Pro 20 (×4):** Compra (`$2.160.000`) + Mantenimiento 36 m (`$250.000`) + Capacitación (`$150.000`) = **`$2.560.000 COP`**.
- **Decisión y descarte:** Se recomienda **HID DigitalPersona U.are.U 4500** por liderar en disponibilidad local, madurez del SDK y menor TCO frente a SecuGen (`$290.000` menos); se descarta **SecuGen** por mayor costo inicial y reposición más lenta, y **ZKTeco** por menor madurez de su SDK en Linux (`R-01`).
