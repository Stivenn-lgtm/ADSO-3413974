# B4 · Presentación a la Contraparte y Guion de Negociación (10 Diapositivas · 10 Minutos)
## Producto G3-P2 · Sistema de Asistencia Biométrica (SAB) · Variante B

**Autor:** `@Stivenn-lgtm`  
**Base reutilizada:** Estructura de presentación de `03-execute/17-week/02-optional-activity/Presentación (1).pptx`, reorientada al enfoque de negociación por intereses (Fisher, Ury & Patton) y al orden del interés del cliente.

---

## 1. Declaración del Propósito de la Negociación

| Elemento de negociación | Definición concreta para SAB (Variante B) |
|---|---|
| **Objetivo de la negociación** | Aprobar el alcance técnico, el cronograma (`16` semanas), los niveles de servicio (`99,5 %`) y el presupuesto Año 1 (`$67.921.955 COP` IVA incluido) para iniciar ejecución en las 2 sedes de Neiva (Comercio e Industria). |
| **Posición ideal** | Contratar el paquete integral llave en mano (`4` lectores + `2` estaciones + desarrollo + nube + 12 meses soporte) por `$67.921.955 COP`, pago en 4 hitos `30/30/25/15`, SLA `99,5 %` y RPO `24 h`. |
| **Posición mínima aceptable (punto de reserva)** | Reducir margen comercial del `12 %` hasta mínimo `8 %` o descontar el suministro de las 2 estaciones de aula (`-$5.200.000` antes de IVA) si el cliente aporta PCs existentes certificados; **nunca** sacrificar seguridad biométrica Ley 1581, pruebas QA ni respaldos automáticos. |
| **Mejor Alternativa a un Acuerdo Negociado (MAAN / BATNA)** | Proponer una **Fase Piloto acotada a 1 sede** (`60` usuarios, ~`$39.500.000` con IVA) durante 8 semanas para demostrar retorno operativo antes de escalar a la segunda sede, o reasignar la capacidad del equipo a otro centro educativo interesado. |

---

## 2. Guion de 10 Diapositivas (Orden del Interés del Cliente · 10 Minutos)

### Diapositiva 1 · Portada y Propósito (`0:45 min`)
- **Mensaje:** *Sistema de Asistencia Biométrica (SAB) — Propuesta técnica y económica para las sedes Comercio e Industria de Neiva (Variante B).*
- **Objetivo de la sesión:** Validar alcance, costos, plazos y condiciones de servicio para acordar la versión final v1.1.

### Diapositiva 2 · El Problema Operativo Actual (`1:00 min`)
- Llamado a lista manual y planillas en papel restan entre `5` y `10` minutos por sesión, dificultan consolidar estadísticas entre las `2` sedes y carecen de trazabilidad ante excusas o suplantación.

### Diapositiva 3 · Beneficios Medibles para la Institución (`1:00 min`)
- Registro en segundos con **doble validación Huella + QR rotativo (15 s / ventana 10 s)**; eliminación de duplicados (`RN-06`); alertas automáticas al 3.er intento fallido (`RN-05`); reportes inmediatos en PDF/XLSX; cumplimiento total de **Ley 1581 de 2012** (baja biométrica al egreso).

### Diapositiva 4 · La Solución y Arquitectura Segura (`1:15 min`)
- Presentación de la arquitectura en **3 capas + API REST** (Python/FastAPI + PostgreSQL 16 + React), `4` nodos de despliegue (`HTTPS/443`, `mTLS/8443`, `TLS/5432` privado, `NTP/123`), cero datos biométricos en reportes/logs y patrón **Strategy** listo para contingencia manual.

### Diapositiva 5 · Respaldo Técnico, Proveedores y Licencias sin Riesgos (`1:00 min`)
- Software base 100 % open source permisivo (`$0` en licencias de SO/BD/backend/frontend, cero riesgo GPL/AGPL).
- Proveedores elegidos por matriz objetiva (`100 %` pesos): **DigitalOcean** (ahorro del `38,1 %` en TCO 36 m frente a AWS) y **HID U.are.U 4500** (`4` unidades con SDK gratuito y reposición local).

