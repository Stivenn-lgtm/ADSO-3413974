# A6 · Vista de Despliegue — SAB (v2.3)

**Producto:** G2-P1 · **Diagrama:** [05-vista-despliegue.svg](./05-vista-despliegue.svg) · **Fuente editable:** [05-vista-despliegue.drawio](./05-vista-despliegue.drawio)

> **Ajuste clave frente a la versión anterior:** Al alinear con `SRS-SAB-001` v2.3, se eliminó el nodo de «Lector biométrico USB de huella + Agente SDK local» (no respaldado en v2.3) y se reflejó la topología real basada en **navegador web sobre HTTPS con cámara guiada / WebAuthn**, **servidor Docker Compose (4 vCPU, 8 GB RAM, ≥ 80 GB SSD)**, **PostgreSQL 16 + almacenamiento privado cifrado** y **servicios externos (cotejo facial candidato y SMTP)**.

---

## 1. Nodos Físicos/Virtuales, Artefactos y Protocolos

| # | Nodo de despliegue | Especificación base (`SRS v2.3` Sec. 3.3) | Artefactos desplegados | Protocolo y puerto |
|---|---|---|---|---|
| **1** | **Nodo Cliente (PC de aula / Móvil aprendiz)** | Navegador vigente (Chrome, Edge, Firefox, Safari), vista `≥ 320 px`; en PC de aula: cámara web Full HD USB + proyector opcional para QR/código. | `WebAppSAB` (SPA React/TS), acceso `getUserMedia()` (cámara con permiso explícito) y `navigator.credentials` (**WebAuthn** del dispositivo). | `HTTPS / TLS 1.3` (puerto `443`) hacia Servidor de Aplicación. |
| **2** | **Nodo Servidor de Aplicación (VPS Cloud / Docker Compose)** | `4 vCPU`, `8 GB RAM`, `≥ 80 GB SSD` (piloto `100` concurrentes; Variante B `30` pico), Linux Ubuntu LTS + cliente `NTP`. | Contenedor `Nginx` (proxy inverso TLS 1.3 + archivos estáticos SPA), contenedor `API FastAPI (/api/v1)` (módulos y OpenAPI), servicio `chrony/NTP`. | Recibe `HTTPS (443)`; consulta reloj `UDP (123)`; accede por red privada a BD `TCP+TLS (5432)`; llama servicios externos por `HTTPS (443)` y `STARTTLS (587)`. |
| **3** | **Nodo Servidor de Datos y Respaldos (Red Privada / Volumen cifrado)** | Almacenamiento SSD cifrado + almacenamiento externo de copias (`RPO 24 h / RTO 4 h` base SRS; ajustable a `RPO 12 h` en G3). | Contenedor/servicio `PostgreSQL 16` (`21` tablas 3FN), almacenamiento privado cifrado de soportes (`PDF/JPG/PNG ≤ 10 MB`), rutina `pg_dump` cifrada diaria. | `TCP + TLS (5432)` **solo desde red privada** (sin exposición pública a Internet). |
| **4** | **Nodos de Servicios Externos (Integraciones controladas)** | Servicios externos bajo contrato de transmisión (Ley 1581 / Decreto 1074) y aprobación institucional previa. | **Servicio de Cotejo Facial candidato** (comparación 1:1 con respuesta éxito/rechazo/error técnico; desactivable por `RF-SAB-070`) + **Servidor SMTP** (enlaces de recuperación de 15 min). | `HTTPS / TLS 1.3 (443)` para API facial; `SMTP + STARTTLS (587)` para correo. |
