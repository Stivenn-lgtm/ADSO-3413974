# A4 · Arquitectura del Sistema y Decisiones frente a RNF — SAB (v2.3)

**Producto:** G2-P1 · **Diagrama:** [03-arquitectura-capas.svg](./03-arquitectura-capas.svg) · **Fuente editable:** [03-arquitectura-capas.drawio](./03-arquitectura-capas.drawio)

---

## 1. Estilo Arquitectónico Seleccionado

SAB adopta una **arquitectura cliente-servidor modular en 3 capas lógicas + API REST (`/api/v1`)** desplegada mediante **Docker Compose** (`RNF-SAB-031`), sin saltos de capa:

1. **Capa de Presentación (`WebAppSAB` en React + TypeScript):** Interfaz responsiva (`320 / 768 / 1280 px`, `WCAG 2.1 AA`), formulario de acceso/registro por rol, captura de cámara guiada (solo apellido), consumo de `WebAuthn` del navegador y tableros para `Aprendiz`, `Instructor` y `Superadmin`. **Nunca** consulta la base de datos directamente; consume exclusivamente `/api/v1` sobre HTTPS.
2. **Capa de Lógica de Negocio (`API FastAPI` + `FachadaAsistenciaSAB`):** Controladores REST con contrato **OpenAPI** (`RNF-SAB-024`), validación de permisos RBAC y alcance de ficha/sede en el servidor (`RNF-SAB-001`), estrategias de verificación (`Facial` / `WebAuthn` / `Manual`), validación de cruces de horario (`RN-027`), control de puntualidad por reloj NTP, idempotencia (`RF-SAB-079`) y auditoría.
3. **Capa de Acceso a Datos (`Repositorios` + `PostgreSQL 16` + `Almacenamiento Privado`):** Persistencia transaccional ACID de las `21` tablas en 3FN, archivos privados de soportes (`≤ 10 MB`) accesibles solo previa autorización (`RF-SAB-081`) y copias diarias cifradas.

*Por qué monolito modular en 3 capas y no microservicios:* Para un equipo de 3 aprendices y una carga piloto de `100` concurrentes (`30` pico en Variante B), microservicios añadirían latencia de red, transacciones distribuidas y sobrecosto operativo innecesario. La separación interna por módulos (`RNF-SAB-016`) permite probar cada dominio de forma independiente.

---

## 2. Decisiones Arquitectónicas Trazadas a Requisitos No Funcionales (`6` Decisiones)

| ID | RNF de `SRS-SAB-001` v2.3 | Decisión arquitectónica concreta | Cómo se verifica |
|---|---|---|---|
| **DA-01** | `RNF-SAB-001`, `002`, `003`, `004` (Seguridad) | `Nginx` termina **TLS 1.3** (HTTPS obligatorio para cámara y WebAuthn); middleware RBAC valida rol y ficha en servidor en el 100 % de las rutas; contraseñas con **Argon2id + sal**; expiración de sesión a los `30 min` de inactividad. | Pruebas de acceso cruzado (`CQ-001`), escaneo TLS (`CQ-002`) y reloj controlado (`CQ-004`). |
| **DA-02** | `RNF-SAB-007`, `008`, `025`, `037` (Rendimiento y unicidad) | Backend asíncrono `FastAPI` con pool de conexiones PostgreSQL, índices en `(id_sesion, id_aprendiz)` y `(id_ficha, dia_semana, hora_inicio, hora_fin)`, restricción `UNIQUE` en asistencia y columna `clave_idempotencia`. | Prueba de concurrencia con `100` envíos simultáneos = `0` duplicados (`CQ-025`) y carga `p95 ≤ 3 s` (`CQ-007`). |
| **DA-03** | `RNF-SAB-011`, `019` (Reloj y configuración) | Sincronización `NTP` en el servidor (`≤ 2 s` de desviación) como única fuente para puntualidad y vencimiento de códigos (`15 s` / `60 s`); tabla `parametro_sistema` versionada para cambiar tiempos sin recompilar. | Comparación horaria (`CQ-011`) y prueba de cambio en caliente (`CQ-019`). |
| **DA-04** | `RNF-SAB-005`, `030`, `033`, `034` (Biometría y contingencia) | Adaptador aislado (`VerificacionFacial`) que no almacena imágenes faciales ni las escribe en logs; interruptor de configuración para deshabilitar el proveedor si no está aprobado (`RF-SAB-070`), ofreciendo siempre ruta supervisada (`100 %` fallos de cámara). | Inspección de logs (`CQ-030`) y pruebas de contingencia (`CQ-034`). |
| **DA-05** | `RNF-SAB-009`, `010`, `028`, `029` (Disponibilidad y respaldo) | Endpoint `/api/v1/health` (`RF-SAB-078`) monitoreado externamente, copia cifrada diaria de PostgreSQL + almacenamiento externo y acta de prueba de restauración periódica. | Monitoreo mensual (`CQ-009`) y restauración verificada (`CQ-010`/`028`). |
| **DA-06** | `RNF-SAB-016`, `017`, `024`, `031` (Mantenibilidad) | Empaquetado reproducible en `Docker Compose`, especificación OpenAPI generada por FastAPI, suites de pruebas independientes por módulo y `correlacion_id` en logs de error `5xx` sin secretos. | Despliegue limpio (`CQ-031`), validación OpenAPI (`CQ-024`) e inspección de logs (`CQ-017`). |
