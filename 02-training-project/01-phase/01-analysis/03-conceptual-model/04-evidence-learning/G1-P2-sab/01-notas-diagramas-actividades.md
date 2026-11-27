# Notas de los Diagramas de Actividades (G1-P2)
## Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`

1. **[01a-actividad-registrar-asistencia.svg](./01a-actividad-registrar-asistencia.svg)** ([fuente `.drawio`](./01a-actividad-registrar-asistencia.drawio)) — detalla el caso de uso crítico **`CU-07 Registrar asistencia biométrica y QR`** (con sus inclusiones `CU-08` y `CU-09` y su extensión `CU-10`):
   - **Calles (swimlanes):** `Aprendiz`, `Sistema SAB`, `Servicio biométrico`.
   - **Decisiones con guardas completas:** `¿Huella válida?` (`[Huella válida]` / `[No coincide / error]`), `¿Intentos >= 3?` (`[< 3]` / `[Intentos >= 3]`), `¿QR vigente y de sesión?` (`[QR válido]` / `[QR vencido/ajeno]`), `¿Asistencia ya existe?` (`[Sin duplicado]` / `[Ya existe asistencia (RN-06)]`).
   - **Concurrencia (`«fork»` / `«join»`):** Al superar todas las validaciones, el sistema ejecuta en paralelo el registro de la asistencia válida y el registro del evento en la bitácora de auditoría sin datos biométricos antes de emitir la confirmación al aprendiz.
2. **[01b-actividad-sesion-y-contingencia.svg](./01b-actividad-sesion-y-contingencia.svg)** ([fuente `.drawio`](./01b-actividad-sesion-y-contingencia.drawio)) — detalla el caso crítico **`CU-06 Abrir y gestionar sesión con QR`** y su extensión **`CU-11 Registrar asistencia manual o cancelar sesión`**:
   - **Calles:** `Instructor líder`, `Sistema SAB`.
   - **Decisiones con guardas completas:** `¿Sesión superpuesta?` (`[Sí]` / `[No]`), `¿Modo de operación?` (`[Normal]` / `[Fallo técnico]`), `¿Manual viable?` (`[Sí]` / `[No]`).
   - **Concurrencia (`«fork»` / `«join»`):** Al abrir la sesión, el sistema activa en paralelo la emisión/rotación automática del `TokenQR` cada 15 segundos y el tablero de monitoreo de asistencias e incidencias en tiempo real.
3. **Coherencia con plantillas:** Cada rama alterna y de excepción representada en ambos diagramas coincide exactamente con los flujos alternos y excepciones documentados en [02-plantillas-casos-uso.md](./02-plantillas-casos-uso.md).
