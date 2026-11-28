# Prototipo Inicial Ajustado a `SRS-SAB-001` v2.3 y Mockup BioSENA

**Producto:** G1-P2 · **Base visual reutilizada:** Mockups semana 17 (`sena_asistencia`, Material Design 3 verde SENA) y lineamientos del mockup web BioSENA descritos en `SRS-SAB-001` v2.3 (sin GPS, sin vigilancia continua y sin pantallas de lector USB de huella).

## Pantallas Entregadas (Rotuladas con Casos de Uso)

| Archivo SVG | Pantalla | Casos de uso cubiertos | Reglas de `SRS-SAB-001` v2.3 reflejadas |
|---|---|---|---|
| [pantalla-01-acceso-y-registro-rol.svg](./pantalla-01-acceso-y-registro-rol.svg) | Acceso y creación de cuenta según rol | `CU-01`, `CU-30`, `CU-03` | Selector de rol (`Aprendiz`, `Instructor`, `Superadmin`); el campo **Número de ficha** aparece únicamente para `Aprendiz` (`RF-SAB-095`, `RF-SAB-096`); aviso de autorización en servidor para roles de personal. |
| [pantalla-02-asistencia-aprendiz-camara.svg](./pantalla-02-asistencia-aprendiz-camara.svg) | Registro de asistencia del aprendiz | `CU-07`, `CU-06`, `CU-08`, `CU-19`, `CU-21` | Paso 1: QR (15 s) o código manual (60 s); Paso 2: cámara con marco guiado mostrando **solo el apellido** del aprendiz autenticado (`RF-SAB-098`, `099`), botón **WebAuthn** (informado como credencial del dispositivo, nunca llamado «huella», `RF-SAB-100`) y enlace visible a **alternativa supervisada sin biometría** (`RN-015`). |
| [pantalla-03-sesion-instructor-contingencia.svg](./pantalla-03-sesion-instructor-contingencia.svg) | Sesión activa, incidencias y contingencia | `CU-05`, `CU-09`, `CU-10`, `CU-11`, `CU-12`, `CU-27` | Proyección de QR rotativo (15 s) + código manual (60 s), lista en vivo de confirmados/pendientes/rechazados sin datos biométricos (`RF-SAB-093`), registro manual con motivo obligatorio, cancelar clase con soporte y exportación PDF/XLSX. |
| [pantalla-04-superadmin-horarios-novedades.svg](./pantalla-04-superadmin-horarios-novedades.svg) | Panel Superadmin: horarios y novedades | `CU-25`, `CU-26`, `CU-24`, `CU-29`, `CU-18` | Asignación de horarios con alerta de bloqueo por cruce de ficha/instructor/ambiente (`RF-SAB-087`), gestión de novedades institucionales (borrador/publicar/fijar/retirar) y acceso a auditoría de solo lectura. |
