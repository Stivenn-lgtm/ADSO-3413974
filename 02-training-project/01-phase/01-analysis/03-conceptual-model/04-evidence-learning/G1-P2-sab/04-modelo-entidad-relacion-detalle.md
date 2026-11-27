# Especificación del Modelo Entidad-Relación (MER — G1-P2)
## Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Notación declarada:** **Pata de gallo (Crow's Foot / Information Engineering)**  
**Diagramas:** [04-modelo-entidad-relacion.drawio](./04-modelo-entidad-relacion.drawio) · [04-modelo-entidad-relacion.svg](./04-modelo-entidad-relacion.svg)

---

## 1. Cumplimiento de Requisitos Estructurales de la Rúbrica (C4)
- **Cantidad de entidades:** **13 entidades** (`SEDE`, `FICHA`, `FICHA_INSTRUCTOR`, `USUARIO`, `APRENDIZ`, `REGISTRO_BIOMETRICO`, `SESION`, `TOKEN_QR`, `ASISTENCIA`, `INCIDENCIA`, `EXCUSA`, `AUDITORIA`, `PARAMETRO_SISTEMA`) — supera el mínimo de 6.
- **Relación N:M resuelta con entidad asociativa con atributos propios:** Un instructor puede liderar o atender varias fichas y una ficha puede tener varios instructores (y cambios históricos de líder según `RN-02` y `RF-BIO-009`). Se resuelve mediante **`FICHA_INSTRUCTOR`**, que incorpora los atributos propios `es_lider`, `fecha_asignacion`, `fecha_fin` y `estado`.
- **Entidad débil:** **`TOKEN_QR`** es una entidad débil con relación identificadora respecto a **`SESION`** (`PK = (id_sesion, secuencia_qr)`), pues ningún código QR temporal tiene existencia ni validez fuera de su sesión activa (`RF-BIO-020`, `RF-BIO-021`).
- **Restricción de unicidad clave (`RN-06`):** En **`ASISTENCIA`** existe la clave única compuesta `(id_sesion, id_aprendiz)` que impide dos registros de asistencia válidos para el mismo aprendiz en la misma sesión (`RF-BIO-029`).

## 2. Tabla de Cardinalidades y Participación
| Relación | Entidad A | Cardinalidad / Participación | Entidad B | Requisito que respalda |
|---|---|---|---|---|
| Contiene | `SEDE` | `(1,1)` Total — `(0,N)` Parcial | `FICHA` | `RF-BIO-006`, `RF-BIO-007` |
| Asigna liderazgo (N:M) | `FICHA` | `(1,1)` Total — `(1,N)` Total | `FICHA_INSTRUCTOR` | `RF-BIO-009`, `RN-01`, `RN-02` |
| Ejerce liderazgo (N:M) | `USUARIO` | `(1,1)` Total — `(0,N)` Parcial | `FICHA_INSTRUCTOR` | `RF-BIO-008`, `RF-BIO-009` |
| Perfila aprendiz | `USUARIO` | `(1,1)` Total — `(0,1)` Parcial | `APRENDIZ` | `RF-BIO-012`, `RF-BIO-013` |
| Enrola biometría | `APRENDIZ` | `(1,1)` Total — `(0,1)` Parcial | `REGISTRO_BIOMETRICO` | `RF-BIO-017`, `RF-BIO-051`, `RF-BIO-052` |
| Programa sesión | `FICHA` | `(1,1)` Total — `(0,N)` Parcial | `SESION` | `RF-BIO-018`, `RF-BIO-019` |
| Emite QR (identificadora) | `SESION` | `(1,1)` Total — `(1,N)` Total | `TOKEN_QR` (débil) | `RF-BIO-020`, `RF-BIO-021`, `RF-BIO-026` |
| Registra asistencia | `SESION` | `(1,1)` Total — `(0,N)` Parcial | `ASISTENCIA` | `RF-BIO-022`, `RF-BIO-029`, `RF-BIO-036` |
| Marca asistencia | `APRENDIZ` | `(1,1)` Total — `(0,N)` Parcial | `ASISTENCIA` | `RF-BIO-025`, `RF-BIO-029` |
| Genera incidencia | `SESION` | `(1,1)` Total — `(0,N)` Parcial | `INCIDENCIA` | `RF-BIO-028`, `RF-BIO-031`, `RF-BIO-033` |
| Presenta excusa | `APRENDIZ` | `(1,1)` Total — `(0,N)` Parcial | `EXCUSA` | `RF-BIO-040`, `RF-BIO-041`, `RF-BIO-043` |
| Recibe excusa | `SESION` | `(1,1)` Total — `(0,N)` Parcial | `EXCUSA` | `RF-BIO-040`, `RF-BIO-042` |
| Origina evento | `USUARIO` | `(1,1)` Total — `(0,N)` Parcial | `AUDITORIA` | `RF-BIO-050`, `RF-BIO-054`, `RN-12` |
