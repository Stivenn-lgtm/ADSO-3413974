# Especificación y Justificación de Relaciones del Diagrama de Casos de Uso
## Producto G1-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Diagramas asociados:** [04-diagrama-casos-de-uso.drawio](./04-diagrama-casos-de-uso.drawio) · [04-diagrama-casos-de-uso.svg](./04-diagrama-casos-de-uso.svg)

---

## 1. Decisiones de Agrupación (Evitando CRUD Fragmentado)

Siguiendo la regla de arbitraje #1 de `Rubricas_G1.md`, se consolidaron los 18 casos preliminares del SRS y los 11 de la semana 16 en **15 casos de uso orientados a objetivos reales del actor**:
- `CU-02 Gestionar sedes, fichas y usuarios` agrupa creación, consulta, actualización y desactivación institucional sin fragmentar en CRUD trivial.
- `CU-03 Reasignar líder de ficha` se separa intencionalmente de `CU-02` porque posee reglas de negocio propias (`RN-02`), transfiere permisos críticos de inscripción (`RN-01`) y genera un registro histórico obligatorio en bitácora (`RF-BIO-009`, `RF-BIO-050`).
- Ningún caso tiene como único iniciador al `Servicio biométrico` (actor secundario); todos son iniciados por un actor primario o incluidos/extendidos desde un caso base.

---

## 2. Justificación de Cada Relación UML (`«include»`, `«extend»` y Generalización)

| # | Tipo de relación | Origen → Destino | Punto de extensión / condición | Justificación (1 línea conforme a sección 7 de `Rubricas_G1.md`) |
|---|---|---|---|---|
| 1 | **`«include»`** | `CU-07 Registrar asistencia biométrica y QR` → `CU-08 Verificar huella digital` | Obligatoria en todo flujo ordinario | Es `«include»` porque toda asistencia ordinaria exige obligatoriamente validar la huella digital (`RN-03`, `RF-BIO-024`, `RF-BIO-025`). |
| 2 | **`«include»`** | `CU-07 Registrar asistencia biométrica y QR` → `CU-09 Validar código QR temporal` | Obligatoria tras huella exitosa | Es `«include»` porque tras confirmar la huella siempre se debe leer y validar el código QR vigente de la sesión (`RN-03`, `RF-BIO-026`, `RF-BIO-027`). |
| 3 | **`«extend»`** | `CU-10 Escalar incidencia por intentos fallidos` → `CU-07 Registrar asistencia biométrica y QR` | Punto de extensión: *Al superar 3 intentos fallidos o anomalía* | Es `«extend»` porque solo se dispara de forma condicional cuando el aprendiz agota los 3 intentos fallidos o ocurre actividad sospechosa (`RN-05`, `RF-BIO-028`, `RF-BIO-031`). |
| 4 | **`«extend»`** | `CU-11 Registrar asistencia manual o cancelar sesión` → `CU-06 Abrir y gestionar sesión con QR` | Punto de extensión: *Ante fallo de energía, red o lector* | Es `«extend»` porque la contingencia manual o cancelación solo se activa opcional/condicionalmente cuando falla el medio tecnológico ordinario (`RN-07`, `RN-08`, `RF-BIO-036`, `RF-BIO-038`). |
| 5 | **Generalización de actores** | `Aprendiz`, `Instructor líder`, `Coordinador`, `Administrador` ──▷ `Usuario autenticado` | Herencia de rol común | Los cuatro actores primarios heredan la capacidad de autenticarse, cerrar sesión y restablecer credenciales (`CU-01`, `RF-BIO-001` a `005`), evitando líneas redundantes. |

---

## 3. Verificación de Reglas de Notación UML 2.5.1
- **Frontera del sistema:** rectángulo rotulado *Sistema de Asistencia Biométrica (SAB)* que encierra los 15 casos de uso.
- **Actores fuera de la frontera:** 4 actores primarios a la izquierda (más su superactor abstracto `Usuario autenticado`) y 1 actor secundario (`Servicio biométrico`) a la derecha.
- **Nombres de casos de uso:** 15/15 redactados como *verbo en infinitivo + objeto*.
- **Dirección de flechas:** `«include»` desde el caso base hacia el incluido; `«extend»` desde el caso que extiende hacia el caso base; generalización con punta de triángulo hueco hacia el actor padre.
- **Sin ciclos ni duplicados:** verificado en la fuente `.drawio` y en la imagen `.svg`.
