# A2 · Fichas Técnicas Diligenciadas (4 Fichas · 2 Software/Servicio + 2 Hardware/Infraestructura)
## Producto G3-P1 · Sistema de Asistencia Biométrica (SAB) · Variante B

**Autor:** `@Stivenn-lgtm`  
**Parámetros de Variante B aplicados:** `120` usuarios totales · `30` usuarios concurrentes (pico) · `2` sedes (Comercio e Industria, Neiva) · Disponibilidad objetivo `99,5 % mensual` · Tope presupuesto primer año `COP $70.000.000`.  
**Cumplimiento de neutralidad:** Ninguna ficha exige marca o modelo comercial como requisito obligatorio. Todas emplean el formato de 14 campos de [01-formato-ficha-tecnica.md](./01-formato-ficha-tecnica.md) e incluyen **7 características técnicas medibles** cada una (mínimo exigido: 6).

---

## Ficha 1 (Software Propio) · `FT-SAB-SW-01` — Sistema de Asistencia Biométrica (SAB)

| # | Campo | Especificación |
|---|---|---|
| 1 | **Código de ficha** | `FT-SAB-SW-01` |
| 2 | **Versión y fecha** | `v1.0 · 2026-11-27` |
| 3 | **Nombre del bien o servicio** | Aplicación Web de Gestión de Asistencia Biométrica y QR Dinámico (SAB) |
| 4 | **Categoría** | Software propio (desarrollo a la medida — 3 capas + API REST) |
| 5 | **Descripción funcional y propósito** | Solución web responsiva cliente-servidor para sustituir el llamado a lista manual en las 2 sedes de Neiva (Comercio e Industria), con doble verificación huella + QR rotativo, incidencias, contingencia manual, excusas, reportes PDF/XLSX, auditoría y baja biométrica al egreso. |
| 6 | **Cantidad y unidad de medida** | `1` sistema de software completo (módulos web + API REST + esquema relacional 14 tablas) |
| 7 | **Características técnicas medibles (7)** | *(Ver tabla medible debajo)* |
| 8 | **Normas y estándares aplicables** | Ley 1581 de 2012 y Decreto 1074 de 2015, Ley 23 de 1982, Decisión Andina 351 de 1993, ISO/IEC 25010:2023, ISO/IEC 27001:2022, WCAG 2.2 nivel AA. |
| 9 | **Compatibilidad e interoperabilidad** | Navegadores Chromium/Firefox/Safari actualizados (escritorio y móvil Android/iOS), API REST JSON versionada `/api/v1` (OpenAPI 3.1), motor SQL relacional compatible con SQL ANSI y contrato mTLS para lector biométrico. |
| 10 | **Licenciamiento y propiedad** | Desarrollo a la medida con cesión escrita de derechos patrimoniales al cliente/institución; dependencias externas 100 % permisivas (MIT/BSD). |
| 11 | **Garantía y soporte técnico** | Garantía de corrección de defectos por `6` meses tras puesta en marcha; soporte correctivo nivel 1 y 2 según ANS (`4 h` críticos, `24 h` mayores). |
| 12 | **Criterios de aceptación en recepción** | Ejecución exitosa del 100 % de los 12 casos de prueba prioritarios del SRS (`CP-01` a `CP-12`), prueba de carga con `30` usuarios concurrentes y auditoría de cero datos biométricos en reportes/logs. |
| 13 | **Trazabilidad SAB y Variante B** | `RF-BIO-001` a `054`, `RNF-BIO-001` a `024`, Variante B (`120` usuarios, `30` concurrentes, `2` sedes, `99,5 %`). |
| 14 | **Observaciones y restricciones** | Excluye geolocalización GPS, reconocimiento facial productivo e integración nativa con Sofía Plus en esta v1.0. |

