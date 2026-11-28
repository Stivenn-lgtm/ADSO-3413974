# G2 · Diseño de la solución · README de entrega (Producto 1)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | G2-P1 — Artefactos de diseño (plataforma, clases/patrones, arquitectura, componentes, despliegue y trazabilidad) |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Proyecto formativo | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Fecha de última actualización | 2026-11-27 |
| Plazo de entrega | Sábado 28 de noviembre de 2026, 6:00 a. m. |

## 2. Qué reutilicé y qué corregí frente al trabajo previo

| Artefacto | Origen reutilizado | Correcciones aplicadas con base en `SRS-SAB-001` v2.3 |
|---|---|---|
| A1 · Interpretación y plataforma | Ficha técnica de plataforma previa (Python/FastAPI + React + PostgreSQL 16) | Aclaré que en `SRS v2.3` la tecnología definitiva y el servicio facial requieren aprobación antes de producción, y vinculé la plataforma con los nuevos RNF (`Docker Compose`, `OpenAPI`, `WCAG 2.1 AA`, `WebAuthn`, `100–200` concurrentes). |
| A2–A3 · Clases y patrones GoF | Diagrama de clases previo (Strategy + Facade) | Actualicé la jerarquía a los **3 roles reales** (`Aprendiz`, `Instructor`, `Superadmin`), reemplacé `VerificacionBiometricaQR` (huella USB) por **`VerificacionFacial`**, **`VerificacionWebAuthn`** y **`VerificacionManualSupervisada`** bajo `IEstrategiaVerificacionIdentidad`, y agregué `Ambiente`, `Jornada`, `Horario`, `ValidadorCrucesHorario`, `Competencia`, `NovedadInstitucional` y `Notificacion`. |
| A4–A6 · Arquitectura, componentes y despliegue | Vistas previas de 3 capas + despliegue | Eliminé el nodo ficticio de lector USB de huella y Agente SDK; modelé los **9 componentes modulares** y **4 nodos reales** (Cliente con Cámara/WebAuthn HTTPS, Servidor Docker Compose `4 vCPU/8 GB/≥80 GB SSD`, Datos/Almacén privado cifrado y Servicios Externos Facial/SMTP). |
| A7 · Matriz de trazabilidad | Matriz previa de 54 RF | Amplié a **`100/100 RF`** y **`40/40 RNF`** con 0 clases huérfanas. |

## 3. Entregables de esta carpeta

- [x] A1. Interpretación del análisis y plataforma propuesta: [01-ficha-interpretacion-y-plataforma.md](./01-ficha-interpretacion-y-plataforma.md)
- [x] A2–A3. Clases y 3 patrones GoF: [02-clases-y-patrones.md](./02-clases-y-patrones.md) · Diagrama: [02-diagrama-clases.svg](./02-diagrama-clases.svg) ([.drawio](./02-diagrama-clases.drawio))
- [x] A4. Arquitectura y 6 decisiones RNF: [03-arquitectura-decisiones.md](./03-arquitectura-decisiones.md) · Diagrama: [03-arquitectura-capas.svg](./03-arquitectura-capas.svg) ([.drawio](./03-arquitectura-capas.drawio))
- [x] A5. Vista de componentes: [04-vista-componentes.md](./04-vista-componentes.md) · Diagrama: [04-vista-componentes.svg](./04-vista-componentes.svg) ([.drawio](./04-vista-componentes.drawio))
- [x] A6. Vista de despliegue: [05-vista-despliegue.md](./05-vista-despliegue.md) · Diagrama: [05-vista-despliegue.svg](./05-vista-despliegue.svg) ([.drawio](./05-vista-despliegue.drawio))
- [x] A7. Matriz de trazabilidad del diseño (`100/100 RF`): [06-matriz-trazabilidad-diseno.md](./06-matriz-trazabilidad-diseno.md)

## 4. Uso de herramientas de IA y declaración de autoría

| Herramienta | Uso | Artefactos | Verificación |
|---|---|---|---|
| Asistente IA (Antigravity / Gemini) | Adaptación del diseño orientado a objetos, vistas arquitectónicas y diagramas `.drawio`/`.svg` a la versión `SRS-SAB-001` v2.3. | A1–A7 | Comprobé que cada clase, patrón GoF, componente y nodo responde directamente a los requisitos reales de v2.3 y que no existen saltos de capa ni componentes sin sustento. |

Declaro que este producto refleja el proyecto formativo real SAB (Ficha `3413974`), puedo explicarlo en sustentación oral y no contiene datos personales reales.  
Usuario de GitHub: `@Stivenn-lgtm` · Fecha: `2026-11-27`
