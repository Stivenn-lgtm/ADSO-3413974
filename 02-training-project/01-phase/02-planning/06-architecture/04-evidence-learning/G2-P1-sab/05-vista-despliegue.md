# A6 · Vista de Despliegue (Nodos, Artefactos, Protocolos y Decisiones RNF)
## Producto G2-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Diagramas:** [05-vista-despliegue.drawio](./05-vista-despliegue.drawio) · [05-vista-despliegue.svg](./05-vista-despliegue.svg)

## Tabla de Nodos de Despliegue (4 nodos ≥ 3 exigidos)

| Nodo | Artefactos alojados | Conexión (protocolo y puerto) | Decisión que responde a un RNF |
|---|---|---|---|
| **1. Nodo Cliente (PC / Móvil)** | `WebAppSAB` (SPA HTML5/React en navegador moderno + acceso cámara para escaneo QR) | `HTTPS / TLS 1.3` puerto **443** hacia Nodo Servidor de Aplicación | `RNF-BIO-002` y `RNF-BIO-012`: cifra credenciales y tokens en tránsito; interfaz responsiva sin instalación nativa. |
| **2. Nodo Estación Biométrica (Ambiente SENA)** | `Agente SDK Biométrico Local` + lector de huella USB certificado | `mTLS / HTTPS` puerto **8443** hacia Nodo Servidor de Aplicación | `RNF-BIO-004` y `RNF-BIO-022`: aísla el hardware biométrico del navegador y transmite únicamente resultado booleano/referencia cifrada, nunca imágenes crudas. |
| **3. Nodo Servidor de Aplicación (Linux / Docker)** | `Nginx Reverse Proxy` (terminación TLS 1.3), `API SAB` (Python 3.12 / FastAPI / Uvicorn), motor PDF/XLSX y cliente `NTP` | Recibe `443` y `8443`; consulta `NTP UDP 123`; conecta a Datos por `TCP + TLS 5432` | `RNF-BIO-007/008/009/011`: pool de conexiones y workers asíncronos (p95 ≤ 3 s con 100 concurrentes), reinicio automático y reloj sincronizado para vigencia del QR de 15 s / 10 s. |
| **4. Nodo Servidor de Datos (Red Privada)** | `PostgreSQL 16` (13 tablas 3FN), volumen cifrado de soportes de excusas y tarea programada de respaldos diarios (`pg_dump`) | Solo acepta `TCP + TLS` puerto **5432** desde la IP privada del Nodo de Aplicación (sin exposición a Internet) | `RNF-BIO-004`, `RNF-BIO-006`, `RNF-BIO-010`: segmentación de red, almacenamiento cifrado en reposo y respaldos diarios con prueba mensual de restauración. |