| Parámetro | Valor exigido | Unidad | Método objetivo de verificación |
|---|---:|---|---|
| Capacidad total de cuentas activas | ≥ 120 | usuarios registrados | Prueba funcional de carga de 120 cuentas activas en 2 sedes (`CP-01`). |
| Concurrencia simultánea sin degradación | ≥ 30 | usuarios concurrentes | Prueba de carga con herramienta k6/Locust simulando 30 marcaciones simultáneas. |
| Tiempo de respuesta percentil 95 (consultas simples) | ≤ 3,0 | segundos | Reporte p95 de prueba de rendimiento excluyendo tiempo del lector físico (`RNF-BIO-007`). |
| Intervalo de rotación automática del código QR | 15 (configurable) | segundos | Verificación con reloj NTP del servidor y prueba negativa de QR vencido (`CP-04`). |
| Ventana de lectura QR habilitada tras huella | 10 (configurable) | segundos | Prueba funcional cronometrada verificando rechazo al segundo 11 (`RF-BIO-027`). |
| Límite de intentos fallidos antes de incidencia | 3 (configurable) | intentos consecutivos | Prueba `CP-05`: al 3.er fallo se bloquea el flujo y se crea registro en `incidencia`. |
| Derivación segura de contraseñas y cifrado de tránsito | Argon2id + sal / TLS 1.3 | estándar criptográfico | Inspección de base de datos (`$argon2id$`) y escaneo SSL/TLS en puerto 443 (`RNF-BIO-002/003`). |

---

## Ficha 2 (Software / Servicio Infraestructura) · `FT-SAB-SW-02` — Servicio de Alojamiento en la Nube y Motor de Base de Datos Relacional

| # | Campo | Especificación |
|---|---|---|
| 1 | **Código de ficha** | `FT-SAB-SW-02` |
| 2 | **Versión y fecha** | `v1.0 · 2026-11-27` |
| 3 | **Nombre del bien o servicio** | Servicio de Servidor Virtual Privado (VPS / Cloud Compute) con Motor de Base de Datos Relacional ACID y Respaldo Automatizado |
| 4 | **Categoría** | Software / Servicio de infraestructura en la nube |
| 5 | **Descripción funcional y propósito** | Proveer el entorno de ejecución seguro de producción para el Proxy TLS, la API SAB (Python/FastAPI), el motor relacional PostgreSQL 16 (14 tablas 3FN) y el almacenamiento cifrado de soportes de excusas y respaldos para las 2 sedes de la Variante B. |
| 6 | **Cantidad y unidad de medida** | `1` instancia de producción + `1` volumen de respaldos externos contratados por `36` meses (horizonte TCO) |
| 7 | **Características técnicas medibles (7)** | *(Ver tabla medible debajo)* |
| 8 | **Normas y estándares aplicables** | ISO/IEC 27001:2022, SOC 2 Tipo II, Ley 1581 de 2012 (transmisión/alojamiento seguro con cláusula de encargado de tratamiento). |
| 9 | **Compatibilidad e interoperabilidad** | Sistema operativo Linux 64 bits (soporte Docker/OCI), PostgreSQL 16+, NTP (UDP 123), TLS 1.3 (puerto 443) y red privada interna para BD (puerto 5432). |
| 10 | **Licenciamiento y propiedad** | Suscripción mensual de infraestructura IaaS/PaaS + software base de código abierto (Linux + PostgreSQL, costo licencia \$0). |
| 11 | **Garantía y soporte técnico** | Acuerdo de nivel de servicio (SLA) del proveedor ≥ `99,5 %` mensual, soporte técnico 24/7 por ticket y consola de monitoreo. |
| 12 | **Criterios de aceptación en recepción** | Despliegue exitoso del contenedor API + script SQL de 14 tablas sin errores, certificado HTTPS activo, verificación de backup automático y restauración de prueba. |
| 13 | **Trazabilidad SAB y Variante B** | `RNF-BIO-002`, `004`, `007`, `008`, `009`, `010`, `011`, Variante B (`99,5 %`, `30` concurrentes). |
| 14 | **Observaciones y restricciones** | El puerto de base de datos (`5432`) no debe quedar expuesto a Internet público; acceso restringido a red privada/firewall. |

