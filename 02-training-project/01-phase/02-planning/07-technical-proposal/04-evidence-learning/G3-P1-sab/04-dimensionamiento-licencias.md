# A4 · Dimensionamiento de Licencias, Inventario de Dependencias y Licencia Propia — SAB (v2.3)

**Producto:** G3-P1 · **Variante B:** `120` usuarios totales, `30` concurrentes pico, `2` sedes, equipo de `3` desarrolladores, TRM `$4.000 COP/USD`.

---

## 1. Tabla de Dimensionamiento de Licencias (`8` Componentes ≥ `6` Exigidos)

| # | Componente | Tipo de licencia | Modelo de cobro | Fórmula y cantidad calculada (Variante B) | Costo Año 1 (COP, sin IVA) | Costo 36m (COP, sin IVA) | Obligación de cumplimiento |
|---|---|---|---|---|---:|---:|---|
| 1 | **Sistema Operativo Servidor** (Ubuntu Server 24.04 LTS) | Software libre (GPL/OSS) | Gratuito | `1` servidor productivo VPS (soporta `30` concurrentes pico y `100` piloto) | `$0` | `$0` | Usar distribución oficial con actualizaciones de seguridad; no redistribuir kernels modificados sin fuente. |
| 2 | **Base de Datos** (PostgreSQL 16) | Open source permisiva (`PostgreSQL License`) | Gratuito (por servidor) | `1` instancia productiva + respaldo diario cifrado | `$0` | `$0` | Conservar aviso de copyright en documentación técnica; sin copyleft ni pago por núcleos. |
| 3 | **Lenguaje y Framework Backend** (Python 3.12 + FastAPI) | Open source permisiva (`PSF` / `MIT`) | Gratuito | `1` backend contenerizado en Docker Compose | `$0` | `$0` | Incluir licencia `MIT`/`PSF` en `THIRD_PARTY_NOTICES.md`. |
| 4 | **Framework Frontend** (React 18 + TypeScript) | Open source permisiva (`MIT` / `Apache-2.0`) | Gratuito | `1` aplicación web SPA (`120` usuarios finales sin costo por asiento) | `$0` | `$0` | Mantener avisos de atribución `MIT`/`Apache-2.0`; uso comercial permitido. |
| 5 | **Herramienta de Diseño UI** (Figma Professional) | Propietaria SaaS | Suscripción nominal (por editor) | `1` diseñador × `12` meses (`USD 15/mes × $4.000 = $60.000/mes`) | `$720.000` | `$2.160.000` | No usar cuenta educativa en oferta comercial; respetar límite de editores nominales. |
| 6 | **Control de Versiones y CI/CD** (GitHub Team) | Propietaria SaaS | Suscripción nominal (por desarrollador) | `3` desarrolladores × `12` meses = `36` dev-mes (`USD 4/mes × $4.000 = $16.000`) | `$576.000` | `$1.728.000` | Cumplir términos comerciales de repositorios privados y cuota de Actions CI (`RNF-SAB-018`). |
| 7 | **Dominio Institucional + Monitoreo SLA + SMTP** | Servicio comercial suscripción | Suscripción anual por dominio | `1` dominio + certificado Let's Encrypt (`$0`) + monitoreo SLA `99,5 %` y envío SMTP | `$240.000` | `$720.000` | Renovar anualmente dominio y certificado TLS automático cada 90 días (`RNF-SAB-002`). |
| 8 | **Servicio API de Cotejo Facial 1:1** *(candidato: AWS Rekognition / equivalente)* | Propietaria SaaS (pago por uso) | Consumo por transacción (cotejos/mes) | `120` usuarios × `25` sesiones/mes + `60 %` margen pruebas/reintentos ≈ `5.000` cotejos/mes (`USD 15/mes × $4.000 = $60.000/mes`) | `$720.000` | `$2.160.000` | Firmar contrato de transmisión de datos (Decreto 1074 de 2015), no retener imágenes y validar umbrales antes de producción (`RNF-SAB-033`). |
| | **TOTAL LICENCIAS Y SERVICIOS SAAS** | | | *(Nota: VPS Cloud se presupuesta en Infraestructura Nube)* | **`$2.256.000`** | **`$6.768.000`** | |

---

## 2. Inventario de Dependencias del Código (`8` Dependencias ≥ `5` Exigidas)

| # | Dependencia | Capa | Función en SAB v2.3 | Licencia | Alerta de compatibilidad |
|---|---|---|---|---|---|
| 1 | `fastapi` | Backend | API REST `/api/v1` y generación automática OpenAPI (`RNF-SAB-024`) | `MIT` | Ninguna (permisiva; atribución en avisos). |
| 2 | `uvicorn` | Backend | Servidor ASGI asíncrono de alto desempeño | `BSD-3-Clause` | Ninguna (permisiva). |
| 3 | `psycopg` | Backend | Conector nativo PostgreSQL 16 con pool | `LGPL-3.0` | Enlace dinámico estándar como paquete externo sin modificar su fuente: compatible con software propietario. |
| 4 | `argon2-cffi` | Backend | Hash de contraseñas Argon2id con sal (`RNF-SAB-003`) | `MIT` | Ninguna (permisiva). |
| 5 | `webauthn` (`py_webauthn`) | Backend | Verificación en servidor de credenciales **W3C WebAuthn** (`RF-SAB-024`) | `BSD-3-Clause` | Ninguna (permisiva). |
| 6 | `reportlab` | Backend | Exportación de reportes de sesión en `PDF` (`RF-SAB-045`) | `BSD` | Ninguna (permisiva). |
| 7 | `openpyxl` | Backend | Exportación de reportes de sesión y consolidados en `XLSX` (`RF-SAB-046/075`) | `MIT` | Ninguna (permisiva). |
| 8 | `react` + `@simplewebauthn/browser` | Frontend | Interfaz responsiva y diálogo WebAuthn del navegador | `MIT` | Ninguna (permisiva). |

*Resultado del análisis copyleft:* **Cero** librerías `GPL v3` ni `AGPL v3` enlazadas al código propio; no existen costos de reemplazo por conflicto de licencia.

---

## 3. Decisión sobre la Licencia del Software Propio (SAB)
Se define **licencia propietaria a la medida con cesión expresa y escrita de derechos patrimoniales al contratante** (SENA CIES) una vez completados los pagos pactados, conforme a la **Ley 23 de 1982** y la **Decisión Andina 351 de 1993**:
- El contratante adquiere la titularidad patrimonial para usar, mantener, adaptar y desplegar SAB en sus sedes (Comercio, Industria u otras sedes/colegios institucionales) sin pagar regalías por usuario.
- El equipo autor conserva sus **derechos morales** irrenunciables (reconocimiento de autoría).
- Se entrega el archivo `THIRD_PARTY_NOTICES.md` con las licencias de las dependencias permisivas utilizadas.
