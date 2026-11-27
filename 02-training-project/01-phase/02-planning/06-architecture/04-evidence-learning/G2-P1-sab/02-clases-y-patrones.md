# A2 y A3 · Diseño Orientado a Objetos y Patrones de Diseño GoF
## Producto G2-P1 · Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Diagrama de clases:** [02-diagrama-clases.drawio](./02-diagrama-clases.drawio) · [02-diagrama-clases.svg](./02-diagrama-clases.svg)

---

## 1. Principios de Diseño Orientado a Objetos Aplicados
- **Alta cohesión (Regla 5 de `Rubricas_G2.md`):** Ninguna clase mezcla interfaz de usuario, lógica de negocio, persistencia, notificaciones ni reportes. Las entidades del dominio (`Usuario`, `Aprendiz`, `Instructor`, `Sede`, `Ficha`, `SesionFormacion`, `TokenQR`, `Asistencia`, `Incidencia`, `Excusa`, `RegistroBiometrico`) encapsulan estado e invariantes de negocio; la coordinación vive en `FachadaAsistenciaSAB`; la validación en estrategias `IEstrategiaVerificacion`; la exportación en estrategias `IGeneradorReporte`; y la auditoría en `ServicioAuditoria`.
- **Bajo acoplamiento y polimorfismo:** `ServicioAsistencia` depende únicamente de la abstracción `IEstrategiaVerificacion` (no de implementaciones concretas de huella o contingencia manual), y `ServicioReportes` depende de `IGeneradorReporte` (PDF o XLSX).
- **Relaciones UML con criterio:**
  - **Herencia («es un»):** `Aprendiz`, `Instructor`, `Coordinador` y `Administrador` heredan de la clase abstracta `Usuario`.
  - **Composición («es parte inseparable de»):** `SesionFormacion` compone (`1` → `1..*`) a `TokenQR`; al cerrarse o eliminarse la sesión, sus tokens QR dejan de tener sentido.
  - **Agregación («agrupa con ciclo de vida propio»):** `Sede` agrega (`1` → `0..*`) a `Ficha`; una ficha puede reasignarse o mantenerse históricamente aunque cambie el estado de la sede.
  - **Realización de interfaces (polimorfismo):** 2 interfaces (`IEstrategiaVerificacion` e `IGeneradorReporte`), cada una con **2 implementaciones concretas**.

---

## 2. Patrones de Diseño GoF Aplicados en el Diagrama (A3 — 3 Patrones, ninguno es Singleton)

| Patrón GoF | Problema concreto del caso SAB | Por qué este patrón | Clases e interfaces que lo implementan | Qué mejora en mantenibilidad |
|---|---|---|---|---|
| **1. Strategy (Verificación de asistencia)** | SAB exige validar la asistencia ordinaria mediante doble factor **Huella + QR** (`RN-03`, `RF-BIO-024..029`), pero ante fallos de energía, red o lector debe permitir **registro manual de emergencia** con causa (`RN-07`, `RF-BIO-036`), sin llenar `ServicioAsistencia` de condicionales `if/else` acoplados al hardware. | Encapsula cada algoritmo de verificación detrás de una interfaz común polimórfica intercambiable en tiempo de ejecución según el modo de la sesión. | `IEstrategiaVerificacion` (`«interface»`), `VerificacionBiometricaQR`, `VerificacionManualContingencia` y el contexto `ServicioAsistencia`. | Permite añadir futuros métodos (p. ej. otro SDK certificado en `RNF-BIO-022` o biometría institucional) creando una nueva clase sin modificar `ServicioAsistencia` ni `SesionFormacion` (Principio Abierto/Cerrado). |
| **2. Strategy (Exportación de reportes)** | Al cerrar una sesión (`RN-10`), el instructor puede descargar el consolidado de asistencias, ausencias e incidencias en **PDF** (`RF-BIO-045`) o en **XLSX** (`RF-BIO-046`), sin exponer datos biométricos (`RF-BIO-053`). | Desacopla la lógica de consolidación de datos del formato específico de salida, permitiendo seleccionar el generador de forma polimórfica. | `IGeneradorReporte` (`«interface»`), `GeneradorReportePDF`, `GeneradorReporteXLSX` y `ServicioReportes`. | Si coordinación solicita en el futuro exportar en CSV o JSON firmado, se añade una nueva implementación de `IGeneradorReporte` sin alterar `SesionFormacion` ni las reglas de consolidación. |
| **3. Facade (Orquestación de asistencia y sesión)** | Registrar una asistencia o cerrar una sesión involucra coordinar múltiples subsistemas: sesiones/QR, validación biométrica, límite de 3 intentos e incidencias (`RN-05`), persistencia de asistencia y bitácora de auditoría (`RN-12`). Exponer esa complejidad a los controladores REST generaría alto acoplamiento. | Ofrece una interfaz simplificada de alto nivel (`FachadaAsistenciaSAB`) que orquesta los servicios internos manteniendo cada subsistema cohesivo y probado por separado (`RNF-BIO-016`, `018`). | `FachadaAsistenciaSAB` coordinando `ServicioAsistencia`, `ServicioReportes` y `ServicioAuditoria`. | Reduce drásticamente el acoplamiento entre la capa API REST y los módulos internos: cambios en el flujo de incidencias o auditoría no rompen los controladores web. |

