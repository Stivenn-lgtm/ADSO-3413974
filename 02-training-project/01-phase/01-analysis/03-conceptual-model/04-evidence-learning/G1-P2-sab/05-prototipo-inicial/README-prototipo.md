# Prototipo Inicial (Mockup Ajustado — G1-P2)
## Sistema de Asistencia Biométrica (SAB)

**Autor:** `@Stivenn-lgtm`  
**Base reutilizada:** `03-execute/17-week/02-optional-activity/sena_asistencia. (3).zip` (sistema de diseño Material Design 3 con verde institucional SENA `#226d00`, paleta de superficies `#f7f9ff` y tipografía Inter).

## Ajustes Realizados respecto a la Versión de Semana 17
1. **Eliminación de geolocalización GPS:** Las pantallas originales de semana 17 incluían un mapa GPS ("radio 30 metros / Dentro del rango"), contradiciendo la sección 1.5 del `SRS-SAB-001` v1.1 (*"No se asume en esta versión geolocalización GPS"*). Se reemplazó por la doble validación **Huella digital + QR rotativo (15 s / ventana 10 s / 3 intentos)**.
2. **Rotulación explícita por Caso de Uso:** Cada pantalla lleva encabezado con su identificador de caso de uso y requisitos atendidos, eliminando pantallas huérfanas (Criterio C5 de `Rubricas_G1.md`).
3. **Incorporación de contingencia, incidencias y excusas:** Se construyeron las vistas de modo manual de emergencia / cancelación (`CU-11`), buzón de incidencias (`CU-10`) y radicación/recepción de excusas (`CU-13`), inexistentes en semana 17.
4. **Privacidad:** Se reemplazaron nombres y documentos reales/aparentes por etiquetas ficticias (`Aprendiz Demo 01..09`).

## Catálogo de Pantallas (4 pantallas — mínimo exigido: 3)
| # | Archivo | Caso de Uso atendido | Requisitos cubiertos |
|---|---|---|---|
| 1 | [pantalla-01-cu06-abrir-sesion-qr.svg](./pantalla-01-cu06-abrir-sesion-qr.svg) | `CU-06 Abrir y gestionar sesión con QR` | `RF-BIO-018` a `021`, `023`, `044` |
| 2 | [pantalla-02-cu07-asistencia-huella-qr.svg](./pantalla-02-cu07-asistencia-huella-qr.svg) | `CU-07 Registrar asistencia biométrica y QR` (`CU-08`, `CU-09`) | `RF-BIO-024` a `030`, `051` |
| 3 | [pantalla-03-cu11-contingencia-incidencias.svg](./pantalla-03-cu11-contingencia-incidencias.svg) | `CU-11 Registrar asistencia manual o cancelar sesión` y `CU-10` | `RF-BIO-031` a `039`, `050` |
| 4 | [pantalla-04-cu13-excusas-y-soportes.svg](./pantalla-04-cu13-excusas-y-soportes.svg) | `CU-13 Gestionar excusas y soportes` | `RF-BIO-040` a `043`, `RN-09` |
