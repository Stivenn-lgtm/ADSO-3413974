# README de entrega · Guía 2 · Producto 1: Artefactos de diseño (SAB)

## 1. Datos de la entrega

| Campo | Valor |
|---|---|
| Producto | P1 (artefactos de diseño) |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Caso elegido (nombre del proyecto) | Sistema de Asistencia Biométrica (SAB) |
| Enlace al informe de análisis o SRS del caso (ruta en tu fork) | `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-sab/00-insumo-srs-sab.md` y `G1-P2-sab/08-informe-analisis.md` |
| Cuenta de GitHub con la que haces los commits | `@Stivenn-lgtm` |

## 2. Origen del insumo y trabajo en equipo

| Pregunta | Respuesta |
|---|---|
| ¿El SRS / informe de análisis lo elaboró un equipo? ¿Cuántas personas? | Sí — Equipo SAB (3 integrantes de la ficha 3413974 para el SRS v1.1 base). |
| ¿Qué parte del SRS es tuya? | Participación en definición de requisitos funcionales/no funcionales, reglas de negocio y prototipo visual de semana 17; el informe de análisis (G1) y el 100 % de este diseño (G2-P1) son individuales. |
| ¿Los artefactos de esta entrega los hiciste tú solo? | Sí — autoría individual en plataforma, clases, patrones GoF, arquitectura, componentes, despliegue y matriz. |
| ¿Otro aprendiz usó o te compartió archivos de esta entrega? | No. |

## 3. Qué reutilicé, qué ajusté y qué hice nuevo

| Artefacto | Archivo en esta carpeta | Origen (ruta en mi fork o «nuevo») | Qué ajusté o agregué |
|---|---|---|---|
| A1 Ficha de interpretación y plataforma | [01-ficha-interpretacion-y-plataforma.md](./01-ficha-interpretacion-y-plataforma.md) | Reutilizado de `G1-P1-sab/00-insumo-srs-sab.md` y `03-execute/16-week/02-optional-activity/Asistencia de ambiente 3413974 KEAS.txt` | Seleccioné 16 RF críticos y 6 RNF medibles y justifiqué Python 3.12/FastAPI + PostgreSQL 16 con 4 condiciones concretas cada uno. |
| A2 Diagrama de clases UML | [02-diagrama-clases.drawio](./02-diagrama-clases.drawio) · [SVG](./02-diagrama-clases.svg) | Evolucionado desde el modelo de dominio `G1-P2-sab/03-modelo-dominio.drawio` | Convertí las 14 clases conceptuales en 18 clases + 2 interfaces tipadas con visibilidad, métodos, agregación (`Sede–Ficha`), composición (`Sesion–TokenQR`) y herencia (`Usuario`). |
| A3 Patrones de diseño GoF | [02-clases-y-patrones.md](./02-clases-y-patrones.md) | Nuevo | Incorporé 3 patrones GoF distintos de Singleton (`Strategy` verificación, `Strategy` reportes y `Facade`) reflejados en A2 con justificación concreta. |
| A4 Arquitectura del software | [03-arquitectura.drawio](./03-arquitectura.drawio) · [SVG](./03-arquitectura.svg) · [Decisiones](./03-arquitectura-decisiones.md) | Nuevo (ajustando la referencia cliente-servidor del SRS 2.1/3.3) | Definí 3 capas + REST modular sin saltos de capa, comunicación HTTPS/TLS y tabla de 5 decisiones frente a RNF con alternativas descartadas. |
| A5 Vista de componentes | [04-vista-componentes.drawio](./04-vista-componentes.drawio) · [SVG](./04-vista-componentes.svg) · [Tabla](./04-vista-componentes.md) | Nuevo | Diseñé 8 componentes con interfaces provistas/requeridas, dependencias, mapeo a clases A2 y requisitos. |
| A6 Vista de despliegue | [05-vista-despliegue.drawio](./05-vista-despliegue.drawio) · [SVG](./05-vista-despliegue.svg) · [Tabla](./05-vista-despliegue.md) | Nuevo | Modelé 4 nodos (Cliente, Estación Biométrica, Servidor App, Servidor Datos) con artefactos, puertos/protocolos y decisiones RNF. |
| A7 Matriz de trazabilidad | [06-matriz-trazabilidad-diseno.md](./06-matriz-trazabilidad-diseno.md) | Nuevo | Mapeo bidireccional 100 % RF → Clases → Tablas → Componentes → Decisiones con 0 clases huérfanas. |