---

## 3. Catálogo de Clases y Trazabilidad Directa a Requisitos

| Clase / Interfaz | Responsabilidad única (cohesión) | Requisitos SRS que atiende |
|---|---|---|
| `Usuario` *(abstracta)* | Identidad institucional, autenticación segura y control de estado de cuenta | `RF-BIO-001` a `005`, `RNF-BIO-003` |
| `Aprendiz` *(hereda de Usuario)* | Estado de vinculación a ficha, consentimiento Ley 1581 y solicitud de excusas | `RF-BIO-012` a `016`, `040`, `043`, `051` |
| `Instructor` *(hereda de Usuario)* | Gestión de sesiones en fichas asignadas, confirmación de excusas y contingencia | `RF-BIO-008`, `009`, `012`, `018`, `036`, `042` |
| `Coordinador` *(hereda de Usuario)* | Supervisión y consulta transversal por sede, ficha e instructor | `RF-BIO-008`, `011`, `047`, `048` |
| `Administrador` *(hereda de Usuario)* | Administración institucional, reasignación de líderes, parámetros y baja biométrica | `RF-BIO-006` a `010`, `052`, `054` |
| `Sede` | Agrupación física/institucional de fichas (Comercio e Industria Neiva) | `RF-BIO-006`, `007`, `047` |
| `Ficha` | Grupo de formación con código único, aprendices y asignaciones de liderazgo | `RF-BIO-007`, `009`, `015`, `018` |
| `RegistroBiometrico` | Referencia cifrada de plantilla biométrica y ciclo de vida (enrolamiento y supresión) | `RF-BIO-017`, `024`, `052`, `053`, `RNF-BIO-004` |
| `SesionFormacion` | Ciclo de vida de sesión (apertura, control de superposición, cierre y cancelación) | `RF-BIO-018` a `023`, `038`, `044` |
| `TokenQR` | Código temporal firmado y rotativo cada 15 s perteneciente a una sesión | `RF-BIO-020`, `021`, `026`, `027`, `RNF-BIO-011` |
| `Asistencia` | Registro único de asistencia por sesión–aprendiz con estado y origen (`biometrica_qr`/`manual`) | `RF-BIO-025`, `029`, `030`, `036`, `037`, `039` |
| `Incidencia` | Registro y resolución auditada de fallos reiterados (≥ 3 intentos) o anomalías | `RF-BIO-028`, `031` a `035` |
| `Excusa` | Justificación de ausencia con soporte validado y estado de recepción | `RF-BIO-040` a `043` |
| `IEstrategiaVerificacion` + 2 impl. | Contrato polimórfico para validación Huella+QR vs contingencia manual | `RF-BIO-024` a `029`, `036`, `037` |
| `IGeneradorReporte` + 2 impl. | Contrato polimórfico para exportación PDF y XLSX sin biometría | `RF-BIO-044` a `046`, `053` |
| `FachadaAsistenciaSAB` | Punto de entrada unificado que orquesta asistencia, cierre de sesión y auditoría | `RF-BIO-022`, `025`, `029`, `036`, `050`, `RNF-BIO-016` |
| `ServicioAuditoria` | Registro inmutable y consulta filtrada de eventos críticos en bitácora | `RF-BIO-009`, `039`, `050`, `053`, `054`, `RNF-BIO-005` |


> **Extensibilidad frente al prototipo web `SAB 2.3`:** Gracias al patrón **Strategy (`IEstrategiaVerificacion`)**, aunque la línea base oficial del SRS v1.1 implementa `VerificacionBiometricaQR` (huella + QR) y `VerificacionManualContingencia`, la arquitectura permite añadir una tercera estrategia concreta (`VerificacionFacialQR`) si en una fase futura el equipo y la institución aprobaran incorporar validación facial como en la demo web `SAB 2.3`, sin modificar `ServicioAsistencia` ni `FachadaAsistenciaSAB`.
