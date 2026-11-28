# B7 · Lista de Chequeo del Diseño y Registro de Hallazgos — SAB (v2.3)

**Producto:** G2-P2 · **Cobertura:** `24` criterios medibles con severidad aplicados sobre **G2-P1** y **G2-P2** tras alinear el diseño al `SRS-SAB-001` v2.3.

---

## 1. Lista de Chequeo Diligenciada (`24` Criterios)

| ID | Artefacto | Criterio medible | Severidad | Estado final | Evidencia verificada |
|---|---|---|---|---|---|
| **D-01** | Plataforma (A1) | Justifica lenguaje, framework, frontend y BD con ≥ 4 condiciones del caso y aclara qué decisiones siguen pendientes de aprobación según SRS v2.3. | Mayor | **Cumple** | `G2-P1/01-ficha-interpretacion-y-plataforma.md` |
| **D-02** | Clases (A2) | Todas las clases tienen atributos tipados, visibilidad y métodos concretos. | Mayor | **Cumple** | `G2-P1/02-diagrama-clases.svg` y `.drawio` |
| **D-03** | Clases (A2) | La jerarquía `Usuario` refleja exactamente los 3 roles reales (`Aprendiz`, `Instructor`, `Superadmin`) con polimorfismo válido (`es un`). | Crítico | **Cumple** | `G2-P1/02-clases-y-patrones.md` |
| **D-04** | Clases (A2) | Diferencia composición (`SesionFormacion ◆— CodigoTemporal`) y agregación (`Sede ◇— Ambiente/Ficha`). | Mayor | **Cumple** | `G2-P1/02-diagrama-clases.drawio` |
| **D-05** | Patrones (A3) | Aplica ≥ 2 patrones GoF distintos de Singleton resolviendo problemas reales del proyecto. | Crítico | **Cumple** | 3 patrones: `Strategy #1` (Facial/WebAuthn/Manual), `Strategy #2` (PDF/XLSX) y `Facade` |
| **D-06** | Arquitectura (A4) | Arquitectura en 3 capas + REST sin saltos de capa (la presentación nunca consulta la BD directamente). | Crítico | **Cumple** | `G2-P1/03-arquitectura-capas.svg` |
| **D-07** | Arquitectura (A4) | ≥ 5 decisiones arquitectónicas ligadas directamente a RNF del SRS v2.3. | Mayor | **Cumple** | 6 decisiones (`DA-01` a `DA-06`) |
| **D-08** | Componentes (A5) | Muestra ≥ 6 componentes con interfaces provistas y requeridas en dirección correcta. | Mayor | **Cumple** | 9 componentes + persistencia en `04-vista-componentes.svg` |
| **D-09** | Despliegue (A6) | Nodos, artefactos, puertos y protocolos coinciden 100 % con v2.3 (sin lector USB ficticio). | Crítico | **Cumple** | 4 nodos reales en `05-vista-despliegue.svg` |
| **D-10** | Trazabilidad (A7) | 100 % de los `100 RF` y `40 RNF` trazados; 0 clases huérfanas. | Crítico | **Cumple** | `G2-P1/06-matriz-trazabilidad-diseno.md` |
| **D-11** | Conceptual (B1) | ≥ 6 entidades trazadas a requisitos y justificación del motor relacional. | Mayor | **Cumple** | 21 entidades en `01-modelo-conceptual-ajustado.md` |
| **D-12** | Lógico (B2) | Cuadro de reglas MER → Relacional completo (`1:N`, `N:M`, `1:1`, entidad débil) y diagrama lógico editable. | Crítico | **Cumple** | 8 reglas + `02-modelo-logico-relacional.svg`/`.drawio` |
| **D-13** | Normalización (B3) | Evidencia `0FN → 1FN → 2FN → 3FN` en ≥ 2 tablas propias (llave compuesta + transitivas) con DF escritas. | Crítico | **Cumple** | `asistencia_sesion_raw` y `programacion_horario_raw` |
| **D-14** | Normalización (B3) | Ninguna tabla del modelo final mantiene dependencias parciales ni transitivas. | Crítico | **Cumple** | Verificación de las 21 tablas |
| **D-15** | Diccionario (B4) | 100 % de tablas y columnas documentadas con estándar `snake_case`, tipo, tamaño, restricciones y dominio. | Mayor | **Cumple** | `04-diccionario-de-datos.md` |
| **D-16** | Diccionario vs SQL | Nombres de tablas, columnas, tipos y `CHECK` son 100 % idénticos entre B4 y B5. | Crítico | **Cumple** | Revisión cruzada exacta B4 ↔ `05-script-creacion-sab.sql` |
| **D-17** | Script SQL (B5) | Ejecuta con 0 errores en un motor real con `PRAGMA foreign_keys = ON`. | Crítico | **Cumple** | Salida real en `05-evidencia-ejecucion-sql.txt` (SQLite 3.54.1) |
| **D-18** | Script SQL (B5) | Incluye `PK`, `FK` (`ON DELETE CASCADE`/`RESTRICT` en ≥ 3), `NOT NULL`, `UNIQUE` y ≥ 3 `CHECK` probados negativamente. | Crítico | **Cumple** | 4 pruebas negativas reales verificadas en `05-evidencia-ejecucion-sql.txt` |
| **D-19** | Seguridad (B6) | ≥ 2 políticas por principio CIA (`≥ 6`), vinculadas a tablas reales de SAB. | Crítico | **Cumple** | 9 políticas (`SEC-C1..D3`) |
| **D-20** | Seguridad (B6) | Contraseñas con hash+sal (Argon2id), tráfico TLS, sin imágenes en logs y protección Ley 1581. | Crítico | **Cumple** | `06-politicas-seguridad-y-roles.md` |
| **D-21** | Seguridad (B6) | Matriz de permisos para los 3 roles reales contra todas las tablas (auditoría solo lectura). | Mayor | **Cumple** | 3 roles × 21 tablas |
| **D-22** | Respaldos (B6) | Política de copias diarias cifradas y prueba periódica de restauración definida. | Mayor | **Cumple** | `SEC-D1` |
| **D-23** | Editables | Todos los diagramas de G2-P1 y G2-P2 tienen `.drawio` + `.svg` válidos. | Menor | **Cumple** | 5 pares `.drawio`/`.svg` en G2 |
| **D-24** | Privacidad/README | Cero datos personales reales; autoría e IA declaradas en `README.md`. | Mayor | **Cumple** | `README.md` de G2-P1 y G2-P2 |

