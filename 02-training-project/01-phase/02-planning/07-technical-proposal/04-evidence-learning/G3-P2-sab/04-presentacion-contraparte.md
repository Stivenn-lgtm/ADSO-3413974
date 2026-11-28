# B4 · Presentación a la Contraparte y Estrategia de Negociación — SAB (v2.3)

**Producto:** G3-P2 · **Formato:** Guion estructurado de **10 diapositivas (10 minutos)** orientado al interés del cliente (SENA CIES Neiva).

---

## 1. Declaración del Propósito de Negociación
- **Objetivo de la reunión:** Validar el alcance técnico (`SRS-SAB-001` v2.3), el presupuesto Variante B (`$67.602.578 COP` v1.0 con IVA), los riesgos y el ANS para cerrar los acuerdos de versión `v1.1`.
- **Posición ideal:** Aprobar v1.0 completa (`$67.602.578 COP`, `16` semanas, `RPO 24 h`, respuesta crítica `4 h`, pago `30/30/25/15`).
- **Posición mínima aceptable:** Mantener utilidad mínima `≥ 8 %`, respetar el tope **`$70.000.000 COP`** sin incluir clúster `99,9 %` ni integración SOFIA Plus, y ajustar parámetros de operación (`RPO 12 h` o respuesta crítica `2 h`) únicamente con su reconocimiento presupuestal dentro del tope.
- **BATNA (Mejor alternativa a un acuerdo negociado):** Entregar una **Fase 1 piloto** sin compra de estaciones nuevas (usando computadores existentes del centro y operando inicialmente con WebAuthn + contingencia manual mientras el centro aprueba el servicio facial), reduciendo la inversión inicial en `~$6,9 M` antes de IVA.

---

## 2. Guion de las `10` Diapositivas (`10` Minutos)

| Diap. | Tiempo | Enfoque (interés del cliente) | Contenido concreto y cifras clave |
|---:|---|---|---|
| **01** | `0:45` | Portada y propósito | Propuesta Técnica SAB v1.0 (`PT-SAB-2026-001`) · Variante B (`120` usuarios, `30` concurrentes, `2` sedes Neiva, `99,5 %`) · Proponente `@Stivenn-lgtm`. |
| **02** | `1:00` | El problema real en sedes | Llamado a lista manual, papeleo, dificultad para controlar retardos, excusas, novedades y cruces de horario en Comercio e Industria. |
| **03** | `1:00` | Beneficios directos para el centro | Registro en `≤ 30 s`, cero duplicados, horarios sin cruces (`RN-027`), alternativa supervisada sin biometría (`RN-015`), cumplimiento Ley 1581 y reportes PDF/XLSX al cierre. |
| **04** | `1:15` | Solución y experiencia por rol | `3` roles reales (`Aprendiz`, `Instructor`, `Superadmin`); QR `15 s` / código manual `60 s` → cámara guiada (solo apellido) o WebAuthn (sin lectores USB de huella ni GPS). |
| **05** | `1:00` | Arquitectura y despliegue | 3 capas + REST `/api/v1` en Docker Compose (`4 vCPU / 8 GB RAM / 160 GB NVMe`), PostgreSQL 16 (`21` tablas 3FN), cámaras Full HD UVC y servicios externos controlados. |
| **06** | `1:00` | Selección objetiva de proveedores | Comparativo sin marcas: DigitalOcean (`89,5` pts, TCO 36 m `$9,21 M` vs AWS `$14,90 M`) y Logitech C920s Pro HD (`94,0` pts, TCO `$1,38 M` vs Poly `$1,94 M`). |
| **07** | `1:15` | Inversión y cumplimiento del tope | Subtotal `$47.768.000` + Contingencia `$3.360.000` (`7,03 %`) + Margen `10 %` + IVA `19 %` = **`$67.602.578 COP`** (holgura `$2.397.422` bajo `$70M`); Años 2–3: `$17.040.800/año`. |
| **08** | `1:00` | Cronograma y hitos de pago | `16` semanas (`80` días hábiles, EDT `12` tareas con ruta crítica CPM); pagos ligados a entregables verificados (`30 % H1`, `30 % H3`, `25 % H4–H5`, `15 % H6`). |
| **09** | `0:45` | Riesgos, privacidad y garantías | `6` riesgos cuantificados (incluye demora en aprobación facial mitigada con WebAuthn/manual), garantía `6` m software / `12` m hardware y cesión escrita de derechos patrimoniales. |
| **10** | `1:00` | Siguientes pasos y validación | Revisión de observaciones, firma del acta de validación (`B5`), cierre de versión `v1.1` y verificación de contrato/ANS (`B6`). |

---

## 3. Objeciones Previstas y Respuestas Preparadas (`4` Objeciones ≥ `3` Exigidas)

1. **«¿Por qué no usamos lectores USB de huella en lugar de cámara/WebAuthn?»**  
   *Respuesta:* `SRS-SAB-001` v2.3 define expresamente acceso web multidispositivo sin almacenar imágenes de huellas, priorizando QR/código manual + cámara/WebAuthn y alternativa supervisada. Esto elimina drivers propietarios, reduce el costo de periféricos y protege mejor la privacidad.
2. **«¿Qué pasa si la oficina jurídica tarda en aprobar el proveedor de reconocimiento facial?»**  
   *Respuesta:* El diseño con patrón `Strategy` y el requisito `RF-SAB-070` permiten desactivar el proveedor facial por configuración y operar desde el día 1 con **WebAuthn** y **alternativa supervisada**, sin detener el despliegue ni perder la inversión.
3. **«Queremos disponibilidad `99,9 %` en lugar de `99,5 %` con servidores redundantes.»**  
   *Respuesta:* Elevar a clúster activo-activo `99,9 %` (propio de Variante D) sumaría `+$6,6 M` en costo base (`+$8,73 M` con margen e IVA), llevando el proyecto a `$76,33 M` y rompiendo el tope de `$70 M`. Con `99,5 %` + `RPO 12 h` + contingencia manual, el servicio nunca paraliza una clase.
4. **«¿Podemos pagar menos en el primer año o mejorar los respaldos y el soporte?»**  
   *Respuesta:* Tenemos `$2.397.422` de holgura bajo el tope de `$70 M`: podemos invertir parte de esa holgura en reducir el `RPO` de `24 h` a `12 h` y bajar la respuesta crítica de `4 h` a `2 h` en horario académico, quedando aún por debajo de `$70 M` (`$69.268.578`).
