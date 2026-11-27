# B3 · Evidencia de Normalización Paso a Paso (0FN → 1FN → 2FN → 3FN)
## Producto G2-P2 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
Se documenta la normalización completa de **2 tablas propias del proyecto SAB**: la **Tabla 1** parte con **llave compuesta** (evidencia violación de 1FN, dependencia parcial 2FN y transitiva 3FN) y la **Tabla 2** evidencia **dependencias transitivas 3FN** resueltas mediante la extracción de `programa_formacion` y `sede`.

---

## Tabla 1 · Registro de Asistencia en Sesión (Llave Compuesta → 1FN, 2FN y 3FN)

### Estado Inicial (0FN — Planilla sin normalizar)
`asistencia_sesion_raw(id_sesion, id_aprendiz, fecha_apertura, id_ficha, codigo_ficha, nombre_aprendiz, documento_aprendiz, contactos_emergencia, estado_asistencia, origen, marca_tiempo)`
- **Llave primaria compuesta candidata:** `(id_sesion, id_aprendiz)`
- **Problema 0FN:** `contactos_emergencia` almacena múltiples teléfonos separados por coma en una sola celda; `fecha_apertura` e `id_ficha` dependen solo de `id_sesion`; `nombre_aprendiz` y `documento_aprendiz` dependen solo de `id_aprendiz`; y `codigo_ficha` depende transitivamente de `id_ficha`.

### Dependencias Funcionales (DF) Identificadas
- `DF1 (completa): (id_sesion, id_aprendiz) → estado_asistencia, origen, marca_tiempo`
- `DF2 (parcial sobre id_sesion): id_sesion → fecha_apertura, id_ficha, codigo_ficha`
- `DF3 (parcial sobre id_aprendiz): id_aprendiz → documento_aprendiz, nombre_aprendiz`
- `DF4 (transitiva): id_sesion → id_ficha → codigo_ficha`

### Proceso Paso a Paso

| Forma Normal | Violación detectada | Dependencias funcionales (DF) | Estado resultante (después) |
|---|---|---|---|
| **1FN** (Atomicidad) | `contactos_emergencia` contenía varios valores en una celda (y además se decide no pedir teléfonos innecesarios por minimización `RNF-BIO-020`). | Atributos no atómicos prohibidos en 1FN. | Se elimina la columna multivaluada (si la institución requiere múltiples contactos en futuras fases, iría en tabla aparte `contacto_usuario(id_contacto, id_usuario, valor)`). Todas las columnas restantes son atómicas. |
| **2FN** (Eliminar dependencias parciales de llave compuesta) | Con PK `(id_sesion, id_aprendiz)`: `fecha_apertura, id_ficha, codigo_ficha` dependen únicamente de `id_sesion`; `documento_aprendiz, nombre_aprendiz` dependen únicamente de `id_aprendiz`. | `id_sesion → fecha_apertura, id_ficha, codigo_ficha`<br>`id_aprendiz → documento_aprendiz, nombre_aprendiz` | Se descompone en 3 tablas:<br>• `asistencia(id_asistencia PK, id_sesion FK UK1, id_aprendiz FK UK1, estado, origen, marca_tiempo)`<br>• `sesion_tmp(id_sesion PK, fecha_apertura, id_ficha, codigo_ficha)`<br>• `aprendiz_tmp(id_aprendiz PK, documento_aprendiz, nombre_aprendiz)` |
| **3FN** (Eliminar dependencias transitivas) | En `sesion_tmp`, `codigo_ficha` depende de `id_ficha` (atributo no clave). En `aprendiz_tmp`, `nombre_aprendiz` y `documento` pertenecen a la identidad `usuario`. | `id_sesion → id_ficha → codigo_ficha`<br>`id_aprendiz → id_usuario → documento, nombre_institucional` | Se separan en tablas finales en 3FN:<br>• `asistencia(id_asistencia PK, id_sesion FK UK1, id_aprendiz FK UK1, estado, origen, marca_tiempo, motivo_manual, id_usuario_registro FK)`<br>• `sesion(id_sesion PK, id_ficha FK, ...)`<br>• `ficha(id_ficha PK, codigo_ficha UK, ...)`<br>• `aprendiz(id_aprendiz PK, id_usuario FK UK, id_ficha FK, ...)`<br>• `usuario(id_usuario PK, documento UK, nombre_institucional, ...)` |

---

## Tabla 2 · Gestión de Ficha, Programa y Sede (Dependencias Transitivas → 3FN)

### Estado Inicial (0FN — Ficha desnormalizada)
`ficha_institucional_raw(id_ficha, codigo_ficha, jornada, estado_ficha, id_programa, codigo_programa, nombre_programa, nivel_formacion, id_sede, codigo_sede, nombre_sede, ciudad_sede, instructores_asignados)`
- **Llave primaria:** `id_ficha`
- **Problemas:** `instructores_asignados` contiene varios nombres/documentos en la misma celda (viola 1FN), y los atributos de programa y sede dependen transitivamente de atributos no clave (violan 3FN).

### Dependencias Funcionales (DF) Identificadas
- `DF1 (directa): id_ficha → codigo_ficha, jornada, estado_ficha, id_programa, id_sede`
- `DF2 (transitiva de programa): id_ficha → id_programa → codigo_programa, nombre_programa, nivel_formacion`
- `DF3 (transitiva de sede): id_ficha → id_sede → codigo_sede, nombre_sede, ciudad_sede`

### Proceso Paso a Paso

| Forma Normal | Violación detectada | Dependencias funcionales (DF) | Estado resultante (después) |
|---|---|---|---|
| **1FN** (Atomicidad) | `instructores_asignados` guarda varios instructores en una sola celda y omite historial de liderazgo (`RN-02`). | Grupo repetitivo N:M dentro de una celda. | Se extrae a la tabla asociativa `ficha_instructor(id_asignacion PK, id_ficha FK, id_usuario_instructor FK, es_lider, fecha_asignacion, fecha_fin, estado)`. |
| **2FN** (Llave simple) | La llave primaria `id_ficha` es simple (un solo atributo); no existen dependencias parciales. | `id_ficha → todos los atributos restantes` | La tabla queda en 2FN conservando todavía las dependencias transitivas `DF2` y `DF3`. |
| **3FN** (Eliminar dependencias transitivas) | `codigo_programa, nombre_programa, nivel_formacion` dependen de `id_programa`; `codigo_sede, nombre_sede, ciudad_sede` dependen de `id_sede`. Si cambia el nombre de la sede o del programa habría anomalía de actualización en todas las fichas. | `id_programa → codigo_programa, nombre_programa, nivel_formacion`<br>`id_sede → codigo_sede, nombre_sede, ciudad_sede` | Se descompone en 3 tablas finales en 3FN:<br>• `ficha(id_ficha PK, id_sede FK, id_programa FK, codigo_ficha UK, jornada, estado)`<br>• `programa_formacion(id_programa PK, codigo_programa UK, nombre_programa, nivel_formacion)`<br>• `sede(id_sede PK, codigo_sede UK, nombre, ciudad, estado)` |

---

## Verificación de Desnormalización
No se aplica ninguna desnormalización intencional en las 14 tablas del modelo: todas cumplen **3FN** sin dependencias parciales ni transitivas. El rendimiento de consultas estadísticas (`RNF-BIO-007`) se garantiza mediante índices compuestos en [05-script-creacion-sab.sql](./05-script-creacion-sab.sql).
