# A4 · Dimensionamiento de Licencias, Inventario de Dependencias y Licencia Propia
## Producto G3-P1 · Sistema de Asistencia Biométrica (SAB) · Variante B

**Autor:** `@Stivenn-lgtm`  
**Parámetros Variante B aplicados:** `120` usuarios totales (`105` aprendices + `10` instructores + `3` coordinadores + `2` administradores), `30` concurrentes pico, `2` sedes, `4` lectores biométricos (2 activos + 2 respaldo), `3` integrantes del equipo en desarrollo/soporte, TRM de referencia `COP $4.000 / USD`.

---

## 1. Dimensionamiento de Licencias de Componentes (8 Componentes ≥ 6 exigidos)

| # | Componente | Producto / Opción de referencia | Tipo de licencia | Modelo de cobro | Cantidad calculada (fórmula desde Variante B) | Costo unitario (COP, sin IVA) | Costo 12 meses (COP) | Costo 36 meses (COP) | Obligaciones de cumplimiento |
|---|---|---|---|---|---|---:|---:|---:|---|
| **1** | **Sistema operativo servidor** | Ubuntu Server 24.04 LTS | Código abierto (GPL/varias) | Gratuita (sin costo por núcleo) | `1` servidor producción (`1` por arquitectura de 2 sedes centralizada) | `$0` | `$0` | `$0` | Respetar avisos de licencia en redistribución; uso comercial/institucional permitido sin costo. |
| **2** | **Motor de base de datos** | PostgreSQL 16 | Código abierto permisiva (PostgreSQL License) | Gratuita (sin límite de usuarios/núcleos) | `1` motor centralizado (`120` usuarios / `30` concurrentes) | `$0` | `$0` | `$0` | Conservar aviso de copyright; permite uso comercial e institucional sin copyleft. |
| **3** | **Lenguaje y framework backend** | Python 3.12 + FastAPI | Código abierto permisiva (PSF / MIT) | Gratuita | `1` entorno servidor + `3` puestos de desarrollo | `$0` | `$0` | `$0` | Incluir texto de licencia MIT/PSF en documentación/repositorio; sin copyleft. |
| **4** | **Frontend y servidor proxy TLS** | React 18 + Nginx + Let's Encrypt | Código abierto permisiva (MIT / BSD-2) | Gratuita | `1` instancia SPA + `1` certificado TLS renovable | `$0` | `$0` | `$0` | Atribución de copyright MIT/BSD; renovación automática cada 90 días (ACME). |
| **5** | **SDK del lector biométrico** | SDK oficial incluido con hardware (`FT-SAB-HW-01`) | Propietaria libre de regalías (*royalty-free* con hardware) | Incluida por unidad física comprada | `2 sedes × 2 lectores (1 activo + 1 respaldo) = 4` licencias SDK | `$0` *(incluida en HW)* | `$0` | `$0` | Uso exclusivo con lectores adquiridos; prohibida ingeniería inversa y redistribución del SDK por separado. |
| **6** | **Herramienta de diseño UI / prototipos** | Figma Professional (plan equipo diseño) | Propietaria SaaS | Suscripción nominal (por editor/mes) | `1` editor activo (para mantenimiento UI de 1–2 meses iniciales o 1 anual) = `1 × 12 meses` | `$60.000 / mes` *(USD 15 × $4.000)* | `$720.000` | `$2.160.000` | Licencia nominal intransferible; no compartir credenciales; cumple uso comercial. |
| **7** | **Control de versiones y CI/CD** | GitHub Team / Actions (repos privados organización) | Propietaria SaaS | Suscripción nominal (por desarrollador/mes) | `3` desarrolladores (`3 × 12 meses = 36` licencias-mes/año) | `$16.000 / usuario-mes` *(USD 4 × $4.000)* | `$576.000` | `$1.728.000` | Respetar términos de servicio y límites de minutos CI/CD; control de acceso por cuenta individual. |
| **8** | **Dominio institucional y monitoreo uptime** | Dominio `.com` / `.org` + monitoreo SLA 99,5 % | Servicio por suscripción | Anual por dominio + plan monitoreo básico | `1` dominio + `1` monitor (cubre las `2` sedes) | `$240.000 / año` *(USD 60 × $4.000)* | `$240.000` | `$720.000` | Renovación anual obligatoria para sostener certificados TLS y medición de SLA 99,5 %. |
| | **TOTAL LICENCIAS Y SERVICIOS DE SOFTWARE** | | | | | | **`$1.536.000`** | **`$4.608.000`** | |

