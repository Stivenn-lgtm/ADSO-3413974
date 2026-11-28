# B1 · Modelo Conceptual de Datos Ajustado y Selección del Tipo de Base de Datos — SAB (v2.3)

**Producto:** G2-P2 · **Base:** MER de `G1-P2` (`21` entidades) y `SRS-SAB-001` v2.3

---

## 1. Justificación del Tipo de Base de Datos (Relacional — PostgreSQL 16)

Para SAB se selecciona un **sistema gestor de base de datos relacional (PostgreSQL 16)** — y SQLite `3.54` únicamente para validación local del script DDL en ambiente formativo — por cuatro razones técnicas directas del proyecto:
1. **Integridad transaccional ACID y unicidad estricta (`RNF-SAB-025`, `RN-006`):** Ante `100` solicitudes simultáneas de asistencia, la restricción `UNIQUE (id_sesion, id_aprendiz)` y las transacciones relacionales impiden registros duplicados.
2. **Integridad referencial fuerte (`RF-SAB-007`, `066`, `068`, `096`):** Una ficha no puede existir sin sede ni programa, un aprendiz no puede registrarse en una ficha inexistente (se enlaza por identificador interno, nunca texto libre) y un horario exige referencias activas.
3. **Consultas analíticas y control de cruces (`RF-SAB-047`, `087`):** Los filtros combinados por sede, ficha, instructor, ambiente y fecha, así como el bloqueo de horarios solapados, se resuelven con precisión y baja latencia mediante índices y consultas SQL.
4. **Licenciamiento libre y respaldos verificables (`RNF-SAB-028/029`):** Sin costo de licencia comercial y con soporte nativo para copias diarias cifradas (`pg_dump`).

---

## 2. Resumen de las `21` Entidades del Modelo Conceptual (Trazadas a `SRS v2.3`)

| # | Entidad | Trazabilidad a requisitos `SRS-SAB-001` v2.3 |
|---|---|---|
| 1 | `SEDE` | `RF-SAB-006` (Comercio e Industria Neiva, extensible) |
| 2 | `PROGRAMA_FORMACION` | `RF-SAB-065`, `RF-SAB-068` |
| 3 | `AMBIENTE` | `RF-SAB-066` |
| 4 | `JORNADA` | `RF-SAB-067`, `RN-026` |
| 5 | `USUARIO` | `RF-SAB-001..005`, `008`, `069`, `095`, `097` (3 roles: `APRENDIZ`, `INSTRUCTOR`, `SUPERADMIN`) |
| 6 | `FICHA` | `RF-SAB-007`, `068`, `096` |
| 7 | `FICHA_INSTRUCTOR` | `RF-SAB-009`, `085`, `RN-001`, `RN-002` (resuelve `N:M` con bandera `es_lider`) |
| 8 | `APRENDIZ` | `RF-SAB-012..016`, `082`, `096`, `RN-015` |
| 9 | `COMPETENCIA` | `RF-SAB-083`, `RN-029` |
| 10 | `HORARIO` | `RF-SAB-086..088`, `RN-026`, `RN-027` |
| 11 | `SESION` | `RF-SAB-018..023`, `038`, `071`, `RN-016`, `RN-017` |
| 12 | `CODIGO_TEMPORAL` *(débil)* | `RF-SAB-020`, `021`, `025`, `026`, `055`, `056`, `RN-003`, `RN-004` |
| 13 | `CONSENTIMIENTO_BIOMETRICO` | `RF-SAB-017`, `051`, `077`, `RN-014`, `RNF-SAB-023` |
| 14 | `CREDENCIAL_IDENTIDAD` | `RF-SAB-024`, `057`, `061`, `072`, `RN-011`, `RN-021`, `RNF-SAB-035` |
| 15 | `ASISTENCIA` | `RF-SAB-029`, `036`, `037`, `039`, `059`, `060`, `063`, `079`, `080`, `RN-006`, `RN-007`, `RN-020` |
| 16 | `INCIDENCIA` | `RF-SAB-028`, `031..035`, `076`, `RN-005` |
| 17 | `EXCUSA` | `RF-SAB-040..043`, `073`, `081`, `RN-009`, `RNF-SAB-036` |
| 18 | `NOVEDAD_INSTITUCIONAL` | `RF-SAB-089..092`, `094`, `RN-028` |
| 19 | `NOTIFICACION` | `RF-SAB-074`, `084` |
| 20 | `AUDITORIA` | `RF-SAB-050`, `054`, `RN-012`, `RNF-SAB-006`, `017`, `030` |
| 21 | `PARAMETRO_SISTEMA` | `RF-SAB-010`, `RNF-SAB-019` |
