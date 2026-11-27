# A1 · Ficha de Interpretación del Análisis y Plataforma Tecnológica
## Producto G2-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Insumo de análisis:** `SRS-SAB-001` v1.1 (resumen trazable en `../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-sab/00-insumo-srs-sab.md`)

---

## 1. Interpretación del Informe de Análisis (Subconjunto Crítico + Cobertura Total)

El diseño de **SAB** cubre los **54 requisitos funcionales** del SRS organizados en 10 módulos; a continuación se destacan los **16 requisitos funcionales nucleares** y **6 requisitos no funcionales medibles** que guían las decisiones de arquitectura, clases, patrones y base de datos:

### 1.1 Requisitos Funcionales Prioritarios Seleccionados (16 ≥ 8 exigidos)
| ID SRS | Módulo | Descripción verificable |
|---|---|---|
| `RF-BIO-001` | Autenticación | Iniciar sesión con credenciales válidas y registrar último acceso. |
| `RF-BIO-003` | Autenticación | Aplicar control de acceso RBAC por rol y alcance de ficha/sede. |
| `RF-BIO-006` | Administración | Crear, consultar y actualizar sedes institucionales (Comercio e Industria Neiva y configurables). |
| `RF-BIO-007` | Administración | Crear y gestionar fichas vinculadas a una sede existente. |
| `RF-BIO-009` | Administración | Asignar o reasignar líderes de ficha conservando histórico y auditoría. |
| `RF-BIO-012` | Aprendices | Permitir únicamente al instructor líder crear cuentas de aprendices en sus fichas. |
| `RF-BIO-017` | Aprendices | Habilitar enrolamiento controlado de huella tras aceptación de aviso de tratamiento (`RF-BIO-051`). |
| `RF-BIO-018` | Sesiones | Abrir sesión de asistencia para ficha autorizada evitando sesiones superpuestas (`RF-BIO-019`). |
| `RF-BIO-020` | Sesiones | Generar QR único por sesión activa con rotación automática cada 15 s (`RF-BIO-021`). |
| `RF-BIO-024` | Verificación | Solicitar cotejo de huella al proveedor biométrico y habilitar QR solo tras éxito (`RF-BIO-025`). |
| `RF-BIO-026` | Verificación | Validar identidad de sesión, vencimiento y firma del QR en ventana de 10 s (`RF-BIO-027`). |
| `RF-BIO-028` | Verificación | Limitar a 3 intentos fallidos; al límite bloquear flujo y crear incidencia (`RF-BIO-031`). |
| `RF-BIO-029` | Verificación | Garantizar una única asistencia válida por par aprendiz–sesión (`RN-06`). |
| `RF-BIO-036` | Contingencia | Habilitar registro manual digital con causa y distinguir origen manual vs ordinario (`RF-BIO-037`, `038`). |
| `RF-BIO-040` | Excusas | Permitir envío de excusa con soporte validado (`RF-BIO-041`) y confirmación de recepción (`RF-BIO-042`). |
| `RF-BIO-045` | Reportes / Privacidad | Exportar reporte consolidado al cierre en PDF (`045`) y XLSX (`046`), registrar bitácora (`050`) y ejecutar baja biométrica al egreso (`052`). |

### 1.2 Requisitos No Funcionales Medibles Seleccionados (6 ≥ 3 exigidos)
| ID SRS | Categoría | Requisito y métrica verificable |
|---|---|---|
| `RNF-BIO-001` / `002` | Seguridad | RBAC validado siempre en servidor; tráfico de producción 100 % cifrado por HTTPS (TLS 1.3). |
| `RNF-BIO-003` / `004` | Seguridad / Biometría | Contraseñas almacenadas con derivación robusta + sal individual (Argon2id); plantillas biométricas cifradas y minimizadas sin exposición en reportes/logs. |
| `RNF-BIO-007` / `008` | Rendimiento | Percentil 95 de consultas simples ≤ 3 s (excluyendo hardware biométrico) y soporte piloto de 100 usuarios concurrentes. |
| `RNF-BIO-009` / `010` | Disponibilidad | Disponibilidad mensual ≥ 99 % en servicio alojado, copias de seguridad periódicas y procedimiento probado de restauración. |
| `RNF-BIO-011` | Integridad temporal | Reloj sincronizado en servidor (NTP) como única fuente de verdad para emisión y caducidad de tokens QR. |
| `RNF-BIO-016` / `022` | Mantenibilidad / Compatibilidad | Separación modular por dominio (identidad, sesión, biometría, QR, reportes, auditoría) y certificación desacoplada del lector/SDK biométrico. |