| Parámetro | Valor exigido | Unidad | Método objetivo de verificación |
|---|---:|---|---|
| Capacidad de cómputo asignada | ≥ 4 | vCPU | Consulta del hipervisor (`nproc`) y ficha contractual del plan contratado. |
| Memoria RAM dedicada | ≥ 8 | GB | Verificación de sistema (`free -h`) bajo carga de 30 usuarios concurrentes. |
| Almacenamiento sólido rápido (SSD/NVMe) | ≥ 160 | GB | Verificación de disco (`df -h`) garantizando margen para 36 meses de operación. |
| Disponibilidad mensual garantizada (SLA) | ≥ 99,5 | % mensual (≤ 3,6 h/mes caído) | Reporte mensual de monitor externo `/health` cada 60 segundos. |
| Transferencia mensual de datos (ancho de banda) | ≥ 2.000 | GB / mes | Panel de métricas del proveedor verificando margen > 10× el tráfico proyectado. |
| Punto objetivo de recuperación (RPO) de respaldos | ≤ 24 | horas | Verificación de ejecución automática diaria (`02:00 a. m.`) con hash SHA-256. |
| Tiempo objetivo de recuperación (RTO) | ≤ 2 | horas | Acta de prueba mensual de restauración completa en instancia alterna. |

---

## Ficha 3 (Hardware) · `FT-SAB-HW-01` — Lector Biométrico Óptico USB de Huella Digital

| # | Campo | Especificación |
|---|---|---|
| 1 | **Código de ficha** | `FT-SAB-HW-01` |
| 2 | **Versión y fecha** | `v1.0 · 2026-11-27` |
| 3 | **Nombre del bien o servicio** | Lector Biométrico Óptico USB de Huella Digital con SDK Documentado |
| 4 | **Categoría** | Hardware especializado de captura biométrica |
| 5 | **Descripción funcional y propósito** | Capturar la huella digital del aprendiz en el ambiente de formación y entregar al adaptador biométrico de SAB una plantilla protegida/resultado de cotejo para cumplir la doble validación (`RN-03`), cubriendo las 2 sedes de la Variante B con unidad de respaldo. |
| 6 | **Cantidad y unidad de medida** | `4` unidades (2 lectores activos — 1 por sede — + 2 unidades de respaldo operativo ante fallos) |
| 7 | **Características técnicas medibles (7)** | *(Ver tabla medible debajo)* |
| 8 | **Normas y estándares aplicables** | ISO/IEC 19794-2 o ANSI/INCITS 378 (interoperabilidad de plantillas de minucias), USB 2.0/3.0, CE / FCC. |
| 9 | **Compatibilidad e interoperabilidad** | Compatible con Windows 10/11 y Linux 64 bits; debe incluir SDK oficial documentado con API en C/C++, Java o Python/HTTP local (`RNF-BIO-022`). |
| 10 | **Licenciamiento y propiedad** | Adquisición de hardware con licencia libre de regalías (royalty-free) para uso del SDK de captura/cotejo en las estaciones del proyecto. |
| 11 | **Garantía y soporte técnico** | Garantía comercial mínima de `12` meses por defectos de fabricación con reposición en ≤ `5` días hábiles. |
| 12 | **Criterios de aceptación en recepción** | Prueba de enrolamiento y 20 verificaciones consecutivas (10 válidas + 10 inválidas) integradas al adaptador biométrico de SAB (`CP-03`, `RNF-BIO-022`). |
| 13 | **Trazabilidad SAB y Variante B** | `RF-BIO-017`, `024`, `025`, `RNF-BIO-004`, `022`, Riesgo `R-01`, Variante B (`2` sedes). |
| 14 | **Observaciones y restricciones** | No se exige marca comercial; cualquier fabricante que cumpla las 7 características medibles y provea SDK sin regalías es elegible. |

| Parámetro | Valor exigido | Unidad | Método objetivo de verificación |
|---|---:|---|---|
| Resolución óptica de captura | ≥ 500 | DPI (puntos por pulgada) | Hoja de especificaciones del fabricante y verificación de metadatos de captura del SDK. |
| Tasa de falsa aceptación (FAR) | ≤ 0,001 | % | Documentación de certificación del sensor y prueba de rechazo con huellas no registradas. |
| Tasa de falso rechazo (FRR) | ≤ 0,1 | % | Prueba piloto con 20 capturas válidas verificando reconocimiento exitoso. |
| Tiempo de captura y cotejo 1:1 | ≤ 1,5 | segundos | Cronometraje desde colocación de dedo hasta respuesta booleana en el agente local. |
| Interfaz de conexión física | USB 2.0 o superior | estándar puerto | Inspección física y conexión directa plug-and-play en estación de aula. |
| Formato de salida de plantilla | ISO/IEC 19794-2 o ANSI 378 | estándar biométrico | Validación técnica del payload devuelto por el SDK (sin exigir imagen cruda persistida). |
| Rango de temperatura de operación | 0 a 45 | °C | Ficha del fabricante compatible con clima cálido de Neiva (28–38 °C ambiente). |

