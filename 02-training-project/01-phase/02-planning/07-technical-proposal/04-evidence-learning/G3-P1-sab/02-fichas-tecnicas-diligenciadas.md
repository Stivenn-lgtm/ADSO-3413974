# A2 · Fichas Técnicas Diligenciadas (`4` Fichas Neutras · `7` Características Medibles c/u) — SAB (v2.3)

**Producto:** G3-P1 · **Variante B:** `120` usuarios totales, `30` usuarios concurrentes pico, `2` sedes (Comercio e Industria Neiva), disponibilidad `99,5 %` mensual.  
*Todas las fichas usan exactamente el formato de 14 campos de `01-formato-ficha-tecnica.md` y no exigen marcas ni modelos comerciales.*

---

## Ficha 1 (`FT-SAB-SW-01`) · Aplicación Web Sistema de Asistencia Biométrica (SAB — Software Propio)

| Campo | Especificación |
|---|---|
| **01. Código** | `FT-SAB-SW-01` |
| **02. Nombre** | Aplicación Web Sistema de Asistencia Biométrica (SAB) |
| **03. Categoría** | Software a la medida (propio del proyecto) |
| **04. Versión / Fecha** | `v2.3` — `2026-11-27` |
| **05. Descripción** | Plataforma web responsiva para control de asistencia por QR/código manual + verificación facial guiada/WebAuthn/alternativa supervisada, horarios sin cruces, incidencias, excusas, novedades, reportes PDF/XLSX y auditoría para `3` roles (`Aprendiz`, `Instructor`, `Superadmin`). |
| **06. Cantidad / Unidad** | `1` sistema integral desplegado para `2` sedes (`120` usuarios totales, `30` concurrentes pico). |
| **07. Características medibles (7)** | 1. **Latencia API ordinaria:** `p95 ≤ 3,0 segundos` — *Verificación:* prueba de carga con `30` concurrentes (y piloto `100`).<br>2. **Unicidad bajo concurrencia:** `0` registros duplicados ante `100` envíos simultáneos — *Verificación:* prueba automatizada `CQ-025`.<br>3. **Rotación y vigencia de códigos:** QR `15 s`, código manual `60 s` y ventana identidad `60 s` configurables sin recompilar — *Verificación:* prueba con reloj controlado (`CQ-019`).<br>4. **Adaptación responsiva:** sin desbordamiento horizontal en `320 px`, `768 px` y `1280 px` — *Verificación:* inspección en 4 navegadores (`CQ-012`).<br>5. **Accesibilidad:** cumplimiento `WCAG 2.1 nivel AA` en flujos críticos — *Verificación:* auditoría automática y manual (`CQ-014`).<br>6. **Cobertura de pruebas:** `≥ 80 %` de cobertura de ramas en reglas críticas (`100` CP definidos) — *Verificación:* reporte `pytest-cov` (`CQ-039`).<br>7. **Límite de soportes:** validación estricta `PDF/JPG/PNG` hasta `10 MB` con descarga autenticada — *Verificación:* prueba de archivo ejecutable y acceso cruzado (`CP-041/081`). |
| **08. Compatibilidad** | Chrome, Edge, Firefox y Safari vigentes sobre `HTTPS`; API REST `/api/v1` documentada en `OpenAPI 3.1`; empaquetado en `Docker Compose`. |
| **09. Normas** | Ley 1581 de 2012, Decreto 1074 de 2015, Ley 23 de 1982, Decisión Andina 351 de 1993, W3C WebAuthn Level 2, WCAG 2.1 AA, ISO/IEC 25010. |
| **10. Seguridad** | RBAC en servidor, hash Argon2id, bloqueo 5 fallos/15 min, expiración sesión 30 min, cero imágenes faciales ni secretos en logs/reportes. |
| **11. Entrega** | Repositorio Git documentado, `docker-compose.yml`, migraciones BD 3FN (`21` tablas) y manuales. |
| **12. Garantía** | `6` meses de garantía correctiva sin costo desde el acta de aceptación. |
| **13. Soporte** | `12` meses de soporte bajo ANS incluidos en el Año 1. |
| **14. Observaciones** | Excluye GPS, vigilancia continua, app nativa e integración con SOFIA Plus. |

---

## Ficha 2 (`FT-SAB-SW-02`) · Infraestructura Cloud VPS + Servicio de Cotejo Facial API

