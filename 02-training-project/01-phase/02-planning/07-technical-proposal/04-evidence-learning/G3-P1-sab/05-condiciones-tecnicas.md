# A5 · Estimación de Condiciones Técnicas (Capacidad y Servicio)
## Producto G3-P1 · Sistema de Asistencia Biométrica (SAB) · Variante B

**Autor:** `@Stivenn-lgtm`  
**Parámetros base de la Variante B:** `120` usuarios totales · `30` usuarios concurrentes pico · `2` sedes · Disponibilidad objetivo `99,5 % mensual` · Horizonte de análisis `36 meses` (3 años).

---

## Tabla de Parámetros de Capacidad y Servicio (7 Parámetros ≥ 5 exigidos)

| # | Parámetro técnico | Valor estimado (Variante B) | Fórmula / Supuesto declarado | Coherencia con fichas A2 |
|---|---|---|---|---|
| **1** | **Usuarios totales y distribución por rol** | **120 usuarios** (Año 1) → crecimiento 15 % anual → **159 usuarios** (Año 3) | `120 = 105 aprendices + 10 instructores + 3 coordinadores + 2 administradores` en `2` sedes (Comercio e Industria, Neiva). Proyección Año 3: `120 × (1,15)^2 ≈ 159`. | `FT-SAB-SW-01` (≥ 120 cuentas activas). |
| **2** | **Usuarios concurrentes (pico)** | **30 usuarios concurrentes** (pico de inicio de jornada 07:00 y 13:00) | Definido por Variante B (`25 %` de los 120 usuarios marcando huella+QR en la misma ventana de 2 minutos al iniciar clase en las 2 sedes). Margen de diseño servidor: soporta hasta `100` concurrentes (`RNF-BIO-008`, factor holgura `3,3×`). | `FT-SAB-SW-01` (≥ 30 concurrentes) y `FT-SAB-SW-02` (4 vCPU / 8 GB RAM). |
| **3** | **Almacenamiento inicial y crecimiento a 36 meses** | **Año 1: 4,2 GB** · **Acumulado 36 meses: 14,5 GB** (provisionado: **160 GB NVMe**) | • Base de datos relacional (14 tablas, ~220 días hábiles/año × 120 aprendices × 2 sesiones × 2 KB + auditoría + tokens QR): `~0,45 GB/año`.<br>• Soportes PDF/JPG de excusas y cancelaciones (`120 aprendices × 6 excusas/año × 1,5 MB`): `~1,08 GB/año`.<br>• Respaldos retenidos locales (30 días) + logs + SO/Docker: `~2,67 GB` base.<br>• Total 3 años con crecimiento 15 %: `~14,5 GB` (< 10 % del disco de `160 GB` de `FT-SAB-SW-02`). | `FT-SAB-SW-02` (≥ 160 GB SSD/NVMe). |
| **4** | **Ancho de banda mensual** | **~38 GB / mes** (pico estimado: **4,8 Mbps**) · Provisionado: **≥ 2.000 GB / mes** | • Tráfico API/SPA: `120 usuarios × 40 peticiones/día × 25 KB × 24 días ≈ 2,9 GB/mes`.<br>• Subida/descarga de excusas y reportes PDF/XLSX: `~6,5 GB/mes`.<br>• Sincronización de respaldos diarios cifrados a copia externa (`0,8 GB/día × 30`): `~24 GB/mes` + 15 % holgura = `~38 GB/mes`. | `FT-SAB-SW-02` (≥ 2.000 GB/mes) y `FT-SAB-HW-02` (Ethernet 1 Gbps). |
| **5** | **Disponibilidad objetivo (SLA)** | **≥ 99,5 % mensual** | Fórmula de indisponibilidad máxima permitida: `(1 − 0,995) × 720 h/mes = 3,6 horas/mes` (excluyendo ventanas de mantenimiento anunciadas con 48 h de anticipación). | `FT-SAB-SW-02` (SLA ≥ 99,5 %) y `B6` ANS de G3-P2. |
| **6** | **Tiempo de respuesta y tiempos operativos QR/Biometría** | **p95 API ≤ 3,0 s** · Cotejo huella **≤ 1,5 s** · Rotación QR **15 s** · Ventana QR **10 s** | Derivado de `RNF-BIO-007` (p95 ≤ 3 s) y `RN-04` (rotación QR 15 s / ventana 10 s sincronizadas por reloj NTP del servidor `RNF-BIO-011`). | `FT-SAB-SW-01` y `FT-SAB-HW-01` (≤ 1,5 s). |
| **7** | **Continuidad: RPO y RTO de copias de seguridad** | **RPO ≤ 24 horas** · **RTO ≤ 2 horas** | Respaldo diario automático (`02:00 a. m.`) en nodo externo cifrado garantiza pérdida máxima de 1 jornada (`RPO ≤ 24 h`). Script automatizado de despliegue Docker + `pg_restore` permite restablecer operación en `< 2 horas` (`RTO ≤ 2 h`), validado en prueba mensual (`POL-DIS-02`). | `FT-SAB-SW-02` y `B6` ANS de G3-P2. |
