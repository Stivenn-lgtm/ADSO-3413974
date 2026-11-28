# B1 · Análisis Comparativo de Proveedores y TCO a 36 Meses — SAB (v2.3 · Variante B)

**Producto:** G3-P2 · **Fecha de consulta de precios públicos:** `2026-11-27` · **TRM de referencia:** `$4.000 COP/USD`  
Todas las alternativas se evalúan contra las **mismas fichas técnicas neutras de `G3-P1`** (`FT-SAB-SW-02` y `FT-SAB-HW-01`), sin direccionar a marcas.

---

## 1. Categoría 1 · Infraestructura Cloud VPS + Backups + Storage (`FT-SAB-SW-02`)
**Requisitos normalizados:** `≥ 4 vCPU`, `≥ 8 GB RAM`, `≥ 80 GB SSD` (comparado en `160 GB`), `≥ 2 TB/mes` transferencia, copias diarias cifradas, almacenamiento privado `≥ 50 GB`, SLA `≥ 99,5 %`.

| Alternativa real | Plan equivalente (`USD/mes`) | Costo mensual (`COP`) | Enlace oficial (consulta `2026-11-27`) |
|---|---:|---:|---|
| **A1. DigitalOcean** *(Recomendada)* | Droplet 4 vCPU / 8 GB / 160 GB NVMe (`$48`) + Backups diarios (`$11`) + Spaces (`$5`) = **`$64/mes`** | `$256.000` | https://www.digitalocean.com/pricing/droplets |
| **A2. AWS Lightsail + S3** *(Mejor descartada)* | Instancia 4 vCPU / 8 GB / 160 GB SSD (`$44`) + Snapshots + S3 + tráfico/gestión (`$36`) = **`$80/mes`** | `$320.000` | https://aws.amazon.com/lightsail/pricing/ |
| **A3. Hetzner Cloud** | CPX31 4 vCPU / 8 GB / 160 GB NVMe (`~€17`) + Backups + Storage (`~$28/mes`) | `$112.000` | https://www.hetzner.com/cloud/ |

### Matriz Ponderada Categoría 1 (Pesos = `100 %`, escala `0–100`)

| Criterio | Peso | DigitalOcean | AWS Lightsail | Hetzner Cloud | Justificación del puntaje |
|---|---:|---:|---:|---:|---|
| Cumplimiento técnico y latencia desde Colombia | 30 % | 90 | 95 | 70 | DigitalOcean (región NYC/US-East) y AWS ofrecen baja latencia hacia Neiva; Hetzner tiene mayor latencia en regiones base y menor soporte local. |
| Costo total de propiedad (TCO 36 m) | 25 % | 85 | 65 | 95 | Hetzner es el más económico; DigitalOcean ofrece tarifa plana predecible sin cargos ocultos de egreso; AWS encarece snapshots y soporte. |
| Disponibilidad SLA y respaldos gestionados | 20 % | 90 | 95 | 80 | DigitalOcean incluye SLA `99,99 %` (supera `99,5 %`) y respaldos automáticos simples. |
| Facilidad operativa Docker Compose y soporte | 15 % | 95 | 75 | 75 | Curva de operación simple para un equipo de 3 aprendices ADSO (`RNF-SAB-031`). |
| Protección de datos / contrato de transmisión | 10 % | 90 | 95 | 85 | DigitalOcean y AWS disponen de DPA formal compatible con Decreto 1074 de 2015. |
| **PUNTAJE PONDERADO TOTAL** | **100 %** | **`89,5`** | **`84,5`** | **`81,0`** | **Gana DigitalOcean (`89,5` pts).** |

### Comparativo TCO a 36 Meses — Categoría 1 (Fórmulas en `02-presupuesto-software-hardware.xlsx` → `TCO_36m_B1`)
- **Recomendada (DigitalOcean):** Adquisición `$0` + Operación 36 m (`$208.000 × 36 = $7.488.000`) + Backups/Spaces 36 m (`$48.000 × 36 = $1.728.000`) + Capacitación `$0` = **`$9.216.000 COP`**.
- **Mejor descartada (AWS Lightsail):** Configuración IAM/red `$300.000` + Operación 36 m (`$320.000 × 36 = $11.520.000`) + Snapshots/S3/soporte `$2.880.000` + Capacitación `$200.000` = **`$14.900.000 COP`**.
- **Por qué se descartan las otras opciones:** AWS cuesta **`$5.684.000 COP` más en 36 meses** y eleva la complejidad operativa; Hetzner presenta mayor latencia desde Colombia y requiere más administración manual para respaldos y monitoreo.

