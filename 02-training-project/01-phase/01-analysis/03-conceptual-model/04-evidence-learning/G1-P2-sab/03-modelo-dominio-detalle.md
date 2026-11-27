# Descripción del Modelo de Dominio (G1-P2)
## Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Diagramas:** [03-modelo-dominio.drawio](./03-modelo-dominio.drawio) · [03-modelo-dominio.svg](./03-modelo-dominio.svg)

## 1. Reglas de Modelado Aplicadas
- **14 clases conceptuales** (supera el mínimo de 8), todas con **2 a 4 atributos de negocio**.
- **Sin métodos, sin tipos SQL ni llaves foráneas (`FK`)**, cumpliendo estrictamente el nivel de abstracción del análisis (regla de arbitraje #5 y #10 de `Rubricas_G1.md`).
- **Generalización:** `Usuario` es la superclase conceptual de `Aprendiz`, `Instructor`, `Coordinador` y `Administrador`, porque todos comparten identidad institucional, estado de cuenta y acceso autenticado, mientras cada subtipo agrega atributos propios del negocio.
- **Clase de asociación:** `AsignacionLiderazgo` modela la relación entre `Instructor` y `Ficha` con sus atributos históricos (`esLiderPrincipal`, `fechaInicioAsignacion`, `fechaFinAsignacion`, `estadoAsignacion`), respaldando `RN-01`, `RN-02` y `RF-BIO-009`.
- **Composición:** `SesionFormacion` compone a `TokenQR` (`1` a `1..*`) porque un código QR temporal no existe fuera del ciclo de vida de su sesión activa (`RF-BIO-020`, `RF-BIO-021`).

## 2. Coherencia con Plantillas Extendidas
Cada concepto mencionado en las cuatro plantillas extendidas (`Aprendiz`, `Instructor`, `Ficha`, `Sede`, `SesionFormacion`, `TokenQR`, `RegistroBiometrico`, `Asistencia`, `Incidencia`, `Excusa`, `EventoAuditoria`) existe exactamente en el modelo de dominio con el mismo significado de negocio.