### Diapositiva 6 · Cronograma, Hitos y Ruta Crítica (`1:00 min`)
- `16` semanas (`80` días hábiles) en sprints Scrum con `6` hitos verificables (`H1` línea base → `H3` piloto biométrico en semana 8 → `H5` Go-Live semana 15 → `H6` capacitación y cierre semana 16).

### Diapositiva 7 · Inversión Transparente dentro del Tope (`1:15 min`)
- **Costo base + contingencia (7,40 %):** `$50.228.000` · **Precio sin IVA (margen 12 %):** `$57.077.273` · **IVA 19 %:** `$10.844.682` · **Total Año 1:** **`$67.921.955 COP`** (`$2.078.045` por debajo del tope de `$70.000.000`).
- **Años 2 y 3:** `$16.454.455 / año` (nube + licencias SaaS + soporte ANS).

### Diapositiva 8 · Gestión de Riesgos y Continuidad (`1:00 min`)
- `6` riesgos cuantificados (`R1` a `R6`); reserva de contingencia matemática de `$3.460.000` (`7,40 %`).
- Continuidad garantizada: modo manual de emergencia ante cortes de red/energía + respaldos diarios (`RPO ≤ 24 h`, `RTO ≤ 2 h`).

### Diapositiva 9 · Garantías, Propiedad Intelectual y ANS (`0:45 min`)
- `6` meses de garantía software, `12` meses hardware, cesión escrita de derechos patrimoniales (Ley 23/1982) y ANS con compensación por incumplimiento (`99,5 %` disponibilidad, p95 `≤ 3 s`).

### Diapositiva 10 · Siguientes Pasos y Preguntas (`1:00 min`)
- Recoger observaciones y sugerencias de la contraparte, cuantificar ajustes de parámetros en el Acta de Validación (`B5`), emitir versión `v1.1` y formalizar contrato.

---

## 3. Objeciones Anticipadas de la Contraparte y Respuestas Objetivas (4 ≥ 3 exigidas)

| # | Objeción probable del cliente | Respuesta basada en criterios objetivos y beneficio del negocio |
|---|---|---|
| **1** | *«El costo Año 1 de `$67,9 M` está cerca de nuestro tope de `$70 M`; ¿podemos bajar el precio quitando las pruebas automatizadas o los lectores de respaldo?»* | Quitar pruebas QA o lectores de respaldo aumenta la probabilidad de falla en clase (`R1` y `R5`), lo que cuesta más en soporte de emergencia. En cambio, si el SENA ya cuenta con `2` computadores en aula que cumplan `FT-SAB-HW-02`, podemos descontar `$5.200.000` (antes de margen/IVA), bajando el precio final en ~`$7,0 M` sin sacrificar calidad ni continuidad. |
| **2** | *«¿Qué pasa si un día se cae Internet o se daña el lector biométrico en el aula?»* | Por eso incluimos **2 lectores de respaldo** (`4` en total) y el módulo de **contingencia manual digital auditada (`CU-11`)** que distingue el origen del registro en los reportes, o permite cancelar la sesión con soporte. La clase nunca se detiene. |
| **3** | *«Nos preocupa el riesgo legal de almacenar huellas de los aprendices.»* | SAB cumple estrictamente la **Ley 1581 de 2012**: no guarda imágenes crudas de huella, exige consentimiento informado previo (`RF-BIO-051`), cifra la referencia en reposo con AES-256, bloquea su salida en reportes/logs y ejecuta **eliminación verificable al egreso** (`CU-15`). |
| **4** | *«¿Podemos exigir `99,9 %` de disponibilidad y `RPO = 4 horas` sin aumentar el presupuesto?»* | Pasar de `99,5 %` a `99,9 %` exige arquitectura multi-nodo activa-activa y base de datos replicada administrada, lo que elevaría el costo de nube en más de `$4.200.000/año`. En cambio, podemos mejorar el **RPO a `12 horas`** (dos respaldos diarios automáticos) y reducir el **tiempo de respuesta de soporte crítico a `2 horas`** con un incremento marginal acotado que mantiene el proyecto bajo el tope de `$70 M`. |