---

## 2. Categoría 2 · Cámaras Web Full HD 1080p USB UVC con Obturador Físico `× 4` (`FT-SAB-HW-01`)
**Requisitos normalizados:** `4` unidades (`2` activas + `2` respaldo), `1080p / 30 fps`, FOV `70°–90°`, USB UVC *plug-and-play*, LED de actividad + obturador físico de privacidad, cable `≥ 1,5 m`, garantía `≥ 12` meses.

| Alternativa real | Precio unitario (`COP`, sin IVA) | Total 4 uds (`COP`) | Enlace oficial (consulta `2026-11-27`) |
|---|---:|---:|---|
| **B1. Logitech C920s Pro HD** *(Recomendada)* | `$280.000` | `$1.120.000` | https://www.logitech.com/es-roam/products/webcams/c920s-pro-hd-webcam.html |
| **B2. Poly Studio P5** *(Mejor descartada)* | `$420.000` | `$1.680.000` | https://www.hp.com/us-en/poly/video-conferencing/webcams/studio-p5.html |
| **B3. Razer Kiyo (aro luz, sin obturador físico integrado)** | `$360.000` | `$1.440.000` | https://www.razer.com/streaming-cameras/razer-kiyo |

### Matriz Ponderada Categoría 2 (Pesos = `100 %`, escala `0–100`)

| Criterio | Peso | Logitech C920s Pro HD | Poly Studio P5 | Razer Kiyo | Justificación del puntaje |
|---|---:|---:|---:|---:|---|
| Cumplimiento ficha (1080p, FOV 78°, obturador físico) | 30 % | 95 | 95 | 60 | Logitech (`78°`) y Poly (`80°`) traen obturador físico de privacidad y LED; Razer Kiyo no incluye obturador integrado. |
| Costo total (TCO 36 m para 4 unidades) | 25 % | 95 | 70 | 80 | Logitech ofrece el menor costo de adquisición y reposición en mercado colombiano. |
| Desempeño en aulas con iluminación variable | 20 % | 90 | 95 | 85 | Ambas cumplen corrección automática de luz (`≥ 50 lux`). |
| Compatibilidad UVC sin drivers (Windows/Linux) | 15 % | 95 | 90 | 80 | Reconocimiento inmediato en Chrome, Edge y Firefox vía `getUserMedia()`. |
| Garantía y disponibilidad en Colombia | 10 % | 95 | 85 | 75 | Amplia red de distribuidores y reposición rápida en Colombia. |
| **PUNTAJE PONDERADO TOTAL** | **100 %** | **`94,0`** | **`86,5`** | **`74,5`** | **Gana Logitech C920s Pro HD (`94,0` pts).** |

### Comparativo TCO a 36 Meses — Categoría 2 (Fórmulas en `TCO_36m_B1`)
- **Recomendada (Logitech C920s Pro HD × 4):** Adquisición `$1.120.000` + Operación `$0` + Mantenimiento/soportes montaje `$160.000` + Capacitación uso/privacidad `$100.000` = **`$1.380.000 COP`**.
- **Mejor descartada (Poly Studio P5 × 4):** Adquisición `$1.680.000` + Operación `$0` + Mantenimiento/montaje `$160.000` + Capacitación `$100.000` = **`$1.940.000 COP`**.
- **Por qué se descartan las otras opciones:** Poly Studio P5 cuesta **`$560.000 COP` más** ofreciendo exactamente las mismas prestaciones requeridas por `FT-SAB-HW-01`; Razer Kiyo incumple el requisito de obturador físico de privacidad.

---

## 3. Nota Complementaria · Alternativas Reales para Servicio de Cotejo Facial API (`RNF-SAB-033`)
Para el componente API facial presupuestado en `$60.000/mes` (`$720.000/año`), se evaluaron **AWS Rekognition `CompareFaces`** (`$0,001/imagen`, DPA disponible, sin retención de imágenes → candidato principal), **Microsoft Azure AI Face** (requiere solicitud de acceso restringido) y **Face++** (menor claridad jurídica en transmisión internacional). Conforme a `SRS-SAB-001` v2.3, la activación productiva queda sujeta a evaluación independiente de umbrales y aprobación institucional.
