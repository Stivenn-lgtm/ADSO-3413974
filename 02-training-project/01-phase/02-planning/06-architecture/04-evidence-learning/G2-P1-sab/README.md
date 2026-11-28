# README de entrega · Guía 2: Diseño de la solución (Producto 1)

## 1. Datos de la entrega

| Campo | Valor |
|---|---|
| Producto | P1 (artefactos de diseño) |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Caso elegido (nombre del proyecto) | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Enlace al informe de análisis o SRS del caso (ruta en tu fork) | `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-sab/00-insumo-srs-sab.md` y `G1-P2-sab/08-informe-analisis.md` |
| Cuenta de GitHub con la que haces los commits | `@Stivenn-lgtm` |

## 2. Origen del insumo y trabajo en equipo

| Pregunta | Respuesta |
|---|---|
| ¿El SRS / informe de análisis lo elaboró un equipo? ¿Cuántas personas? | Sí, el documento base `SRS-SAB-001` v2.3 lo elaboró el Equipo SAB conformado por `3` aprendices de la ficha `3413974`. |
| ¿Qué parte del SRS es tuya? | Participé en el levantamiento, análisis de flujos de asistencia, roles y reglas de negocio del proyecto; para este diseño individual cubro los `7` módulos (`RF-SAB-001..100` y `RNF-SAB-001..040`). |
| ¿Los artefactos de esta entrega los hiciste tú solo? | Sí — el diagrama de clases, los 3 patrones GoF, las vistas arquitectónicas, los diagramas `.drawio`/`.svg` y la trazabilidad de esta carpeta son de autoría individual. |
| ¿Otro aprendiz usó o te compartió archivos de esta entrega? | No; únicamente compartimos el insumo base `SRS-SAB-001` v2.3 del proyecto formativo. |

## 3. Qué reutilicé, qué ajusté y qué hice nuevo

| Artefacto | Archivo en esta carpeta | Origen (ruta en mi fork o «nuevo») | Qué ajusté o agregué |
|---|---|---|---|
| A1 · Interpretación y plataforma | [01-ficha-interpretacion-y-plataforma.md](./01-ficha-interpretacion-y-plataforma.md) | `G1-P1-sab/00-insumo-srs-sab.md` | Traduje los `100 RF` y `40 RNF` de `SRS v2.3` a decisiones de plataforma propuesta (`Python 3.12/FastAPI + React + PostgreSQL 16 + Docker Compose`), declarando los puntos aún pendientes de aprobación antes de producción. |
| A2–A3 · Clases y patrones GoF | [02-clases-y-patrones.md](./02-clases-y-patrones.md), [02-diagrama-clases.drawio](./02-diagrama-clases.drawio), [02-diagrama-clases.svg](./02-diagrama-clases.svg) | `G1-P2-sab/03-modelo-dominio.drawio` (ajustado a clases de diseño) | Convertí el dominio en `20` clases tipadas con métodos y visibilidad, `3` roles reales heredando de `Usuario`, composición/agregación y `3` patrones GoF (`Strategy #1` Facial/WebAuthn/Manual, `Strategy #2` PDF/XLSX y `Facade`). |
| A4 · Arquitectura y RNF | [03-arquitectura-decisiones.md](./03-arquitectura-decisiones.md), [03-arquitectura-capas.drawio](./03-arquitectura-capas.drawio), [03-arquitectura-capas.svg](./03-arquitectura-capas.svg) | Nuevo | Diseñé arquitectura cliente-servidor modular en 3 capas + API REST `/api/v1` sin saltos de capa y 6 decisiones concretas ligadas a RNF (`DA-01` a `DA-06`). |
| A5 · Vista de componentes | [04-vista-componentes.md](./04-vista-componentes.md), [04-vista-componentes.drawio](./04-vista-componentes.drawio), [04-vista-componentes.svg](./04-vista-componentes.svg) | Nuevo | Modelé `9` componentes modulares + capa de datos con interfaces provistas y requeridas en dirección UML estándar. |
| A6 · Vista de despliegue | [05-vista-despliegue.md](./05-vista-despliegue.md), [05-vista-despliegue.drawio](./05-vista-despliegue.drawio), [05-vista-despliegue.svg](./05-vista-despliegue.svg) | Nuevo | Eliminé el nodo de lector USB de huella de la versión anterior y diseñé los `4` nodos reales de v2.3 (`Cliente Cámara/WebAuthn HTTPS`, `Servidor Docker Compose 4 vCPU/8 GB/≥80 GB SSD`, `Datos/Almacén privado` y `Servicios Externos Facial/SMTP`) con puertos y protocolos. |
| A7 · Matriz de trazabilidad | [06-matriz-trazabilidad-diseno.md](./06-matriz-trazabilidad-diseno.md) | `G1-P2-sab/09-matriz-trazabilidad.md` | Extendí la trazabilidad hasta clases, patrones GoF, componentes, nodos de despliegue y `21` tablas 3FN con `0` clases huérfanas. |