### 1.3 Actores y Restricciones Clave
- **Actores:** Aprendiz, Instructor líder, Coordinador, Administrador (primarios) y Servicio biométrico (secundario).
- **Restricciones:** Un navegador web no accede directamente a lectores USB de huella (requiere adaptador/servicio biométrico local o SDK validado); operación inicial en sedes Comercio e Industria de Neiva; cumplimiento obligatorio de Ley 1581 de 2012 (tratamiento sensible y eliminación biométrica al egreso); equipo de desarrollo pequeño (3 aprendices ADSO).

---

## 2. Definición y Justificación de la Plataforma Tecnológica

| Componente | Tecnología seleccionada | Justificación con condiciones concretas del caso SAB (≥ 3 condiciones) |
|---|---|---|
| **Lenguaje orientado a objetos y Backend** | **Python 3.12 (OO con tipado estático y ABC) + FastAPI** | 1. **Alineación explícita con el SRS (sección 3.3):** El propio documento de requisitos propone Python/FastAPI como arquitectura de referencia.<br>2. **Integración biométrica flexible (`RNF-BIO-022`):** Python ofrece soporte directo para consumir SDKs locales (C/C++/DLL vía `ctypes` o servicio REST/gRPC local) sin acoplar la lógica de negocio al fabricante del lector.<br>3. **Desempeño y contratos versionados (`RNF-BIO-007`, `008`, `024`):** FastAPI provee ejecución asíncrona ASGI (capaz de atender ≥ 100 usuarios concurrentes con respuestas < 3 s) y generación automática de esquemas OpenAPI versionados.<br>4. **Ecosistema de seguridad y reportes (`RNF-BIO-003`, `RF-BIO-045/046`):** Librerías maduras para Argon2id, firma HMAC de QR, generación PDF (WeasyPrint/ReportLab), XLSX (openpyxl) y pruebas automatizadas (`pytest`, `RNF-BIO-018`). |
| **Tipo y Motor de Base de Datos** | **Relacional (SQL) — PostgreSQL 16** | 1. **Integridad referencial y unicidad ACID (`RN-06`, `RF-BIO-029`):** Las restricciones `UNIQUE(id_sesion, id_aprendiz)`, `FOREIGN KEY` con acciones `ON DELETE` y bloqueos transaccionales garantizan a nivel de motor que nunca existan asistencias duplicadas ni sesiones huérfanas.<br>2. **Estructura de datos estable y altamente relacional:** El dominio de SAB posee relaciones bien definidas (`sede` → `ficha` ↔ `usuario` → `sesion` → `asistencia`/`incidencia`/`excusa`).<br>3. **Consultas analíticas y auditoría (`RF-BIO-047`, `RF-BIO-054`):** Permite agregaciones rápidas por sede, ficha, instructor y rango de fechas con índices compuestos y políticas de permisos granulares por rol.<br>4. **Licenciamiento abierto y madurez institucional:** Licencia PostgreSQL (permisiva, costo \$0 en licencias), respaldos lógicos/físicos (`pg_dump`/PITR) compatibles con `RNF-BIO-010`. |
| **Frontend Web Responsivo** | **HTML5 / TypeScript / React (SPA responsiva)** | Permite operar en computadores de escritorio (proyección QR del instructor y paneles de coordinación/admin) y dispositivos móviles (escaneo QR del aprendiz con cámara web, `RNF-BIO-012`), conservando el sistema visual Material Design 3 + verde institucional SENA de semana 17. |

---

## 3. Lista de Entregables de Diseño Definidos (Guía 2)

- **Producto 1 (`G2-P1-sab/`):** `A1` Ficha de interpretación y plataforma · `A2` Diagrama de clases UML tipado · `A3` Patrones GoF aplicados (Strategy ×2 y Facade) · `A4` Arquitectura en 3 capas + REST y decisiones RNF · `A5` Vista de componentes con interfaces · `A6` Vista de despliegue con nodos y protocolos · `A7` Matriz de trazabilidad análisis → diseño · `README.md`.
- **Producto 2 (`G2-P2-sab/`):** `B1` Modelo conceptual ajustado · `B2` Modelo lógico relacional + cuadro de reglas · `B3` Normalización 0FN→3FN (2 tablas propias) · `B4` Diccionario de datos completo · `B5` Script SQL ejecutado sin errores con log real · `B6` Políticas de seguridad (CIA + Ley 1581) y matriz de 4 roles · `B7` Lista de chequeo de 22 criterios sobre P1 y P2 + hallazgos corregidos · `README.md`.
