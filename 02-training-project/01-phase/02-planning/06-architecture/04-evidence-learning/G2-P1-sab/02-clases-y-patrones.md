# A2 y A3 · Diagrama de Clases y Patrones de Diseño GoF — SAB (v2.3)

**Producto:** G2-P1 · **Diagrama:** [02-diagrama-clases.svg](./02-diagrama-clases.svg) · **Fuente editable:** [02-diagrama-clases.drawio](./02-diagrama-clases.drawio)

---

## 1. Diseño Orientado a Objetos (`20` Clases y `2` Interfaces)

El diagrama de clases transforma las entidades conceptuales de G1-P2 en clases de diseño con **atributos tipados, visibilidad (`-` privado, `+` público, `#` protegido), métodos concretos, alta cohesión y bajo acoplamiento**:

- **Herencia y polimorfismo (`es un`):** `Aprendiz`, `Instructor` y `Superadmin` heredan de la clase abstracta `Usuario` (`+autenticar()`, `+cambiarContrasena()`, `+obtenerAlcance()`). Cada subclase sobreescribe `+obtenerAlcance()` según sus permisos reales.
- **Composición (rombo relleno ◆):** `SesionFormacion` compone a `CodigoTemporal` (`1` ◆— `0..*`): si se elimina una sesión, sus códigos QR/manuales dejan de existir.
- **Agregación (rombo vacío ◇):** `Sede` agrega `Ambiente` y `Ficha`; `ProgramaFormacion` agrega `Competencia`. Las partes pueden reasignarse o gestionarse de manera independiente.
- **Asociaciones clave y servicios cohesivos:**
  - `ValidadorCrucesHorario`: clase de dominio dedicada exclusivamente a comprobar `hora_inicio < hora_fin` (`RN-026`) y bloquear solapamientos por ficha, instructor o ambiente (`RN-027`).
  - `ServicioAsistencia`: coordina validación de código temporal (`QR`/`Manual`), ventana de `60 s`, conteo de fallos (sin contar errores técnicos, `RF-SAB-062`), idempotencia (`RF-SAB-079`) y puntualidad con hora del servidor (`RF-SAB-059`).
  - `ServicioExcusas`, `ServicioNovedades`, `ServicioAuditoria`: responsabilidades separadas con alta cohesión (`RNF-SAB-016`).

---

## 2. Patrones de Diseño GoF Aplicados (`3` Patrones — Ninguno es Singleton)

| # | Patrón GoF | Categoría | Participantes en SAB | Problema real que resuelve en `SRS-SAB-001` v2.3 |
|---|---|---|---|---|
| **1** | **Strategy #1** (`IEstrategiaVerificacionIdentidad`) | Comportamental | Interfaz `IEstrategiaVerificacionIdentidad` (`+verificar(tx, datos): ResultadoVerificacion`) con 3 implementaciones concretas: **`VerificacionFacial`**, **`VerificacionWebAuthn`** y **`VerificacionManualSupervisada`**. | `SRS v2.3` permite cambiar entre reconocimiento facial (cámara), WebAuthn (credencial del dispositivo) o alternativa supervisada sin biometría (`RF-SAB-057`, `058`, `070`, `RN-015`). Usar Strategy elimina cadenas rígidas de `if/else` en `ServicioAsistencia` y permite desactivar el proveedor facial si aún no está aprobado sin romper el resto del sistema. |
| **2** | **Strategy #2** (`IGeneradorReporte`) | Comportamental | Interfaz `IGeneradorReporte` (`+exportar(sesion, registros): ArchivoExportado`) con 2 implementaciones: **`GeneradorReportePDF`** y **`GeneradorReporteXLSX`**. | Cumple `RF-SAB-045`, `046` y `075` separando la lógica de consulta de asistencias del formato de exportación, y asegurando que todos los exportadores depuren cualquier secreto o dato biométrico (`RF-SAB-053`). |
| **3** | **Facade** (`FachadaAsistenciaSAB`) | Estructural | Clase `FachadaAsistenciaSAB` con operaciones simples (`+registrarAsistencia()`, `+abrirSesion()`, `+cerrarYExportar()`, `+asignarHorarioSinCruce()`) que orquesta `ServicioAsistencia`, `ValidadorCrucesHorario`, `ServicioIncidencias`, `ServicioAuditoria` y `ServicioNotificaciones`. | Evita que los controladores REST (`/api/v1`) conozcan ni dupliquen la coordinación de múltiples servicios internos; reduce el acoplamiento entre la capa de presentación/API y la lógica de negocio. |

> **Por qué NO usamos Singleton para estado de usuario o sesión:** En una aplicación web concurrente (`100–200` usuarios simultáneos), usar un Singleton con estado para sesiones o verificaciones mezclaría datos entre aprendices. La configuración se carga por inyección de dependencias en FastAPI.
