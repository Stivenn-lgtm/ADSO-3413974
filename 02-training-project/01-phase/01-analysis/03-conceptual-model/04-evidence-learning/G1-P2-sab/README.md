# G1 · Modelo conceptual · README de entrega (Producto 2)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | G1-P2 — Actividades, plantillas extendidas, dominio, MER, prototipo y verificación |
| Usuario de GitHub del autor | `@Stivenn-lgtm` |
| Ficha | 3413974 |
| Proyecto formativo | Sistema de Asistencia Biométrica (SAB) — SENA CIES Neiva (`SRS-SAB-001` v2.3) |
| Fecha de última actualización | 2026-11-27 |
| Plazo de entrega | Sábado 28 de noviembre de 2026, 6:00 a. m. |

## 2. Qué reutilicé y qué ajusté frente al trabajo previo

| Artefacto | Origen reutilizado | Ajustes realizados con base en `SRS-SAB-001` v2.3 |
|---|---|---|
| Diagramas de actividades (`01a`, `01b`) | Diagramas base de G1-P2 | Actualicé el flujo de asistencia a QR (15 s) / código manual (60 s) + facial guiado / WebAuthn / alternativa supervisada, separando fallo técnico de 3 fallos de identidad, e incorporé el flujo de planificación de horarios sin cruces (`RN-027`). |
| Plantillas extendidas (`02`) | 4 plantillas base | Redacté 4 plantillas extendidas 100 % libres de detalles técnicos cubriendo `CU-08`, `CU-05`, `CU-25` (horarios) y `CU-30` (creación de cuenta por rol con validación de ficha). |
| Modelo de dominio (`03`) y MER (`04`) | Modelos previos de 14 clases / 13 entidades | Amplié a **20 clases conceptuales** (sin métodos ni FK) y **21 entidades** en pata de gallo incorporando `AMBIENTE`, `JORNADA`, `HORARIO`, `COMPETENCIA`, `NOVEDAD_INSTITUCIONAL`, `NOTIFICACION`, `CREDENCIAL_IDENTIDAD` y la entidad débil `CODIGO_TEMPORAL`. |
| Prototipo inicial (`05`) | Mockups semana 17 y mockup BioSENA | Reemplacé las pantallas de huella USB por los 4 flujos reales de v2.3 (registro por rol con ficha solo para Aprendiz, cámara guiada solo apellido + WebAuthn + alternativa supervisada, panel Instructor y panel Superadmin horarios/novedades). |
| Verificación (`06`, `07`, `08`, `09`) | Lista de chequeo de 18 criterios | Ejecuté 1.ª pasada sobre v1.1 y 2.ª pasada sobre v2.3 documentando 7 hallazgos reales resueltos y trazabilidad completa `100/100 RF`. |

## 3. Entregables de esta carpeta

- [x] Diagramas de actividades: [01a-actividad-registrar-asistencia.svg](./01a-actividad-registrar-asistencia.svg) ([.drawio](./01a-actividad-registrar-asistencia.drawio)), [01b-actividad-horarios-y-sesion.svg](./01b-actividad-horarios-y-sesion.svg) ([.drawio](./01b-actividad-horarios-y-sesion.drawio)) y [01-notas-diagramas-actividades.md](./01-notas-diagramas-actividades.md)
- [x] 4 Plantillas extendidas de casos de uso: [02-plantillas-casos-de-uso.md](./02-plantillas-casos-de-uso.md)
- [x] Modelo de dominio: [03-modelo-dominio.svg](./03-modelo-dominio.svg) ([.drawio](./03-modelo-dominio.drawio)) y [03-modelo-dominio-detalle.md](./03-modelo-dominio-detalle.md)
- [x] Modelo Entidad-Relación (MER): [04-modelo-entidad-relacion.svg](./04-modelo-entidad-relacion.svg) ([.drawio](./04-modelo-entidad-relacion.drawio)) y [04-modelo-entidad-relacion-detalle.md](./04-modelo-entidad-relacion-detalle.md)
- [x] Prototipo inicial (4 pantallas SVG): [05-prototipo-inicial/README.md](./05-prototipo-inicial/README.md)
- [x] Lista de chequeo (18 criterios, 2 pasadas): [06-lista-chequeo-verificacion.md](./06-lista-chequeo-verificacion.md)
- [x] Registro de hallazgos y ajustes: [07-registro-ajustes.md](./07-registro-ajustes.md)
- [x] Informe de análisis: [08-informe-analisis.md](./08-informe-analisis.md)
- [x] Matriz de trazabilidad (`100/100 RF`): [09-matriz-trazabilidad.md](./09-matriz-trazabilidad.md)

## 4. Uso de herramientas de IA y declaración de autoría

| Herramienta | Uso | Artefactos | Verificación realizada |
|---|---|---|---|
| Asistente IA (Antigravity / Gemini) | Apoyo en revisión cruzada contra `SRS-SAB-001` v2.3, redacción estructurada y generación de diagramas `.drawio`/`.svg` y pantallas SVG. | Todos los entregables de G1-P2 | Revisé cada flujo, regla de negocio (`RN-001..029`), multiplicidad y pantalla contra el documento real v2.3 para poder explicarlos en la sustentación oral. |

Declaro que este producto refleja el proyecto formativo real del Equipo SAB (Ficha `3413974`) y no incluye datos personales reales en el repositorio público.  
Usuario de GitHub: `@Stivenn-lgtm` · Fecha: `2026-11-27`