| Campo | Especificación |
|---|---|
| **01. Código** | `FT-SAB-SW-02` |
| **02. Nombre** | Servidor Virtual Privado (VPS) con Respaldos Cifrados y Servicio API de Cotejo Facial 1:1 |
| **03. Categoría** | Servicio en la nube (IaaS + API administrada) |
| **04. Versión / Fecha** | `v2.3` — `2026-11-27` |
| **05. Descripción** | Alojamiento productivo de los contenedores Docker (`Nginx`, `FastAPI`, `PostgreSQL 16`), almacenamiento privado cifrado de soportes/backups y servicio externo candidato para cotejo facial 1:1. |
| **06. Cantidad / Unidad** | `1` instancia productiva VPS + `1` servicio API de cotejo facial por `12` meses (proyección `36` meses). |
| **07. Características medibles (7)** | 1. **Cómputo mínimo VPS:** `≥ 4 vCPU` dedicados/compartidos de alto desempeño — *Verificación:* consola del proveedor y comando `nproc`.<br>2. **Memoria RAM:** `≥ 8 GB` — *Verificación:* comando `free -h` al recibir el servidor.<br>3. **Almacenamiento SSD/NVMe:** `≥ 80 GB` (recomendado `160 GB NVMe`) + `≥ 50 GB` almacenamiento de objetos privado — *Verificación:* comando `df -h`.<br>4. **Disponibilidad contractual:** `≥ 99,5 %` mensual (`≤ 3,6 h/mes` de caída) — *Verificación:* monitoreo HTTP externo mensual.<br>5. **Copias de seguridad:** respaldo diario automático cifrado (`RPO ≤ 24 h`, `RTO ≤ 4 h`; ajustable a `RPO ≤ 12 h`) — *Verificación:* prueba de restauración documentada.<br>6. **Cotejo facial 1:1:** capacidad `≥ 5.000` comparaciones/mes sobre `HTTPS TLS 1.3` sin retención permanente de imágenes en el proveedor — *Verificación:* documentación contractual y pruebas controladas (`RNF-SAB-033`).<br>7. **Transferencia de red:** `≥ 2 TB/mes` con IP fija y soporte IPv4/HTTPS — *Verificación:* panel del proveedor. |
| **08. Compatibilidad** | Linux Ubuntu LTS 24.04 con Docker Engine/Compose; API facial consumible por REST JSON desde Python. |
| **09. Normas** | Ley 1581 de 2012 y Decreto 1074 de 2015 (contrato de transmisión de datos como encargado), ISO/IEC 27001. |
| **10. Seguridad** | Firewall de red privada para puerto `5432`, cifrado de discos/backups en reposo, TLS 1.3 obligatorio. |
| **11. Entrega** | Aprovisionamiento verificado en Sprint 1 con acceso por llave SSH y monitoreo activo. |
| **12. Garantía** | Créditos de servicio según SLA del proveedor (`≥ 99,5 %`). |
| **13. Soporte** | Mesa de soporte técnico del proveedor `24×7` para incidentes de infraestructura. |
| **14. Observaciones** | Conforme a `SRS v2.3`, el servicio facial definitivo requiere aprobación institucional previa; puede desactivarse por `RF-SAB-070` operando con WebAuthn y alternativa supervisada. |

---

## Ficha 3 (`FT-SAB-HW-01`) · Cámara Web Full HD USB para Estación de Aula