**Qué reutilicé (resumen):** Tomé como base el análisis del proyecto SAB (`G1-P1-sab`, `G1-P2-sab`) y el documento oficial `SRS-SAB-001` v2.3 del equipo para asegurar continuidad exacta entre requisitos, actores y entidades sin empezar desde cero.

**Qué ajusté para llevarlo al estándar de la rúbrica (resumen):** Al actualizar a `SRS v2.3`, corregí los roles de 4 a 3 (`Aprendiz`, `Instructor`, `Superadmin`), reemplacé la estrategia de huella USB por `VerificacionFacial`, `VerificacionWebAuthn` y `VerificacionManualSupervisada`, agregué `ValidadorCrucesHorario` y eliminé el nodo ficticio de lector USB del despliegue.

**Qué hice completamente nuevo (resumen):** Construí desde cero las vistas de arquitectura en 3 capas, los 9 componentes con interfaces, el diagrama de despliegue con Docker Compose y puertos/protocolos, la aplicación de 3 patrones GoF distintos de Singleton y las 6 decisiones arquitectónicas trazadas a RNF.

## 4. Autoverificación de mínimos

**P1:**
- [x] A1 Ficha de interpretación: ≥ 8 RF (`100 RF`) y ≥ 3 RNF (`40 RNF`) con ID; plataforma justificada
- [x] A2 Diagrama de clases: ≥ 8 clases (`20` clases), tipos, métodos, multiplicidades, ≥ 1 composición/agregación y ≥ 1 herencia o interfaz (con ≥ 2 implementaciones)
- [x] A3 ≥ 2 patrones GoF distintos aplicados en el diagrama (`3` patrones, todos distintos de Singleton: `Strategy #1`, `Strategy #2` y `Facade`)
- [x] A4 Arquitectura con diagrama y tabla de ≥ 3 RNF → decisión (`6` decisiones)
- [x] A5 Vista de componentes: ≥ 5 componentes (`9` componentes + datos) con interfaces
- [x] A6 Vista de despliegue: ≥ 3 nodos (`4` nodos) con artefactos y protocolos
- [x] A7 Matriz de trazabilidad análisis → diseño (`100/100 RF`, `0` clases huérfanas)
- [x] Fuente editable (`.drawio`) e imagen exportada (`.svg`) de cada diagrama

## 5. Historial de commits

| Día | Qué avancé (mensaje del commit) |
|---|---|
| `2026-11-27` | `96b6843` — `feat(G2-P1): plataforma Python/PostgreSQL, diagrama clases con patrones GoF, arquitectura, componentes y despliegue SAB` · `587f941` — enlace de hashes en README |
| `2026-11-28` | `4240647` — cierre de verificación Día 2 · `1f81c88` — `refactor(G2-P1): actualizar clases GoF (Facial/WebAuthn/Manual), arquitectura y despliegue a SRS v2.3` |

## 6. Uso de inteligencia artificial (declaración obligatoria)

| Herramienta | Para qué la usé | Qué verifiqué o cambié después |
|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo en adaptación del diseño orientado a objetos, vistas arquitectónicas y generación de diagramas `.drawio`/`.svg` alineados a `SRS-SAB-001` v2.3. | Verifiqué manualmente que no hubiera saltos de capa, que los 3 patrones GoF resolvieran problemas reales de v2.3 (sin Singleton), que se eliminara el nodo de lector USB y preparé la explicación oral de cada decisión. |

## 7. Enlaces

- Informe de análisis / SRS del caso: `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-sab/08-informe-analisis.md`
- Carpeta de esta entrega en GitHub: https://github.com/Stivenn-lgtm/ADSO-3413974/tree/main/02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-sab
- Otros enlaces de apoyo: Diagramas `.drawio` editables y `.svg` publicados en esta misma carpeta.

## 8. Declaración de autoría

Declaro que los artefactos de esta carpeta son de mi autoría, que lo que reutilicé de mi trabajo del año o de otras fuentes está indicado en la sección 3, que no entregué como propio material del instructor ni de otros aprendices, y que puedo explicar cada artefacto en la verificación oral.

Usuario de GitHub: `@Stivenn-lgtm`  Fecha: `2026-11-28`