---

## 2. Registro de Hallazgos Corregidos (Migración del Diseño Base v1.1 → v2.3)

| ID | Artefacto afectado | Descripción del hallazgo detectado | Severidad | Corrección aplicada |
|---|---|---|---|---|
| **DG-01** | Despliegue y Clases (G2-P1) | El diseño anterior dependía de un lector USB de huella y un `Agente SDK Local` no contemplados en `SRS-SAB-001` v2.3. | **Crítico** | Se eliminó el nodo de lector USB y se rediseñó `IEstrategiaVerificacionIdentidad` con `VerificacionFacial`, `VerificacionWebAuthn` y `VerificacionManualSupervisada` + nodo Cliente Web sobre HTTPS. |
| **DG-02** | Roles y Seguridad (G2-P1/P2) | La matriz de permisos y el `CHECK` de `usuario.rol` incluían el rol inexistente `COORDINADOR` y llamaban `ADMINISTRADOR` al `SUPERADMIN`. | **Crítico** | Se corrigió `usuario.rol IN ('APRENDIZ','INSTRUCTOR','SUPERADMIN')` en el diagrama de clases, diccionario, SQL y matriz de permisos. |
| **DG-03** | Modelo Lógico y SQL (G2-P2) | Faltaban 7 tablas indispensables para cubrir los `100 RF` de v2.3 (`ambiente`, `jornada`, `competencia`, `horario`, `novedad_institucional`, `notificacion`, `consentimiento_biometrico`). | **Crítico** | Se amplió el esquema a **21 tablas en 3FN**, se agregaron índices para detección de cruces de horario (`RN-027`) y se ejecutó en SQLite `3.54.1` con pruebas negativas. |
| **DG-04** | Integridad de asistencia y cancelación (G2-P2) | Faltaban los campos `clave_idempotencia` (`RF-SAB-079`), `valor_anterior` (`RN-020`), `apellido` (`RF-SAB-098`) y el `CHECK` de cancelación con soporte (`RN-008`). | **Mayor** | Se incorporaron esas columnas y restricciones `UNIQUE`/`CHECK` tanto en el diccionario como en el DDL ejecutado. |
| **DG-05** | Privacidad de logs (G2-P2) | La tabla `auditoria` no tenía `correlacion_id` (`RNF-SAB-017`) ni la prohibición explícita de almacenar imágenes faciales (`RN-022`). | **Menor** | Se agregó `correlacion_id` obligatorio y la política `SEC-C3`. |