| Campo | Especificación |
|---|---|
| **01. Código** | `FT-SAB-HW-01` |
| **02. Nombre** | Cámara Web Full HD USB Estándar UVC para Verificación Facial Guiada en Computador |
| **03. Categoría** | Hardware periférico (reemplaza lectores de huella USB al alinearse con `SRS v2.3`) |
| **04. Versión / Fecha** | `v2.3` — `2026-11-27` |
| **05. Descripción** | Periférico de captura de video en computador de aula para aprendices que validan asistencia mediante **código manual + cámara** (`SRS v2.3`, Sec. 2.4) cuando no usan teléfono personal. |
| **06. Cantidad / Unidad** | `4` unidades (`2` activas — 1 por sede Comercio e Industria — + `2` unidades de respaldo inmediato). |
| **07. Características medibles (7)** | 1. **Resolución de video:** `≥ 1920 × 1080 px` (Full HD 1080p) — *Verificación:* prueba en navegador vía `getUserMedia()` sin deformación (`RF-SAB-099`).<br>2. **Velocidad de fotogramas:** `≥ 30 fps` a 1080p — *Verificación:* diagnóstico de captura en Chrome/Edge.<br>3. **Campo de visión (FOV):** entre `70°` y `90°` para encuadre individual sin captar terceros — *Verificación:* ficha del fabricante y prueba de marco guiado.<br>4. **Corrección automática de iluminación:** balance automático en baja luz (`≥ 50 lux`) — *Verificación:* prueba en aula real.<br>5. **Interfaz y estándar:** USB 2.0/3.0 estándar **UVC** (*plug-and-play* sin drivers propietarios) — *Verificación:* reconocimiento nativo en Windows/Linux.<br>6. **Indicador físico de privacidad:** LED indicador de cámara activa + obturador físico de lente — *Verificación:* inspección visual al recibir.<br>7. **Longitud de cable y montaje:** cable `≥ 1,5 metros` con clip universal para monitor/trípode — *Verificación:* medición física en entrega. |
| **08. Compatibilidad** | Compatible con `MediaDevices.getUserMedia()` en Chrome, Edge, Firefox y Safari sobre Windows 10/11 y Linux. |
| **09. Normas** | Estándar USB Video Class (UVC 1.1/1.5), certificaciones FCC/CE y privacidad por diseño (`RF-SAB-064`). |
| **10. Seguridad** | Obturador físico cuando no está en uso y LED visible que alerta al usuario cuando la cámara se activa. |
| **11. Entrega** | Entrega física sellada y probada en las sedes Comercio e Industria de Neiva. |
| **12. Garantía** | `≥ 12` meses contra defectos de fábrica con reposición en `≤ 5` días hábiles. |
| **13. Soporte** | Sustitución inmediata mediante las 2 unidades de respaldo en sitio. |
| **14. Observaciones** | No almacena imágenes internamente; solo transmite video en vivo al navegador con permiso explícito del usuario. |

---

## Ficha 4 (`FT-SAB-HW-02`) · Estación de Trabajo de Aula (Punto de Proyección y Registro en PC)

| Campo | Especificación |
|---|---|
| **01. Código** | `FT-SAB-HW-02` |
| **02. Nombre** | Computador de Escritorio / Portátil Institucional de Aula para Gestión de Sesiones y Registro |
| **03. Categoría** | Hardware / Infraestructura en sede |
| **04. Versión / Fecha** | `v2.3` — `2026-11-27` |
| **05. Descripción** | Equipo base por sede para que el instructor abra sesiones, proyecte el QR rotativo (`15 s`) / código manual (`60 s`) y brinde punto de registro con cámara a aprendices sin teléfono móvil. |
| **06. Cantidad / Unidad** | `2` equipos (`1` para Sede Comercio y `1` para Sede Industria, Neiva). |
| **07. Características medibles (7)** | 1. **Procesador:** arquitectura x64 de `≥ 4` núcleos físicos / `8` hilos y frecuencia base `≥ 2,0 GHz` — *Verificación:* información del sistema del SO.<br>2. **Memoria RAM:** `≥ 8 GB DDR4/DDR5` expandible — *Verificación:* administrador de tareas / `dmidecode`.<br>3. **Almacenamiento:** unidad SSD NVMe `≥ 256 GB` — *Verificación:* administrador de discos.<br>4. **Conectividad de red:** Ethernet `1 Gbps` + Wi-Fi doble banda (`802.11ac/ax`) — *Verificación:* prueba de enlace en aula.<br>5. **Salidas de video y puertos:** `≥ 1` HDMI para proyector/TV de aula + `≥ 3` puertos USB — *Verificación:* inspección física.<br>6. **Seguridad hardware:** módulo `TPM 2.0` habilitado (permite autenticador de plataforma WebAuthn) — *Verificación:* consola `tpm.msc` o `/dev/tpm0`.<br>7. **Sistema operativo:** Linux Ubuntu LTS o Windows 11 Pro preinstalado y licenciado — *Verificación:* estado de licencia y navegador actualizado. |
| **08. Compatibilidad** | Compatible con navegadores Chrome/Edge/Firefox, proyector institucional HDMI y cámara USB UVC (`FT-SAB-HW-01`). |
| **09. Normas** | Eficiencia energética ENERGY STAR / certificaciones de seguridad eléctrica vigentes. |
| **10. Seguridad** | Cifrado de disco local, cuentas separadas sin privilegios de administrador para uso en aula y bloqueo automático de pantalla. |
| **11. Entrega** | Instalados, actualizados y probados con la cámara y el acceso HTTPS a SAB en ambas sedes. |
| **12. Garantía** | `≥ 12` meses de garantía en sitio o reposición en `≤ 5` días hábiles. |
| **13. Soporte** | Cubierto por garantía de hardware y soporte operativo de Año 1. |
| **14. Observaciones** | Los teléfonos personales de aprendices se operan bajo esquema BYOD (excluidos de compra); los proyectores de aula se asumen existentes en sede. |
