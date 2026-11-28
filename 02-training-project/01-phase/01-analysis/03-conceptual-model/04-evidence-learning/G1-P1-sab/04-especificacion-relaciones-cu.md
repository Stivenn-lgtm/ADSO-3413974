# Especificación de Actores y Relaciones del Diagrama de Casos de Uso — SAB (v2.3)

**Producto:** G1-P1 · **Diagrama:** [04-diagrama-casos-de-uso.svg](./04-diagrama-casos-de-uso.svg) · **Fuente editable:** [04-diagrama-casos-de-uso.drawio](./04-diagrama-casos-de-uso.drawio)

---

## 1. Frontera del Sistema y Actores

Todos los actores se ubican **fuera del rectángulo de frontera** (`Sistema de Asistencia Biométrica — SAB`):

| Tipo de actor | Actor | Rol en SAB (`SRS-SAB-001` v2.3) |
|---|---|---|
| **Superactor (Generalización)** | `Usuario` | Agrupa los casos comunes de acceso y cuenta: `CU-01 Iniciar sesión y gestionar acceso` y `CU-30 Crear cuenta por rol`. |
| **Actor primario** | `Aprendiz` *(hereda de `Usuario`)* | Registra asistencia (`CU-08`), enrola/gestiona su credencial (`CU-04`), envía excusas (`CU-13`) y consulta su historial, indicadores, competencias y notificaciones (`CU-19/21/22/23`). |
| **Actor primario** | `Instructor` *(hereda de `Usuario`)* | Abre y cierra sesiones con QR/código manual (`CU-05`, `CU-10`), atiende contingencias y cancelaciones (`CU-11`, `CU-12`), revisa incidencias y excusas (`CU-09`, `CU-14`), y consulta estados de validación, competencias y reportes de sus fichas (`CU-15`, `CU-22`, `CU-27`). |
| **Actor primario** | `Superadmin` *(hereda de `Usuario`)* | Gestiona catálogos institucionales y líder (`CU-02/16`, `CU-24`), asigna horarios sin cruces (`CU-25`), administra novedades (`CU-26`), resuelve excusas (`CU-28`), consulta tablero institucional y auditoría (`CU-29`, `CU-18`) y ejecuta supresión de datos biométricos (`CU-17`). |
| **Actor secundario** | `Servicio de Cotejo Facial` | Servicio externo aprobado que responde el cotejo facial individual en `CU-06` (éxito, rechazo o error técnico; nunca guarda imágenes en bitácoras). |
| **Actor secundario** | `Autenticador WebAuthn` | Credencial estándar W3C del dispositivo usada en `CU-04` y `CU-06` (confirma credencial del dispositivo sin asumir huella, `RN-021`). |
| **Actor secundario** | `Servidor SMTP / Reloj NTP` | Envía enlaces de recuperación de 15 min (`CU-01`) y provee referencia horaria sincronizada (`≤ 2 s`) para rotación de QR/códigos y puntualidad (`CU-05`, `CU-08`). |

---

## 2. Justificación de Relaciones UML (`«include»`, `«extend»` y Generalización)

| Relación | Origen → Destino | Tipo | Justificación según reglas de negocio de `SRS-SAB-001` v2.3 |
|---|---|---|---|
| **R1** | `CU-08 Registrar asistencia` → `CU-07 Validar QR o código` | **`«include»`** | **Obligatorio siempre (`RN-003`):** ningún aprendiz puede pasar a verificar identidad ni registrar asistencia ordinaria sin validar primero un QR (15 s) o código manual temporal (60 s) vigente de su ficha. |
| **R2** | `CU-08 Registrar asistencia` → `CU-06 Verificar identidad` | **`«include»`** | **Obligatorio siempre (`RN-003`, `RN-018`):** el código temporal no reemplaza la verificación de identidad; toda marca ordinaria requiere superar reconocimiento facial o WebAuthn dentro de la ventana de `60 s`. |
| **R3** | `CU-09 Escalar incidencia` → `CU-06 Verificar identidad` | **`«extend»`** | **Condicional (`RN-005`, `RF-SAB-028`):** solo se dispara cuando el aprendiz acumula **3 fallos de identidad** en una misma sesión (los fallos técnicos no suman). Punto de extensión: *«3 intentos fallidos de identidad»*. |
| **R4** | `CU-11 Registrar asistencia manual` → `CU-05 Abrir sesión y emitir QR/código` | **`«extend»`** | **Opcional/condicional (`RN-007`, `RN-015`):** se activa únicamente cuando no hay cámara, falla el servicio facial/WebAuthn o el aprendiz tiene alternativa supervisada autorizada, exigiendo motivo y responsable. |
| **R5** | `CU-12 Cancelar clase` → `CU-05 Abrir sesión y emitir QR/código` | **`«extend»`** | **Opcional/condicional (`RN-008`, `RN-017`):** solo ocurre si la clase debe suspenderse; exige motivo y soporte adjunto y evita que se generen ausencias. |
| **R6** | `Aprendiz`, `Instructor`, `Superadmin` ▷ `Usuario` | **Generalización** | Evita dibujar líneas repetidas desde los tres roles hacia `CU-01` y `CU-30`, manteniendo legible la frontera del sistema y respetando que el formulario de `CU-30` pide ficha solo al `Aprendiz`. |

---

## 3. Verificación de Reglas de Calidad UML
- **Sin ciclos:** Ningún caso incluido vuelve a incluir al caso base.
- **Sin CRUD fragmentado:** Las operaciones sobre sedes, fichas, ambientes, horarios y novedades se agrupan por objetivo con valor para el actor, separando solo acciones con reglas propias (como `CU-16 Reasignar líder` o `CU-12 Cancelar clase`).
- **Trazabilidad total:** Los `30` casos de uso consolidados en los `7` módulos cubren los **`100 RF`** (`RF-SAB-001` a `RF-SAB-100`).