---

## 2. Inventario de Dependencias del Código y Compatibilidad (7 Dependencias ≥ 5 exigidas)

| # | Dependencia (paquete) | Ecosistema | Uso en SAB | Licencia | Tipo | Alerta de compatibilidad |
|---|---|---|---|---|---|---|
| 1 | `fastapi` | Python (PyPI) | API REST asíncrona y contratos OpenAPI (`RNF-BIO-024`) | **MIT** | Permisiva | Ninguna — 100 % compatible con software propietario o libre; solo requiere atribución. |
| 2 | `uvicorn` | Python (PyPI) | Servidor ASGI de alto desempeño (`RNF-BIO-007/008`) | **BSD-3-Clause** | Permisiva | Ninguna — compatible; prohibido usar nombre de autores como respaldo sin permiso. |
| 3 | `psycopg` (v3) | Python (PyPI) | Driver relacional hacia PostgreSQL 16 | **LGPL-3.0** | Copyleft débil | **Alerta controlada:** Enlace dinámico estándar como librería externa sin modificarla permite uso en software propietario sin liberar el código de SAB. |
| 4 | `argon2-cffi` | Python (PyPI) | Derivación segura de contraseñas con sal (`RNF-BIO-003`) | **MIT** | Permisiva | Ninguna — 100 % compatible; atribución en `NOTICE`. |
| 5 | `openpyxl` | Python (PyPI) | Exportación de reportes de cierre a XLSX (`RF-BIO-046`) | **MIT** | Permisiva | Ninguna — 100 % compatible. |
| 6 | `reportlab` | Python (PyPI) | Exportación de reportes de cierre a PDF (`RF-BIO-045`) | **BSD** | Permisiva | Ninguna — 100 % compatible (se usa edición open source BSD). |
| 7 | `react` | JavaScript (npm) | Interfaz web responsiva SPA (`WebAppSAB`) | **MIT** | Permisiva | Ninguna — 100 % compatible. |

> **Verificación de riesgo copyleft fuerte:** Se descartaron deliberadamente librerías bajo **GPL / AGPL** (por ejemplo librerías PDF con licencia AGPL como iText) para evitar la obligación de liberar el código propietario del cliente o incurrir en costos inesperados de licencia comercial.

---

## 3. Decisión y Justificación sobre la Licencia del Propio Software SAB

- **Decisión adoptada:** **Licencia Propietaria Institucional con Cesión Escrita de Derechos Patrimoniales al Contratante (SENA / Entidad Educativa)**, conservando los **derechos morales** irrenunciables de los autores conforme a la **Ley 23 de 1982** (art. 30) y la **Decisión Andina 351 de 1993**.
- **Justificación técnica y jurídica:**
  1. Al tratarse de un software desarrollado a la medida para control de asistencia con manejo de datos biométricos sensibles, la institución contratante requiere control exclusivo sobre el código, las políticas de seguridad y la distribución interna entre sus sedes (`2` sedes iniciales y futuras expansiones) sin obligación de publicarlo bajo copyleft.
  2. El 100 % de las dependencias inventariadas (MIT, BSD y LGPL-3.0 enlazada dinámicamente) son jurídicamente compatibles con este modelo de licenciamiento propietario sin exigir pagos de regalías ni liberación forzada del código fuente.
  3. El código fuente, esquema SQL y documentación se entregarán acompañados de un archivo `THIRD_PARTY_NOTICES.md` con las atribuciones requeridas por MIT y BSD.