**Qué reutilicé (resumen):** Partí del SRS del equipo (`SRS-SAB-001` v1.1), los requisitos base de semana 16 y el modelo de dominio construido en G1-P2, manteniendo continuidad total con el proyecto formativo SAB sin tomar material del instructor.

**Qué ajusté para llevarlo al estándar de la rúbrica (resumen):** Transformé las clases conceptuales del análisis en clases de diseño con atributos tipados, visibilidad, métodos parametrizados y alta cohesión; desacoplé el hardware biométrico y la generación de reportes mediante interfaces polimórficas.

**Qué hice completamente nuevo (resumen):** Los 3 patrones GoF (Strategy ×2 y Facade), la arquitectura en 3 capas con tabla de decisiones RNF y alternativas descartadas, la vista de 8 componentes con interfaces, la vista de despliegue en 4 nodos con puertos/protocolos y la matriz de trazabilidad bidireccional.

## 4. Autoverificación de mínimos

**Producto 1 (P1):**
- [x] A1 Ficha de interpretación: ≥ 8 RF (16 destacados / 54 cubiertos) y ≥ 3 RNF (6) con ID; plataforma justificada
- [x] A2 Diagrama de clases: ≥ 8 clases (18 + 2 interfaces), tipos, métodos, multiplicidades, composición (`Sesion–TokenQR`), agregación (`Sede–Ficha`), herencia (`Usuario`) e interfaces con 2 implementaciones cada una
- [x] A3 ≥ 2 patrones GoF distintos aplicados en el diagrama (3 patrones, todos distintos de Singleton)
- [x] A4 Arquitectura con diagrama sin saltos de capa y tabla de ≥ 3 RNF (5) → decisión y alternativa descartada
- [x] A5 Vista de componentes: ≥ 5 componentes (8) con interfaces provistas y requeridas
- [x] A6 Vista de despliegue: ≥ 3 nodos (4) con artefactos y protocolos/puertos
- [x] A7 Matriz de trazabilidad análisis → diseño (100 % cobertura, 0 clases huérfanas)
- [x] Fuente editable (`.drawio`) e imagen exportada (`.svg`) de cada diagrama

## 5. Historial de commits

| Día | Qué avancé (mensaje del commit) |
|---|---|
| `2026-11-27` (Día 1) | `[96b6843](https://github.com/Stivenn-lgtm/ADSO-3413974/commit/96b68435b7955ebe749ac7bbc1649ac8dd816e54) — A1–A7 completos: plataforma, clases + Strategy/Facade, 3 capas, componentes y despliegue SAB` |
| `2026-11-28` (Día 2, antes 6:00 a. m.) | `[pendiente de push aprobado: ajustes tras lista de chequeo B7, matriz A7 y enlaces finales]` |

## 6. Uso de inteligencia artificial (declaración obligatoria)

| Herramienta | Para qué la usé | Qué verifiqué o cambié después |
|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo para generar el XML `.drawio` y las exportaciones `.svg` de clases, arquitectura, componentes y despliegue, y estructurar las tablas de patrones y trazabilidad. | Revisé que ninguna clase mezclara capas/responsabilidades, verifiqué los 3 patrones GoF en el diagrama, confirmé que la UI no salta a la base de datos y validé la consistencia 100 % contra `SRS-SAB-001` v1.1 y `Rubricas_G2.md`. |

## 7. Enlaces

- Informe de análisis / SRS del caso: `../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-sab/08-informe-analisis.md`
- Carpeta de esta entrega en GitHub: `https://github.com/Stivenn-lgtm/ADSO-3413974/tree/main/02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-sab`
- Producto complementario (Datos y Verificación): `../G2-P2-sab/README.md`

## 8. Declaración de autoría

Declaro que los artefactos de esta carpeta son de mi autoría, que lo que reutilicé de mi trabajo del año o de otras fuentes está indicado en la sección 3, que no entregué como propio material del instructor ni de otros aprendices, y que puedo explicar cada artefacto en la verificación oral.

Usuario de GitHub: `@Stivenn-lgtm`  Fecha: `2026-11-27`


---

### Revisión Final de Consistencia — Día 2 (2026-11-28)
- Verificada la coherencia cruzada completa entre G1-P1-sab, G1-P2-sab, G2-P1-sab y G2-P2-sab (54 RF, 24 RNF, 12 RN, 14 tablas 3FN, patrones Strategy/Facade y cero datos personales reales).
- Confirmada visualización de diagramas .svg, fuentes .drawio y evidencia SQL en la rama main del fork @Stivenn-lgtm/ADSO-3413974 antes del cierre oficial (sábado 28 de noviembre de 2026, 6:00 a. m.).