---

## Ficha 4 (Hardware / Infraestructura Local) · `FT-SAB-HW-02` — Estación de Trabajo de Aula para Operación Biométrica y Proyección QR

| # | Campo | Especificación |
|---|---|---|
| 1 | **Código de ficha** | `FT-SAB-HW-02` |
| 2 | **Versión y fecha** | `v1.0 · 2026-11-27` |
| 3 | **Nombre del bien o servicio** | Computador de Estación de Aula (Escritorio o Portátil Corporativo) con Salida de Video para Proyección QR |
| 4 | **Categoría** | Hardware / Infraestructura local de sede |
| 5 | **Descripción funcional y propósito** | Operar como Nodo Estación Biométrica en cada una de las 2 sedes (Comercio e Industria de Neiva), ejecutando el Agente SDK Local conectado al lector de huella y el navegador del instructor para proyectar el código QR rotativo cada 15 s. |
| 6 | **Cantidad y unidad de medida** | `2` unidades (`1` estación dedicada por sede según Variante B) |
| 7 | **Características técnicas medibles (7)** | *(Ver tabla medible debajo)* |
| 8 | **Normas y estándares aplicables** | IEEE 802.3 (Ethernet), IEEE 802.11ac/ax (Wi-Fi), HDMI 1.4+, certificación energética Energy Star o equivalente. |
| 9 | **Compatibilidad e interoperabilidad** | Sistema operativo Windows 11 Pro o Linux 64 bits compatible con el SDK del lector (`FT-SAB-HW-01`), navegador actualizado y video beam/pantalla del ambiente. |
| 10 | **Licenciamiento y propiedad** | Propiedad de equipo con sistema operativo preinstalado legalmente licenciado (OEM o Linux LTS). |
| 11 | **Garantía y soporte técnico** | Garantía comercial mínima de `12` meses en centro de servicio en Colombia. |
| 12 | **Criterios de aceptación en recepción** | Encendido, conexión estable a red institucional, proyección QR sin parpadeo a 1080p y comunicación mTLS (`8443`) entre Agente SDK y API SAB. |
| 13 | **Trazabilidad SAB y Variante B** | `RF-BIO-018`, `020`, `021`, `024`, `RNF-BIO-012`, `022`, Variante B (`2` sedes). |
| 14 | **Observaciones y restricciones** | Especificación neutra sin marca; en caso de que el SENA aporte computadores existentes que cumplan estos mínimos, el rubro se documenta como recurso existente o adquisición según comparativo B1. |

| Parámetro | Valor exigido | Unidad | Método objetivo de verificación |
|---|---:|---|---|
| Núcleos de procesador (arquitectura x86_64) | ≥ 4 | núcleos físicos | Verificación en información del sistema operativo (`msinfo32` / `lscpu`). |
| Memoria RAM instalada | ≥ 8 | GB DDR4/DDR5 | Inspección de propiedades del sistema en recepción. |
| Capacidad de almacenamiento sólido (SSD) | ≥ 256 | GB | Verificación de unidad de disco en administrador de discos. |
| Puertos USB disponibles para periféricos | ≥ 3 | puertos USB-A/C | Inspección física verificando conexión simultánea de lector huella + teclado/ratón. |
| Conectividad de red | ≥ 1.000 Mbps Ethernet + Wi-Fi 5/6 | estándar de red | Prueba de enlace cableado e inalámbrico contra la API HTTPS. |
| Resolución de salida de video (HDMI) | ≥ 1920 × 1080 | píxeles (Full HD) | Prueba de proyección de QR dinámico legible a 4 metros de distancia. |
| Garantía de fabricante/distribuidor | ≥ 12 | meses | Certificado escrito de garantía y factura con serial del equipo. |
