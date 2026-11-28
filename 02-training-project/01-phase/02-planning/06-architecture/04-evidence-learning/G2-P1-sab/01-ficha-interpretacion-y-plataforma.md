# A1 · Ficha de Interpretación del Análisis y Selección de Plataforma — SAB (v2.3)

**Producto:** G2-P1 · **Proyecto:** Sistema de Asistencia Biométrica (SAB) · **Base:** `SRS-SAB-001` v2.3 y `G1-P1`/`G1-P2`

> **Nota de transparencia (SRS v2.3, Sec. 3.1 y 3.4):** El documento `SRS-SAB-001` v2.3 aclara que la tecnología definitiva de producción y el servicio de comparación facial aún deben aprobarse formalmente por el centro antes de pasar a producción. Por lo tanto, la plataforma diseñada en G2 constituye la **propuesta técnica de diseño recomendada** por el equipo para cumplir los `100 RF` y `40 RNF`.

---

## 1. Síntesis de Requisitos Clave que Condicionan el Diseño

| Grupo de requisitos | Ejemplos críticos de `SRS-SAB-001` v2.3 | Implicación directa en el diseño |
|---|---|---|
| **Autenticación, roles y cuenta por rol** | `RF-SAB-001..005`, `069`, `095..097`; `RNF-SAB-001`, `003`, `004` | Validación obligatoria de rol (`Aprendiz`, `Instructor`, `Superadmin`) y ficha en el servidor (nunca confiar en el rol elegido en pantalla); bloqueo tras 5 fallos/15 min; sesiones inactivas de 30 min; hash `Argon2id`. |
| **Asistencia QR/Código + Facial/WebAuthn/Alternativa** | `RF-SAB-017`, `020..030`, `055..064`, `070`, `079`, `080`, `098..100`; `RN-003..006`, `015`, `021` | Patrón **Strategy** para intercambiar modalidades (`Facial`, `WebAuthn`, `Manual supervisada`) sin acoplar el núcleo; clave de idempotencia; restricción `UNIQUE (id_sesion, id_aprendiz)` en BD; reloj servidor NTP (`≤ 2 s`). |
| **Horarios sin cruces y catálogos académicos** | `RF-SAB-006..010`, `065..068`, `083`, `085..088`; `RN-026`, `027` | Servicio dedicado `ValidadorCrucesHorario` que valida solapamiento sobre ficha, instructor y ambiente antes de persistir, apoyado en restricciones de integridad en BD. |
| **Excusas, novedades, reportes y auditoría** | `RF-SAB-031..054`, `073..076`, `081`, `089..094`; `RNF-SAB-005`, `006`, `030`, `036` | Almacenamiento privado autenticado para soportes (`PDF/JPG/PNG ≤ 10 MB`), patrón **Strategy** para reportes `PDF`/`XLSX`, bitácora inmutable de solo lectura sin imágenes ni secretos. |
| **Rendimiento, portabilidad y calidad** | `RNF-SAB-007` (`p95 ≤ 3 s`), `008` (`100` concurrentes piloto / `200` ampliado), `012` (`320/768/1280 px`), `014` (`WCAG 2.1 AA`), `024` (`OpenAPI`), `031` (`Docker Compose`) | API asíncrona con documentación OpenAPI automática, frontend web responsivo, contenedores reproducibles con Docker Compose y pruebas de carga/cobertura (`≥ 80 %`). |

---

## 2. Selección y Justificación de Plataforma Tecnológica Propuesta

| Capa / Componente | Tecnología propuesta | Justificación frente a 4 condiciones reales de SAB |
|---|---|---|
| **Backend / API REST** | **Python 3.12 + FastAPI** | 1) Genera automáticamente el contrato **OpenAPI** exigido en `RNF-SAB-024`.<br>2) Soporta concurrencia asíncrona para sostener `100–200` concurrentes con `p95 ≤ 3 s` (`RNF-SAB-007/008`).<br>3) Cuenta con librerías maduras y permisivas para **WebAuthn** (`py_webauthn`), hash **Argon2id** (`argon2-cffi`) y exportación `PDF`/`XLSX`.<br>4) Facilita pruebas unitarias y cobertura `≥ 80 %` (`RNF-SAB-039`) con `pytest`. |
| **Frontend Web Responsivo** | **React 18 + TypeScript + CSS responsivo** | 1) Soporta acceso desde `320 px` hasta escritorio en Chrome, Edge, Firefox y Safari (`RNF-SAB-012/022`).<br>2) Acceso directo a las APIs estándar del navegador: `MediaDevices.getUserMedia()` (cámara con marco guiado) y `navigator.credentials` (**W3C WebAuthn**).<br>3) Facilita cumplimiento de accesibilidad **WCAG 2.1 AA** (`RNF-SAB-014`).<br>4) Tipado estático que reduce errores al consumir contratos `/api/v1`. |
| **Base de Datos Relacional** | **PostgreSQL 16** *(SQLite 3.54 para validación local en entorno formativo)* | 1) Garantiza integridad transaccional ACID y unicidad estricta `(id_sesion, id_aprendiz)` ante `100` solicitudes simultáneas (`RNF-SAB-025`).<br>2) Soporta `CHECK`, `FOREIGN KEY`, índices compuestos y validación de rangos horarios (`RN-026/027`).<br>3) Software libre sin costo de licencia (`PostgreSQL License`), ideal para entorno SENA y presupuesto Variante B.<br>4) Permite copias diarias cifradas (`pg_dump`) y restauración verificable (`RNF-SAB-028/029`). |
| **Empaquetado e Infraestructura** | **Docker Compose + Nginx (TLS 1.3) + Linux Ubuntu LTS** | Cumple exactamente `RNF-SAB-031` (despliegue reproducible en entorno limpio), garantiza HTTPS obligatorio para cámara y WebAuthn (`RNF-SAB-002`) y corre con holgura en el servidor piloto de `4 vCPU / 8 GB RAM / 80 GB SSD` (`SRS v2.3`, Sec. 3.3). |
