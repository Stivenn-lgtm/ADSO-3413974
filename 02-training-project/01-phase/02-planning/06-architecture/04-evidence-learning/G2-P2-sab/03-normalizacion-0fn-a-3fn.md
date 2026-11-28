# B3 · Evidencia de Normalización Paso a Paso (`0FN → 1FN → 2FN → 3FN`) — SAB (v2.3)

**Producto:** G2-P2 · Se normalizan **2 tablas propias reales de SAB v2.3**: una con **llave primaria compuesta** (`asistencia_sesion_raw`) y otra con **múltiples dependencias transitivas** (`programacion_horario_raw`).

---

## Caso 1 · Tabla con Llave Compuesta: `asistencia_sesion_raw`

### Estado 0FN (Planilla sin normalizar recibida del proceso manual)
`asistencia_sesion_raw(id_sesion, id_aprendiz, fecha_apertura, id_ficha, numero_ficha, nombre_aprendiz, estado_puntualidad, origen_registro, incidencias_lista)`
- **Llave primaria compuesta:** `(id_sesion, id_aprendiz)`
- **Problema 0FN:** `incidencias_lista` guarda varios eventos separados por coma (ej. `"Fallo facial #1, Fallo facial #2, Escalada"`), violando atomicidad.

### Paso 1FN (Eliminar atributos multivaluados / grupos repetidos)
Se separa `incidencias_lista` en su propia entidad `incidencia(id_incidencia PK, id_sesion FK, id_aprendiz FK, tipo, descripcion, intentos_fallidos, estado)`.  
Queda: `asistencia_1fn(id_sesion PK, id_aprendiz PK, fecha_apertura, id_ficha, numero_ficha, nombre_aprendiz, estado_puntualidad, origen_registro)`.

### Dependencias Funcionales (DF) en 1FN
- `DF1 (completa): (id_sesion, id_aprendiz) → estado_puntualidad, origen_registro, fecha_hora_servidor, motivo_manual`
- `DF2 (parcial sobre id_sesion): id_sesion → fecha_apertura, id_ficha, numero_ficha`
- `DF3 (parcial sobre id_aprendiz): id_aprendiz → nombre_aprendiz`
- `DF4 (transitiva): id_sesion → id_ficha → numero_ficha`

### Paso 2FN (Eliminar dependencias parciales de la llave compuesta)
- Se extraen los atributos que dependen solo de `id_sesion` a **`sesion(id_sesion PK, id_ficha FK, fecha_apertura, ...)`**.
- Se extraen los atributos que dependen solo de `id_aprendiz` a **`aprendiz(id_aprendiz PK, id_usuario FK, ...)`** y **`usuario(id_usuario PK, nombre_completo, ...)`**.
- En `asistencia` quedan únicamente atributos que dependen de la pareja `(id_sesion, id_aprendiz)` (se asigna `id_asistencia PK` con `UNIQUE (id_sesion, id_aprendiz)`).

### Paso 3FN (Eliminar dependencias transitivas)
- Como `id_sesion → id_ficha → numero_ficha`, se retira `numero_ficha` de `sesion` y permanece únicamente en **`ficha(id_ficha PK, numero_ficha UNIQUE, ...)`**.
- **Resultado final en 3FN:** `ficha`, `sesion`, `usuario`, `aprendiz`, `asistencia` e `incidencia` — sin redundancia ni anomalías de inserción, actualización o borrado.

---

## Caso 2 · Tabla con Dependencias Transitivas: `programacion_horario_raw`

### Estado 0FN / 1FN (Hoja de horarios de coordinación antes de SAB)
`programacion_horario_raw(id_horario PK, dia_semana, hora_inicio, hora_fin, id_ficha, numero_ficha, id_programa, nombre_programa, nivel_programa, id_ambiente, nombre_ambiente, id_sede, nombre_sede, id_jornada, nombre_jornada, id_instructor, materias_csv)`
- **Problema 0FN:** `materias_csv` puede contener varias materias/competencias en una sola celda.

### Paso 1FN
Se deja `materia` atómica por bloque horario (una competencia/materia por registro de `horario`) y las competencias del programa se gestionan en `competencia(id_competencia PK, id_programa FK, codigo, nombre, resultado_aprendizaje)`.

### Paso 2FN
Como la llave primaria `id_horario` es simple (una sola columna), no existen dependencias parciales; la tabla pasa automáticamente a 2FN.

### Dependencias Funcionales Transitivas detectadas en 2FN
- `DF1 (directa): id_horario → dia_semana, hora_inicio, hora_fin, materia, id_ficha, id_ambiente, id_jornada, id_instructor`
- `DF2 (transitiva 1): id_horario → id_ficha → numero_ficha, id_programa`
- `DF3 (transitiva 2): id_ficha → id_programa → nombre_programa, nivel_programa`
- `DF4 (transitiva 3): id_horario → id_ambiente → nombre_ambiente, id_sede`
- `DF5 (transitiva 4): id_ambiente → id_sede → nombre_sede`
- `DF6 (transitiva 5): id_horario → id_jornada → nombre_jornada`

### Paso 3FN (Eliminar todas las dependencias transitivas)
Se descompone en tablas limpias donde cada atributo no clave depende únicamente de su llave primaria:
- `sede(id_sede PK, codigo_sede UNIQUE, nombre, direccion, activa)`
- `programa_formacion(id_programa PK, codigo_programa UNIQUE, nombre, nivel, activo)`
- `ambiente(id_ambiente PK, id_sede FK, codigo_ambiente, nombre, capacidad, activo)`
- `jornada(id_jornada PK, nombre UNIQUE, hora_inicio, hora_fin, activa)`
- `ficha(id_ficha PK, id_sede FK, id_programa FK, numero_ficha UNIQUE, ...)`
- `horario(id_horario PK, id_ficha FK, id_instructor FK, id_ambiente FK, id_jornada FK, dia_semana, hora_inicio, hora_fin, materia, activo)`

**Conclusión:** El esquema completo de `21` tablas queda en **Tercera Forma Normal (3FN)** sin desnormalizaciones innecesarias.
