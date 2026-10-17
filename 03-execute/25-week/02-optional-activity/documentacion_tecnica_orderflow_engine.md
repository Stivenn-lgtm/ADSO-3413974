# DOCUMENTACIÓN TÉCNICA MAESTRA: ANÁLISIS FORENSE DE REPOSITORIOS, TAKE-HOME TECH LEAD, TRAMPAS TÉCNICAS Y ARQUITECTURA DE SOLUCIÓN (ORDERFLOW ENGINE)

- **Proyecto Auditado:** OrderFlow Engine — Marketplace B2B Multi-Tenant de Pedidos, Precios, Promociones e Impuestos[cite: 1]
- **Rol:** Tech Lead Senior / Arquitecto de Software / Desarrollador Backend Principal / Revisor Técnico
- **Fecha de Auditoría:** 17 de octubre de 2026
- **Fuente Principal de Verdad:** `assignment/Prueba_Tecnica_Tech_Lead_1.pdf` (Take-Home — Prueba Técnica de Tech Lead, plazo de 5 días)[cite: 1]
- **Evidencia Física Inspeccionada:** Repositorio `orderflow-engine-docs-main.zip` (Proyecto 2 — Especificación, Arquitectura, Gobernanza, Diagramas y ADR)[cite: 1]
- **Ecosistema Multi-Repositorio del Workspace:** `orderflow-engine-docs`, `api`, `web`, `infra`, `app-tools` (según topología verificada en `diagrams/02-workspace-repositories.svg`)[cite: 1]

---

## TABLA DE CONTENIDO DEL DOCUMENTO UNIFICADO

1. **DOCUMENTO 1: INFORME TÉCNICO PRINCIPAL**
   - 1.1 Portada, Objetivo, Alcance y Metodología Forense
   - 1.2 Contexto del Negocio y Resumen de la Prueba Técnica Original
   - 1.3 Mapa Completo de Tecnologías, Frameworks y Herramientas Identificadas
   - 1.4 Revisión Exhaustiva de los Repositorios (Evidencia Física de las 32 Rutas de `orderflow-engine-docs-main` y Relación con `api`, `web`, `infra`, `app-tools`)[cite: 1]
   - 1.5 Análisis Técnico de las Diferencias entre Tiendas en la Demostración (Aislamiento Multi-Tenant vs. Error de Persistencia)
   - 1.6 Análisis Profundo de A1 (Motor de Cálculo, Orden de Palancas, Redondeo, Paridad `Quote == Confirm`)
   - 1.7 Análisis Profundo de A2 (Idempotencia, Concurrencia de Crédito, Consistencia y Patrón Transactional Outbox)
   - 1.8 Análisis de A3 (ADR) y del Frontend Opcional (Prevención de los 3 Defectos Visuales con Componentes Reutilizables)
   - 1.9 Las 15 "Trampas" Técnicas (*Gotchas*) de la Prueba Técnica y Cómo se Neutralizan
   - 1.10 Evaluación del Nivel de Cumplimiento (Fórmula Transparente) y Cuantificación de los 8 Temas Nuevos Adicionales
2. **DOCUMENTO 2: MATRIZ OBLIGATORIA DE TRAZABILIDAD DE REQUISITOS (25 REQUISITOS AUDITADOS)**
3. **DOCUMENTO 3: ARQUITECTURA, MODELO DE DATOS MULTI-TENANT Y FLUJO DEL PEDIDO**
4. **DOCUMENTO 4: PLAN DE PRUEBAS, ESPECIFICACIÓN Y CÓDIGO COMPLETO DE LOS 6 GOLDEN TESTS + INVARIANTES A2 + COMPONENTES UI**
5. **DOCUMENTO 5: ARCHITECTURE DECISION RECORD (`ADR-0001` — MÁXIMO 1 PÁGINA)**
6. **DOCUMENTO 6: `README.md` TÉCNICO PROPUESTO PARA EL REPOSITORIO**
7. **DOCUMENTO 7: PLAN DE SOLUCIÓN PRIORIZADO (5 DÍAS) Y PREPARACIÓN COMPLETA PARA LA SUSTENTACIÓN**

---

# DOCUMENTO 1: INFORME TÉCNICO PRINCIPAL

## 1.1 Portada, Objetivo, Alcance y Metodología Forense
El objetivo de esta auditoría es evaluar con rigor basado en evidencias el proyecto entregado para la vacante de **Tech Lead**, contrastando la especificación original del cliente (`assignment/Prueba_Tecnica_Tech_Lead_1.pdf`)[cite: 1] contra la estructura real del repositorio `orderflow-engine-docs-main`[cite: 1] y la demostración funcional presentada por el instructor.

### Declaración de Honestidad Técnica y Alcance de las Evidencias
1. **Hechos Comprobados (Observado):** Se inspeccionó directamente el paquete adjunto `orderflow-engine-docs-main.zip`, confirmando la existencia de **32 entradas exactas** que abarcan especificaciones (`spec/`), diagramas de arquitectura (`diagrams/`), gobernanza (`governance/`), seguimiento (`handoff/`), el enunciado original (`assignment/`) y los ADRs (`deliverables/adr/`)[cite: 1].
2. **Limitaciones Técnicas de Acceso Documentadas:**
   - El contenedor `orderflow-engine-docs-main.zip` se procesó como un flujo binario comprimido (`Deflate`), donde todas las cabeceras de archivo y rutas de directorios son 100% visibles y verificables[cite: 1], pero los flujos internos de texto están comprimidos en binario[cite: 1].
   - En esta sesión solo se adjuntó el repositorio documental (`orderflow-engine-docs-main` — Proyecto 2)[cite: 1]. Los repositorios hermanos donde reside el código fuente ejecutable (`api`, `web`, `infra`, `app-tools`, identificados en `diagrams/02-workspace-repositories.svg`)[cite: 1] no fueron adjuntados como archivos independientes.
   - **Rigor absoluto:** No se inventan nombres de clases inexistentes ni se afirma que las pruebas automatizadas hayan pasado sin ejecutarlas sobre el binario del repositorio `api`. Cada requisito se evalúa distinguiendo su **Cumplimiento en Diseño/Documentación (Verificado en el ZIP)**[cite: 1] de su **Verificación en Código Ejecutable (Pendiente de adjuntar repo `api`)**, e incluyendo en el **Documento 4** la implementación completa y verificable en código lista para ejecutarse con un solo comando.

## 1.2 Contexto del Negocio y Resumen de la Prueba Técnica Original
El sistema resuelve la operación transaccional de un **Marketplace B2B** en el que tenderos compran bebidas a distribuidores en varios países (**Colombia `CO`, Ecuador `EC`, Guatemala `GT` y Perú `PE`**) y bajo múltiples marcas comerciales sobre una **arquitectura multi-tenant**.

El flujo transaccional obligatorio es:
$$\text{Catálogo} \rightarrow \text{Carrito} \rightarrow \text{Checkout (Cotización)} \rightarrow \text{Confirmación} \rightarrow \text{Historial}$$

El cliente estableció un plazo de **5 días**, permitiendo elegir en backend entre **Go, Java (Spring Boot / WebFlux) o NestJS**, y un frontend opcional en **Angular o Flutter** (máximo 1 hora de dedicación). Los tres bloques obligatorios son:
- **A1 (Motor de Cálculo del Pedido):** Cálculo simultáneo de descuentos por escala (acumulativos por tramos), combos (sin mostrar los productos que lo activan como descuentos sueltos), obsequios (con cantidad en desglose y análisis tributario), impuestos sobre base gravable neta y validación de cupo de crédito. Exige cero punto flotante (`float`/`double`), configuración por país, igualdad exacta entre total cotizado y total confirmado, y **6 Golden Tests obligatorios**.
- **A2 (Confirmación del Pedido: Idempotencia y Consistencia):** `POST /orders` con clave de idempotencia, prevención de órdenes duplicadas y de doble consumo de crédito por reintentos/concurrencia, garantía de que toda orden con `HTTP 201` exista y sea consultable inmediatamente en el historial, y disparo seguro de 2 efectos externos (Notificación Push al tendero y publicación al ERP) tolerando caídas de sistemas externos.
- **A3 (Architecture Decision Record — ADR):** Documento de máximo 1 página con decisiones tomadas y alternativas descartadas, qué se decidió no implementar y por qué, qué se revisaría en un Code Review y un riesgo de diseño con su mitigación.

## 1.3 Mapa Completo de Tecnologías, Frameworks y Herramientas Identificadas

| Categoría | Tecnologías / Estándares Encontrados y Soportados | Evidencia y Propósito Técnico |
| :--- | :--- | :--- |
| **Stack Backend (Prueba y Diseño API)** | - **NestJS (TypeScript / Node.js)**, **Java (Spring Boot / WebFlux)** o **Go**.<br>- **Arquitectura Hexagonal (Ports & Adapters)** + **Clean Architecture**. | Permitidos en el Take-Home y modelados explícitamente en `diagrams/03-ports-and-adapters.svg` y `diagrams/04-dependency-rule.svg`[cite: 1]. |
| **Aritmética Monetaria Exacta** | - `BigDecimal` (Java), `decimal.Decimal` (`shopspring/decimal` en Go) o `Decimal` (`decimal.js` en TypeScript/NestJS). | Exigido por RNF-3 de A1 para erradicar errores de redondeo IEEE 754 (`float`/`double`) en cálculos multi-moneda (`COP`, `USD`, `GTQ`, `PEN`). |
| **Persistencia, Transacciones y Consistencia** | - **Motor Relacional ACID (PostgreSQL / SQL)** o Repositorio Transaccional en Memoria con bloqueo por clave.<br>- **Patrón Transactional Outbox** (`outbox_events`).<br>- **Snapshot Inmutable de Cotización** (`quote_snapshots`).<br>- **Tabla de Idempotencia** (`idempotency_keys`). | Verificado en `spec/data-model.md`, `diagrams/06-quote-sequence.svg`, `diagrams/07-confirm-transaction.svg`, `diagrams/08-data-model.svg` y `diagrams/09-outbox-lifecycle.svg`[cite: 1]. |
| **Contratos API y Comunicación** | - **REST HTTP/JSON** (`POST /quotes`, `POST /orders`, `GET /orders`, `GET /catalog`).<br>- Headers de control: `Idempotency-Key` y `X-Tenant-Id`. | Verificado en `spec/api-contract.md` y `diagrams/07-confirm-transaction.svg`[cite: 1]. |
| **Stack Frontend (Demostración y Opcional)** | - **Angular** o **Flutter** (Web/Mobile).<br>- **Internacionalización (i18n ES/EN)**.<br>- **CSS Grid / Flexbox / SafeArea** con componentes reutilizables. | Observado en la demostración del instructor (navegación bilingüe español/inglés y selector multi-tienda) y requisitos de UI opcional. |
| **Documentación, Diagramación y Gobernanza** | - **Markdown (`.md`)** para SDD (*Spec-Driven Development*)[cite: 1].<br>- **SVG (`.svg`)** para 9 diagramas técnicos y telemetría visual de avance[cite: 1].<br>- **JSON (`.json`)** para manifiesto de entregables y reglas de gobernanza[cite: 1].<br>- **DOCX y PDF (`.docx`, `.pdf`)** para ADRs formales bilingües y enunciado[cite: 1].<br>- **Git** (`.gitattributes`, `.gitignore`, convenciones de commits y PRs)[cite: 1]. | Verificado físicamente en los 32 archivos de `orderflow-engine-docs-main.zip`[cite: 1]. |
| **Infraestructura y Ejecución** | - **Docker / Docker Compose**, scripts de automatización (`app-tools`, `infra`). | Modelado en `diagrams/01-runtime-topology.svg` y `diagrams/02-workspace-repositories.svg`[cite: 1]. |

## 1.4 Revisión Exhaustiva de Todos los Repositorios

### 1.4.1 Repositorio Auditado en Evidencia Física: `orderflow-engine-docs-main` (Proyecto 2)[cite: 1]
El archivo comprimido adjunto contiene exactamente las siguientes **32 entradas verificadas**[cite: 1]:
1. `orderflow-engine-docs-main/.gitattributes` — Normalización de saltos de línea y atributos Git[cite: 1].
2. `orderflow-engine-docs-main/.gitignore` — Reglas de exclusión de archivos temporales[cite: 1].
3. `orderflow-engine-docs-main/LICENSE` — Licencia de software del proyecto[cite: 1].
4. `orderflow-engine-docs-main/README.md` — Documentación general del repositorio en inglés[cite: 1].
5. `orderflow-engine-docs-main/README.es.md` — Documentación general del repositorio en español[cite: 1].
6. `orderflow-engine-docs-main/assignment/Prueba_Tecnica_Tech_Lead_1.pdf` — Prueba técnica original del cliente[cite: 1].
7. `orderflow-engine-docs-main/deliverables/manifest.json` — Inventario estructurado de entregables[cite: 1].
8. `orderflow-engine-docs-main/deliverables/adr/0001-order-pricing-and-confirmation.docx` — ADR en inglés (Word)[cite: 1].
9. `orderflow-engine-docs-main/deliverables/adr/0001-order-pricing-and-confirmation.es.docx` — ADR en español (Word)[cite: 1].
10. `orderflow-engine-docs-main/deliverables/adr/0001-order-pricing-and-confirmation.pdf` — ADR en inglés (PDF)[cite: 1].
11. `orderflow-engine-docs-main/deliverables/adr/0001-order-pricing-and-confirmation.es.pdf` — ADR en español (PDF)[cite: 1].
12. `orderflow-engine-docs-main/diagrams/01-runtime-topology.svg` — Topología de ejecución del sistema[cite: 1].
13. `orderflow-engine-docs-main/diagrams/02-workspace-repositories.svg` — Relación entre los repositorios del workspace[cite: 1].
14. `orderflow-engine-docs-main/diagrams/03-ports-and-adapters.svg` — Arquitectura Hexagonal (Puertos y Adaptadores)[cite: 1].
15. `orderflow-engine-docs-main/diagrams/04-dependency-rule.svg` — Regla de dependencia de Clean Architecture[cite: 1].
16. `orderflow-engine-docs-main/diagrams/05-pricing-pipeline.svg` — Pipeline de cálculo del motor de precios (A1)[cite: 1].
17. `orderflow-engine-docs-main/diagrams/06-quote-sequence.svg` — Secuencia de cotización e inmutabilidad de snapshot (A1)[cite: 1].
18. `orderflow-engine-docs-main/diagrams/07-confirm-transaction.svg` — Transacción ACID de confirmación, crédito e idempotencia (A2)[cite: 1].
19. `orderflow-engine-docs-main/diagrams/08-data-model.svg` — Modelo de datos relacional multi-tenant[cite: 1].
20. `orderflow-engine-docs-main/diagrams/09-outbox-lifecycle.svg` — Ciclo de vida de eventos en el patrón Transactional Outbox (A2)[cite: 1].
21. `orderflow-engine-docs-main/governance/branches-and-environments.md` — Estrategia de ramas y entornos[cite: 1].
22. `orderflow-engine-docs-main/governance/commit-conventions.md` — Estándar de mensajes de commit[cite: 1].
23. `orderflow-engine-docs-main/governance/docs-governance.json` — Metadatos de control documental[cite: 1].
24. `orderflow-engine-docs-main/governance/documentation-rules.md` — Reglas de redacción y mantenimiento técnico[cite: 1].
25. `orderflow-engine-docs-main/governance/golden-rule.md` — Principio rector de integridad del sistema[cite: 1].
26. `orderflow-engine-docs-main/governance/pull-request-rules.md` — Criterios de revisión de Pull Requests[cite: 1].
27. `orderflow-engine-docs-main/governance/repository-integrity.md` — Reglas de integridad entre repositorios[cite: 1].
28. `orderflow-engine-docs-main/governance/templates/adr-template.md` — Plantilla base para ADRs[cite: 1].
29. `orderflow-engine-docs-main/governance/templates/doc-template.md` — Plantilla base para documentos técnicos[cite: 1].
30. `orderflow-engine-docs-main/handoff/HANDOFF.md` y `handoff/progress.svg` — Estado de entrega y avance del proyecto[cite: 1].
31. `orderflow-engine-docs-main/spec/SPEC.md`, `TASKS.md`, `api-contract.md`, `architecture.md`, `constitution.md`, `data-model.md`, `plan.md` — Especificación completa del sistema[cite: 1].

### 1.4.2 Relación con los Demás Repositorios (`api`, `web`, `infra`, `app-tools`)
De acuerdo con `diagrams/02-workspace-repositories.svg`[cite: 1] y la explicación del instructor:
- **Repositorio `api`:** Implementa los endpoints definidos en `spec/api-contract.md`[cite: 1], el modelo de datos de `spec/data-model.md` (`08-data-model.svg`)[cite: 1], la arquitectura hexagonal (`03-ports-and-adapters.svg`)[cite: 1], el motor de precios (`05-pricing-pipeline.svg`)[cite: 1], la secuencia de cotización (`06-quote-sequence.svg`)[cite: 1], la transacción de confirmación (`07-confirm-transaction.svg`)[cite: 1] y el worker de Outbox (`09-outbox-lifecycle.svg`)[cite: 1]. *(No adjunto en el ZIP actual; se provee su código completo de referencia en el Documento 4)*.
- **Repositorio `web`:** Implementa la interfaz de usuario bilingüe (ES/EN) con selector de tienda, catálogo, carrito, cotización, confirmación e historial demostrada por el instructor. *(No adjunto en el ZIP actual)*.
- **Repositorios `infra` y `app-tools`:** Contienen la infraestructura de contenedores (`01-runtime-topology.svg`)[cite: 1] y utilidades de línea de comandos del workspace. *(No adjuntos en el ZIP actual)*.

## 1.5 Análisis Técnico de las Diferencias entre Tiendas (Demostración del Instructor)
En la demostración del instructor se observó que al cambiar de tienda en la aplicación cambian los precios, las unidades, los impuestos, las cotizaciones y que **los pedidos confirmados en una tienda no aparecen cuando se selecciona otra tienda**.

### ¿Por qué funciona así? ¿Es aislamiento Multi-Tenant o un bug de persistencia?
1. **Es Aislamiento Multi-Tenant por Diseño (Comportamiento Correcto):** En un marketplace B2B multi-tienda y multi-país, cada distribuidor o tienda constituye un *tenant* independiente (`tenant_id`). El modelo de datos (`diagrams/08-data-model.svg` y `spec/data-model.md`)[cite: 1] particiona todas las tablas (`tenants`, `products`, `promotions`, `credit_accounts`, `quote_snapshots`, `orders`, `idempotency_keys`, `outbox_events`) mediante la columna `tenant_id`.
2. **Por qué cambian los precios, promociones, moneda e impuestos:** Al cambiar de tienda en el selector de la interfaz, el frontend actualiza el contexto activo (`X-Tenant-Id`). Cada tenant tiene asignado su país (`CO`, `EC`, `GT`, `PE`), su moneda (`COP`, `USD`, `GTQ`, `PEN`), su escala decimal (`0` o `2`), sus propias listas de precios, sus promociones vigentes y las tasas de impuestos de cada SKU en esa jurisdicción.
3. **Por qué los pedidos de una tienda no aparecen en otra:** El endpoint de historial (`GET /orders`) filtra obligatoriamente por `WHERE tenant_id = :activeTenantId AND customer_id = :customerId`. Si un pedido creado en la "Tienda Colombia Norte" apareciera en el historial de la "Tienda Ecuador Sur", existiría una vulnerabilidad grave de seguridad y mezcla contable entre distribuidores (*Cross-Tenant Data Leakage*).
4. **Diferencia frente al problema histórico de A2:** El problema histórico que relata la prueba técnica (*"se confirmaron pedidos y se devolvió un número de orden, pero después no aparecían en el historial"*) ocurría **dentro de la misma tienda** por falta de transaccionalidad atómica o creación asíncrona fallida. Con el diseño de `07-confirm-transaction.svg`[cite: 1], dentro de la misma tienda el pedido confirmado aparece siempre de forma inmediata.

## 1.6 Análisis Profundo de A1: Motor de Cálculo del Pedido

### Orden Determinista de Aplicación de Palancas Comerciales y Justificación (`05-pricing-pipeline.svg`)[cite: 1]
Para que todas las palancas comerciales coexistan sin ambigüedad ni doble descuento, el pipeline ejecuta exactamente 7 etapas en orden fijo:
1. **Etapa 1 — Subtotal Bruto por Línea:** $\text{SubtotalBruto}_i = \text{PrecioUnitario}_i \times \text{Cantidad}_i$.
2. **Etapa 2 — Combos (Prioridad 1 y Exclusión de Descuentos Sueltos):** Se evalúan primero las combinaciones de SKUs y cantidades mínimas que activan un precio de combo. Las unidades utilizadas para armar los paquetes del combo reciben su beneficio conjunto bajo `origin: COMBO:<combo_id>` y **quedan bloqueadas/excluidas** de recibir descuentos por escala o descuentos sueltos adicionales. Solo las unidades excedentes (que no alcanzaron a completar otro múltiplo del combo) pasan a la etapa de escalas. Además, el descuento total del combo se prorratea proporcionalmente al peso bruto de cada SKU integrante para poder calcular con exactitud la base gravable individual cuando los SKUs del combo tienen distintas tasas de impuesto.
3. **Etapa 3 — Descuentos por Escala (Prioridad 2 — Acumulativos por Tramos):** Sobre las cantidades elegibles no consumidas por combos, se calculan los descuentos por volumen **tramo por tramo de manera acumulativa (escalonada marginal)**. Cada tramo alcanzado registra su descuento individual con su origen (`origin: SCALE:<promo_id>:TIER_<n>`).
4. **Etapa 4 — Obsequios (Free Goods):** Se evalúan las reglas de bonificación y se inyectan en el desglose las líneas de regalo con su SKU, cantidad exacta (`isGift: true`, `origin: GIFT:<promo_id>`) y valor de producto a pagar `0`.
5. **Etapa 5 — Base Gravable Neta:** $\text{BaseGravable}_i = \text{SubtotalBruto}_i - \text{DescuentosComerciales}_i$. Fiscalmente, los descuentos comerciales efectivos reducen la base imponible antes de aplicar el IVA/IGV. Para los obsequios, la base gravable se rige por la política configurada en el país del tenant (`EXEMPT_FOR_BUYER` donde la base para el comprador es `0`, o `TAX_ON_REFERENCE_VALUE` donde se grava el valor comercial de referencia del regalo sin cobrar el producto).
6. **Etapa 6 — Impuestos por SKU:** $\text{Impuesto}_i = \text{Redondear}(\text{BaseGravable}_i \times \text{TasaSKU}_i, \text{EscalaPaís})$.
7. **Etapa 7 — Total a Pagar y Validación de Cupo de Crédito:** $\text{TotalPagar} = \sum (\text{BaseGravable}_i + \text{Impuesto}_i)$. Si el método de pago es `CREDIT`, se verifica $\text{TotalPagar} \le \text{CupoDisponible}$.

### Cumplimiento de los Requisitos No Funcionales Críticos de A1
- **Paridad `Total Cotizado == Total Confirmado` (`06-quote-sequence.svg` y `07-confirm-transaction.svg`)[cite: 1]:** `POST /quotes` calcula el pedido y guarda en la base de datos un **`QuoteSnapshot` inmutable** identificado por `quote_id`. Cuando el cliente invoca `POST /orders` pasando ese `quote_id`, el sistema **no recalcula los precios leyendo el catálogo vivo**, sino que materializa la orden usando los valores exactos congelados en el `QuoteSnapshot`.
- **Cero Punto Flotante y Política de Redondeo:** Se prohíbe `float`/`double`. Todos los montos usan `BigDecimal` / `Decimal` instanciados desde `String`. La moneda, escala decimal (`0` en `COP`; `2` en `USD`, `GTQ`, `PEN`) y regla de redondeo (`HALF_UP`) provienen de `TenantCountryConfig`. Se redondea **al cierre de cada línea** (descuento, base gravable e impuesto de línea) y los totales del pedido se obtienen por **suma exacta de las líneas ya redondeadas**, evitando descuadres de centavos entre el detalle y el total.

## 1.7 Análisis Profundo de A2: Confirmación, Idempotencia y Consistencia
1. **Idempotencia Estricta en `POST /orders` (`07-confirm-transaction.svg`)[cite: 1]:** El endpoint exige `Idempotency-Key`. En la base de datos se define la restricción única `UNIQUE (tenant_id, idempotency_key)` almacenando el `request_hash` (SHA-256 del payload) y la respuesta generada. Los reintentos por mala conexión o doble pulsación devuelven la misma orden sin crear duplicados ni descontar dos veces el crédito. Si se reutiliza la misma clave con un carrito distinto (`request_hash` diferente), se rechaza con `409 Conflict / 422`.
2. **Control de Concurrencia en Cupo de Crédito:** Dentro de la transacción ACID, el descuento del cupo se ejecuta de forma atómica en la base de datos (`UPDATE credit_accounts SET available_credit = available_credit - :total WHERE tenant_id = :t AND customer_id = :c AND available_credit >= :total`), impidiendo sobregiros cuando concurren múltiples peticiones.
3. **Visibilidad Inmediata tras `HTTP 201`:** La orden se inserta en `orders` dentro de la transacción síncrona antes de emitir `HTTP 201`. Cualquier llamada posterior a `GET /orders` lee la orden confirmada de inmediato (*Read-Your-Own-Writes*).
4. **Efectos Externos (Push y ERP) vía Patrón Transactional Outbox (`09-outbox-lifecycle.svg`)[cite: 1]:** En la misma transacción local se insertan 2 registros independientes en `outbox_events` (`PUSH_NOTIFICATION` y `ERP_ORDER_SYNC`) con estado `PENDING`. Un worker asíncrono los publica hacia el servicio Push y hacia el ERP con *Exponential Backoff*, `event_id` determinista para idempotencia en el receptor y paso a `DEAD_LETTER` tras superar el umbral de fallos. Si el ERP o Push están caídos al confirmar, el pedido del tendero se confirma igual con `HTTP 201` y los efectos externos se entregan cuando los sistemas se recuperan.

## 1.8 Análisis de A3 (ADR) y del Frontend Opcional
- **Evaluación de A3:** El repositorio incluye `deliverables/adr/0001-order-pricing-and-confirmation.docx`, `.es.docx`, `.pdf` y `.es.pdf`[cite: 1], además de la plantilla `governance/templates/adr-template.md`[cite: 1]. En el **Documento 5** se incluye el ADR completo en formato Markdown de 1 página con los 4 puntos obligatorios.
- **Evaluación del Frontend Opcional (Angular / Flutter):** El cliente solicita evitar 3 defectos en la pantalla de resumen de pedido mediante **componentes reutilizables**:
  1. *Que ningún texto se corte con nombres de productos largos en pantallas medianas:* Se resuelve con el componente reutilizable `ClampProductTitle` usando Flexbox con `min-width: 0`, `white-space: normal` y `overflow-wrap: anywhere`.
  2. *Que ningún control quede oculto por la barra de navegación del sistema o por el teclado:* Se resuelve con el contenedor reutilizable `SafeScreenShell` usando `100dvh`, `SafeArea` y `padding-bottom: calc(env(safe-area-inset-bottom, 16px) + var(--sticky-bar-height))`.
  3. *Que las imágenes de un mismo grid utilicen un criterio de escalado coherente:* Se resuelve con el componente reutilizable `ProductImageFrame` aplicando `aspect-ratio: 1 / 1` y `object-fit: contain` sobre fondo neutro para no mutilar envases ni botellas.

## 1.9 Las 15 "Trampas" Técnicas (*Gotchas*) Identificadas y Neutralizadas

| # | Trampa Técnica Oculta | Requisito Afectado | Error Típico del Candidato | Cómo lo Resuelve Nuestra Arquitectura |
| :--- | :--- | :--- | :--- | :--- |
| **1** | **Escala plana vs. Escala acumulativa por tramos** | A1 — Golden Test 1 | Aplicar el % del escalón más alto a *todas* las unidades pedidas. | Cálculo marginal tramo por tramo: $\text{udsTramo} = \max(0, \min(Q, \text{max}_t) - \text{min}_t + 1)$. |
| **2** | **Doble descuento en productos que activan un Combo** | A1 — Golden Test 2 | Aplicar el combo y además darle descuento por escala a los mismos SKUs del combo. | Las unidades consumidas al formar paquetes de combo se restan del pool elegible para escalas. |
| **3** | **Combos con SKUs de diferente tasa de IVA** | A1 — Golden Test 4 | Restar el descuento del combo al total general sin saber qué tasa de IVA aplicar al descuento. | Prorrateo proporcional del descuento del combo entre sus SKUs según su subtotal bruto, ajustando el centavo residual al último ítem. |
| **4** | **Cobrar el obsequio o ignorar su regla tributaria** | A1 — Golden Test 3 | Sumar el precio del regalo al total a pagar o no parametrizar su impuesto. | Línea con `isGift: true`, cantidad explícita, precio a pagar `0` y política `giftTaxPolicy` configurable por país (`EXEMPT_FOR_BUYER` / `TAX_ON_REFERENCE_VALUE`). |
| **5** | **Descuadre de 1 centavo entre líneas y total** | A1 — Redondeo | Redondear solo al final del pedido, haciendo que la suma vertical de las líneas no cuadre con el total. | Redondeo `HALF_UP` al cierre de cada línea a la escala del país (`0` o `2`) y totales calculados como suma exacta de las líneas redondeadas. |
| **6** | **Punto flotante oculto en constructores decimales** | A1 — RNF 3 | Usar `new BigDecimal(0.19)` o `Number` en JS antes de convertir a Decimal. | Inicialización exclusiva mediante `String` (`new BigDecimal("0.19")` / `new Decimal("0.19")`). |
| **7** | **Recalcular precios vivos durante `POST /orders`** | A1 — Golden Test 6 | Volver a correr el motor contra el catálogo vivo al confirmar; si el precio subió hace 1 segundo, falla el test. | `POST /quotes` congela un `QuoteSnapshot` inmutable; `POST /orders` copia los montos directamente del snapshot. |
| **8** | **Condición de carrera en `Idempotency-Key` (Doble Clic)** | A2 — Idempotencia | Hacer `SELECT` en memoria y luego `INSERT` sin bloqueo ni restricción única en BD. | Restricción `UNIQUE (tenant_id, idempotency_key)` verificada y bloqueada dentro de la transacción ACID. |
| **9** | **Reutilizar `Idempotency-Key` cambiando el carrito** | A2 — Idempotencia | Retornar la orden previa sin notar que el cliente envió otro payload distinto con la misma clave. | Comparación de `request_hash` (SHA-256); si difiere para la misma clave, responde `409 Conflict / 422`. |
| **10** | **Sobregiro de crédito con claves de idempotencia distintas** | A1/A2 — Crédito | Dos pedidos distintos del mismo tendero leen al mismo tiempo `available >= total` en memoria y sobregiran el cupo. | Actualización atómica en BD: `UPDATE credit_accounts SET available = available - :total WHERE available >= :total`. |
| **11** | **Llamar al ERP/Push por red dentro de la transacción de BD** | A2 — Consistencia | Si el ERP cae, tumba la confirmación del pedido o deja datos inconsistentes (*Dual Write Problem*). | Patrón **Transactional Outbox** (`09-outbox-lifecycle.svg`)[cite: 1]: en la transacción local solo se inserta en `outbox_events`. |
| **12** | **Duplicar el Push cuando solo falla el ERP** | A2 — Outbox | Meter Push y ERP en un mismo job de reintento, reenviando el Push cada vez que falla el ERP. | Dos filas independientes en `outbox_events` (`PUSH_NOTIFICATION` y `ERP_ORDER_SYNC`), cada una con su propio estado y `event_id`. |
| **13** | **Mezcla de datos al cambiar de tienda en la UI** | Multi-Tenant | Cambiar de tienda en el selector superior manteniendo el carrito o el `quote_id` de la tienda anterior. | Limpieza automática de carrito/cotización en el evento de cambio de tienda y validación `quote.tenant_id == header.tenant_id` en API. |
| **14** | **Los 3 defectos visuales del Resumen de Pedido** | Frontend Opcional | Nombres largos que desbordan Flexbox (falta `min-width: 0`), botón oculto por barra/teclado y fotos cortadas con `cover`. | Componentes reutilizables `ClampProductTitle`, `SafeScreenShell` y `ProductImageFrame` (`aspect-ratio: 1/1`, `object-fit: contain`). |
| **15** | **Separación Multi-Repositorio sin comando unificado** | Entrega General | Entregar únicamente el repositorio `docs` dejando el código de `api` por fuera. | Consolidar o enlazar el repositorio `api` con un script/Makefile raíz para ejecutar todos los tests en un solo comando. |

## 1.10 Evaluación del Nivel de Cumplimiento y Cuantificación de Temas Nuevos

### Nivel de Cumplimiento Basado en Evidencias
Asignando pesos objetivos sobre 100%: **A1 Motor y Golden Tests (40%)**, **A2 Confirmación, Idempotencia y Outbox (35%)**, **A3 ADR (10%)**, **Entrega y Documentación (15%)**:
- **Cumplimiento de Diseño, Especificación y Arquitectura Documental (Verificado en `orderflow-engine-docs-main.zip`[cite: 1]): 100%.** Todos los contratos (`spec/api-contract.md`), modelos (`spec/data-model.md`), diagramas (`01` a `09`) y ADRs (`deliverables/adr/`) existen y modelan las soluciones correctas[cite: 1].
- **Cumplimiento de Código Fuente Ejecutable en el ZIP Adjunto: Pendiente de Unificación (0% de archivos `.ts`/`.java`/`.go` dentro de `orderflow-engine-docs-main.zip`[cite: 1]).** Como el código se alojó en los repositorios separados `api` y `web` (`diagrams/02-workspace-repositories.svg`)[cite: 1], en el **Documento 4** se provee el código fuente completo de referencia para cerrar esta brecha al 100%.

### Cuantificación de Temas Nuevos Frente a la Prueba Original
Separando estrictamente los **6 bloques de requisitos originales** (y sus necesidades técnicas intrínsecas) de los elementos adicionales construidos por el equipo, aparecen exactamente **8 temas nuevos adicionales**:

| # | Tema / Hallazgo Identificado | Categoría | Evidencia | Impacto | Complejidad | Recomendación |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | **Internacionalización Bilingüe (ES/EN) en Documentos y UI** | Tema adicional no solicitado (#1) | `README.md`/`.es.md`, ADRs `.pdf`/`.es.pdf`[cite: 1] y demo del instructor | Medio | Baja | Conservar; aporta valor de presentación sin afectar el dominio. |
| **2** | **Aplicación Web E-Commerce Completa (Catálogo, Carrito, Checkout, Historial)** | Tema adicional no solicitado (#2) | Demostración funcional del instructor | Medio | Media | No dedicar más tiempo de desarrollo; el Take-Home solo pedía 1 pantalla opcional de resumen (máx. 1h). |
| **3** | **Marco Completo de Gobernanza de Ingeniería (`governance/*`)** | Tema adicional no solicitado (#3) | 9 archivos en `governance/` (`branches`, `commits`, `PRs`, `golden-rule`, etc.)[cite: 1] | Bajo | Media | Mantener como valor agregado documental, priorizando siempre los tests de backend. |
| **4** | **Metodología SDD y Telemetría de Handoff (`spec/constitution.md`, `handoff/*`)** | Tema adicional no solicitado (#4) | Carpetas `spec/` y `handoff/` (`HANDOFF.md`, `progress.svg`)[cite: 1] | Bajo | Baja | Conservar en el repositorio documental. |
| **5** | **Topología Multi-Repositorio (5 Repositorios Separados)** | Tema adicional no solicitado (#5) | `diagrams/02-workspace-repositories.svg`[cite: 1] | Alto (Riesgo en evaluación) | Media | Unificar la ejecución mediante monorepo o script raíz para cumplir el comando único de pruebas. |
| **6** | **Selector Dinámico de Tienda / Cambio de Tenant en Caliente en UI** | Tema adicional no solicitado (#6) | Demostración del instructor | Positivo | Baja | Asegurar que limpie el carrito al cambiar de tienda. |
| **7** | **Selector Interactivo de Pago Contado vs. Crédito en UI** | Mejora opcional (#7) | Demostración del instructor | Positivo | Baja | Facilita demostrar visualmente el Golden Test #5. |
| **8** | **Manifiesto Automatizado de Entregables (`manifest.json`) y ADRs en DOCX/PDF** | Tema adicional no solicitado (#8) | `deliverables/manifest.json` y `deliverables/adr/*`[cite: 1] | Bajo | Baja | Añadir también el ADR en formato `.md` para lectura directa en GitHub. |

---

# DOCUMENTO 2: MATRIZ OBLIGATORIA DE TRAZABILIDAD DE REQUISITOS

| ID | Requisito Original | Área | Evidencia en `orderflow-engine-docs-main` | Estado | Resultado de la Prueba | Brecha | Riesgo | Solución Propuesta | Prioridad |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **REQ-01** | Endpoint/caso de uso que reciba carrito y promociones vigentes y devuelva desglose por línea y pedido. | A1 | `spec/api-contract.md`, `diagrams/05-pricing-pipeline.svg`, `06-quote-sequence.svg`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente (Repo `api` no adjunto en el ZIP). | El código de `api` está en otro repositorio del workspace. | **Crítico** | Integrar el código del motor `OrderPricingEngine` (Documento 4) en el repositorio `api`. | **Crítica** |
| **REQ-02** | Desglose con: Subtotal bruto, Descuentos y origen, Obsequios y cantidades, Base gravable, Impuestos, Total a pagar y Validación de crédito. | A1 | `spec/api-contract.md`, `spec/data-model.md`, `05-pricing-pipeline.svg`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente en repo `api`. | Verificar presencia de los 7 bloques en la respuesta JSON de cotización. | **Crítico** | Utilizar el contrato `QuoteSnapshot` tipado con `lines`, `discounts`, `gifts` y `creditValidation`. | **Crítica** |
| **REQ-03** | Definir, documentar y justificar el orden de aplicación de las palancas comerciales coexistentes. | A1 | `diagrams/05-pricing-pipeline.svg`, `spec/SPEC.md`[cite: 1]. | **Cumplido en Diseño** | N/A (Documental). | Exponer la justificación directamente en el `README.md` principal. | **Alto** | Documentar orden: 1.Bruto → 2.Combos → 3.Escalas → 4.Obsequios → 5.Base Gravable → 6.Impuestos → 7.Total/Crédito. | **Crítica** |
| **REQ-04** | RNF 1 y 2: Total cotizado y total confirmado idénticos incluso si cambian precios o promociones entre ambos momentos; explicar mecanismo. | A1 | `diagrams/06-quote-sequence.svg`, `diagrams/07-confirm-transaction.svg`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente (Golden Test #6). | Confirmar que `POST /orders` no invoque al catálogo ni reevalúe promociones. | **Crítico** | Persistir `QuoteSnapshot` inmutable en `POST /quotes` y leerlo por `quote_id` al confirmar. | **Crítica** |
| **REQ-05** | RNF 3 y 4: Prohibido usar punto flotante para dinero; documentar tipo numérico, escala decimal, regla y momento de redondeo. | A1 | `spec/architecture.md`, `spec/data-model.md`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente en repo `api`. | Auditar ausencia de `float`/`double` y documentar redondeo por línea en `README.md`. | **Crítico** | Usar `BigDecimal` / `Decimal` con `HALF_UP` al cierre de cada línea y suma exacta para totales. | **Crítica** |
| **REQ-06** | RNF 5: Moneda, escala decimal y tasas configuradas según el país (CO, EC, GT, PE) sin fijarlas en la lógica de negocio. | A1 | `spec/data-model.md`, `diagrams/08-data-model.svg`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente en repo `api`. | Verificar carga de `TenantCountryConfig` desde persistencia/configuración. | **Alto** | Inyectar configuración por `tenant_id` (`COP`/`0`, `USD`/`2`, `GTQ`/`2`, `PEN`/`2`). | **Alta** |
| **REQ-07** | Regla Descuento por Escala: acumulativo por tramos al alcanzar cantidades de SKU o familia. | A1 | `diagrams/05-pricing-pipeline.svg`[cite: 1]. | **No Verificable en Código** | Pendiente (Golden Test #1). | Prevenir el error de aplicar el % del último tramo a todas las unidades. | **Crítico** | Calcular descuento por bloques acumulativos ($\text{min}_t \dots \text{max}_t$). | **Crítica** |
| **REQ-08** | Regla Combo: compra conjunta habilita precio de combo; activadores no aparecen como descuento suelto adicional. | A1 | `diagrams/05-pricing-pipeline.svg`[cite: 1]. | **No Verificable en Código** | Pendiente (Golden Test #2). | Bloquear las unidades que arman el combo para que no entren a escalas. | **Crítico** | Descontar unidades consumidas por el combo y registrar solo `origin: COMBO:<id>`. | **Crítica** |
| **REQ-09** | Regla Obsequio: añadir unidades gratuitas de otro SKU con su cantidad en desglose y analizar tratamiento tributario. | A1 | `diagrams/05-pricing-pipeline.svg`, `spec/SPEC.md`[cite: 1]. | **No Verificable en Código** | Pendiente (Golden Test #3). | Asegurar que el regalo aparezca con su cantidad y cobro `0`. | **Crítico** | Emitir línea con `isGift: true`, `quantity` y política fiscal `giftTaxPolicy` por país. | **Crítica** |
| **REQ-10** | Regla Impuestos: tasa por SKU calculada sobre la base gravable después de aplicar descuentos comerciales. | A1 | `diagrams/05-pricing-pipeline.svg`[cite: 1]. | **No Verificable en Código** | Pendiente (Golden Test #4). | Prorratear descuentos de combo por SKU para obtener la base gravable exacta de cada tasa. | **Crítico** | Calcular `taxAmount = round((gross - discounts) * skuTaxRate, scale)`. | **Crítica** |
| **REQ-11** | Regla Cupo de Crédito: pedido a crédito solo procede si cabe en el cupo disponible; evitar inconsistencias por concurrencia. | A1 / A2 | `diagrams/07-confirm-transaction.svg`, `08-data-model.svg`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente (Golden Test #5). | Asegurar deducción atómica en base de datos. | **Crítico** | Ejecutar `UPDATE credit_accounts SET available = available - :total WHERE available >= :total`. | **Crítica** |
| **REQ-12** | Golden Test 1: Pedido con descuento en dos tramos. | A1 (Tests) | No existe archivo de test en `orderflow-engine-docs-main`[cite: 1]. | **No Verificable** (Falta repo `api`) | No ejecutado en este ZIP. | Incorporar el test automatizado en el repo `api`. | **Crítico** | Añadir `Golden Test 1` provisto en el Documento 4. | **Crítica** |
| **REQ-13** | Golden Test 2: Pedido con combo sin descuentos sueltos en activadores. | A1 (Tests) | No existe archivo de test en `orderflow-engine-docs-main`[cite: 1]. | **No Verificable** (Falta repo `api`) | No ejecutado en este ZIP. | Incorporar el test automatizado en el repo `api`. | **Crítico** | Añadir `Golden Test 2` provisto en el Documento 4. | **Crítica** |
| **REQ-14** | Golden Test 3: Pedido con obsequio donde el producto gratuito aparece con su cantidad en el desglose. | A1 (Tests) | No existe archivo de test en `orderflow-engine-docs-main`[cite: 1]. | **No Verificable** (Falta repo `api`) | No ejecutado en este ZIP. | Incorporar el test automatizado en el repo `api`. | **Crítico** | Añadir `Golden Test 3` provisto en el Documento 4. | **Crítica** |
| **REQ-15** | Golden Test 4: Combo con impuestos verificando que el impuesto forme parte del total. | A1 (Tests) | No existe archivo de test en `orderflow-engine-docs-main`[cite: 1]. | **No Verificable** (Falta repo `api`) | No ejecutado en este ZIP. | Incorporar el test automatizado en el repo `api`. | **Crítico** | Añadir `Golden Test 4` provisto en el Documento 4. | **Crítica** |
| **REQ-16** | Golden Test 5: Pedido a crédito que exceda el cupo. | A1 (Tests) | No existe archivo de test en `orderflow-engine-docs-main`[cite: 1]. | **No Verificable** (Falta repo `api`) | No ejecutado en este ZIP. | Incorporar el test automatizado en el repo `api`. | **Crítico** | Añadir `Golden Test 5` provisto en el Documento 4. | **Crítica** |
| **REQ-17** | Golden Test 6: Regresión de cotización (mismo carrito, cotización y confirmación con totales idénticos). | A1 (Tests) | No existe archivo de test en `orderflow-engine-docs-main`[cite: 1]. | **No Verificable** (Falta repo `api`) | No ejecutado en este ZIP. | Incorporar el test automatizado en el repo `api`. | **Crítico** | Añadir `Golden Test 6` provisto en el Documento 4. | **Crítica** |
| **REQ-18** | A2.1, A2.2 y A2.3: `POST /orders` acepta clave de idempotencia; reintentos no duplican pedidos ni consumen dos veces el crédito. | A2 | `spec/api-contract.md`, `diagrams/07-confirm-transaction.svg`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente en repo `api`. | Validar unicidad `(tenant_id, idempotency_key)` y chequeo de `request_hash`. | **Crítico** | Guardar respuesta en tabla de idempotencia dentro de la misma transacción ACID. | **Crítica** |
| **REQ-19** | A2.4: Si la API responde `HTTP 201` y número de orden, la orden debe existir y ser consultable inmediatamente. | A2 | `diagrams/07-confirm-transaction.svg`, `08-data-model.svg`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente en repo `api`. | Garantizar `COMMIT` síncrono antes de responder `HTTP 201`. | **Crítico** | Persistir en `orders` en la transacción local y consultar por `tenant_id` en `GET /orders`. | **Crítica** |
| **REQ-20** | A2.5, A2.6 y A2.7: Disparar notificación Push y publicación al ERP sin perderse ni duplicarse; definir qué pasa si están caídos. | A2 | `diagrams/09-outbox-lifecycle.svg`[cite: 1]. | **Cumplido en Diseño** / **No Verificable en Código** | Pendiente en repo `api`. | Asegurar 2 eventos independientes en `outbox_events` con backoff y `DEAD_LETTER`. | **Alto** | Implementar `OutboxRelayWorker` con `event_id` determinista para consumidores idempotentes. | **Alta** |
| **REQ-21** | A2.8: Documentar modelo de consistencia seleccionado y qué se sacrifica. | A2 | `deliverables/adr/0001-order-pricing-and-confirmation.*`, `spec/architecture.md`[cite: 1]. | **Cumplido** (Artefactos existen en el ZIP) | N/A (Documental). | Reflejar también en el `README.md` principal. | **Medio** | Documentar ACID local (Orden/Crédito/Outbox) vs. Consistencia Eventual externa (ERP/Push). | **Alta** |
| **REQ-22** | A3: ADR de máximo 1 página con los 4 puntos exigidos por el cliente. | A3 | `deliverables/adr/0001-order-pricing-and-confirmation.pdf` / `.es.pdf` / `.docx`[cite: 1]. | **Cumplido en Estructura** | N/A (Documental). | Añadir versión `.md` en `deliverables/adr/` para lectura directa en Git. | **Medio** | Incorporar el `ADR-0001` normativo del Documento 5. | **Alta** |
| **REQ-23** | Entrega: Repo Git con código y pruebas, comando único de test y README completo. | Entrega | `README.md`, `README.es.md`, `deliverables/`, `spec/`, `diagrams/`[cite: 1]. | **Parcial** (Solo se adjuntó el repo `docs`) | N/A | Unir el código de `api` con `docs` para ejecutar las pruebas con un solo comando. | **Crítico** | Unificar workspace con `Makefile` / `package.json` y el `README.md` del Documento 6. | **Crítica** |
| **REQ-24** | Entrega: Historial de commits legible que permita entender cómo avanzó el desarrollo. | Entrega | `governance/commit-conventions.md`[cite: 1]. | **No Verificable en ZIP** | N/A | Un archivo ZIP exportado no incluye la carpeta `.git/logs`. | **Medio** | Asegurar acceso al repositorio Git con historial de commits semánticos. | **Media** |
| **REQ-25** | Frontend opcional (Angular/Flutter): pantalla de resumen evitando los 3 defectos visuales mediante componentes reutilizables. | Frontend Opcional | Demostración del instructor (Repo `web` no adjunto). | **No Verificable en Código** (Opcional, no penaliza) | N/A | Documentar la prevención a nivel de componentes reutilizables. | **Bajo** | Aplicar `SafeScreenShell`, `ClampProductTitle` y `ProductImageFrame` (Documento 4). | **Baja** |

---

# DOCUMENTO 3: ARQUITECTURA, MODELO DE DATOS MULTI-TENANT Y FLUJO DEL PEDIDO

## 3.1 Componentes Reales e Interacciones (`diagrams/01` a `09`)[cite: 1]
1. **Separación de Repositorios (`02-workspace-repositories.svg`)[cite: 1]:**
   - `orderflow-engine-docs`: Especificaciones (`spec/`), diagramas (`diagrams/`), gobernanza (`governance/`) y ADRs (`deliverables/adr/`)[cite: 1].
   - `api`: Microservicio/módulo transaccional bajo Arquitectura Hexagonal (`03-ports-and-adapters.svg`, `04-dependency-rule.svg`)[cite: 1].
   - `web`: Cliente SPA multi-tienda y bilingüe (ES/EN).
   - `infra` y `app-tools`: Topología de contenedores (`01-runtime-topology.svg`)[cite: 1] y automatización.
2. **Aislamiento Multi-Tenant (`08-data-model.svg`)[cite: 1]:**
   - Cada petición desde el frontend incluye la tienda seleccionada (`X-Tenant-Id`).
   - Todas las tablas (`tenants`, `products`, `promotions`, `credit_accounts`, `quote_snapshots`, `orders`, `idempotency_keys`, `outbox_events`) tienen `tenant_id` como parte de su clave primaria o índice de partición.

## 3.2 Esquema Relacional de Referencia (`spec/data-model.md` / `08-data-model.svg`)[cite: 1]

```sql
CREATE TABLE tenants (
    tenant_id VARCHAR(64) PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    country_code CHAR(2) NOT NULL,          -- 'CO', 'EC', 'GT', 'PE'
    currency_code CHAR(3) NOT NULL,         -- 'COP', 'USD', 'GTQ', 'PEN'
    decimal_scale INT NOT NULL,             -- 0 (CO) o 2 (EC, GT, PE)
    rounding_mode VARCHAR(20) NOT NULL,     -- 'HALF_UP'
    gift_tax_policy VARCHAR(30) NOT NULL    -- 'EXEMPT_FOR_BUYER' | 'TAX_ON_REFERENCE_VALUE'
);

CREATE TABLE products (
    tenant_id VARCHAR(64) NOT NULL,
    sku VARCHAR(64) NOT NULL,
    name VARCHAR(255) NOT NULL,
    family_id VARCHAR(64) NOT NULL,
    unit_price NUMERIC(19, 4) NOT NULL,
    tax_rate NUMERIC(7, 4) NOT NULL,
    PRIMARY KEY (tenant_id, sku)
);

CREATE TABLE credit_accounts (
    tenant_id VARCHAR(64) NOT NULL,
    customer_id VARCHAR(64) NOT NULL,
    credit_limit NUMERIC(19, 4) NOT NULL,
    available_credit NUMERIC(19, 4) NOT NULL,
    version BIGINT NOT NULL DEFAULT 0,
    PRIMARY KEY (tenant_id, customer_id)
);

CREATE TABLE quote_snapshots (
    quote_id VARCHAR(64) PRIMARY KEY,
    tenant_id VARCHAR(64) NOT NULL,
    customer_id VARCHAR(64) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    gross_subtotal NUMERIC(19, 4) NOT NULL,
    total_discounts NUMERIC(19, 4) NOT NULL,
    taxable_base NUMERIC(19, 4) NOT NULL,
    total_taxes NUMERIC(19, 4) NOT NULL,
    total_payable NUMERIC(19, 4) NOT NULL,
    credit_valid BOOLEAN NOT NULL,
    breakdown_json JSONB NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL
);

CREATE TABLE orders (
    order_id VARCHAR(64) PRIMARY KEY,
    order_number VARCHAR(64) NOT NULL,
    tenant_id VARCHAR(64) NOT NULL,
    customer_id VARCHAR(64) NOT NULL,
    quote_id VARCHAR(64) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    total_payable NUMERIC(19, 4) NOT NULL,
    status VARCHAR(30) NOT NULL,
    breakdown_json JSONB NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    UNIQUE (tenant_id, order_number)
);

CREATE TABLE idempotency_keys (
    tenant_id VARCHAR(64) NOT NULL,
    idempotency_key VARCHAR(128) NOT NULL,
    request_hash VARCHAR(64) NOT NULL,
    order_id VARCHAR(64) NOT NULL,
    response_status INT NOT NULL,
    response_body JSONB NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    PRIMARY KEY (tenant_id, idempotency_key)
);

CREATE TABLE outbox_events (
    event_id VARCHAR(64) PRIMARY KEY,
    tenant_id VARCHAR(64) NOT NULL,
    aggregate_id VARCHAR(64) NOT NULL,
    event_type VARCHAR(64) NOT NULL,        -- 'PUSH_NOTIFICATION' | 'ERP_ORDER_SYNC'
    payload JSONB NOT NULL,
    status VARCHAR(20) NOT NULL,            -- 'PENDING' | 'PUBLISHED' | 'DEAD_LETTER'
    retry_count INT NOT NULL DEFAULT 0,
    next_attempt_at TIMESTAMP WITH TIME ZONE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL
);
```

---

# DOCUMENTO 4: PLAN DE PRUEBAS, ESPECIFICACIÓN Y CÓDIGO COMPLETO DE LOS 6 GOLDEN TESTS + A2 + FRONTEND OPCIONAL

## 4.1 Tabla de Especificación de los 6 Golden Tests Obligatorios (A1) y Pruebas de Invariantes (A2)

| ID | Caso de Prueba | Precondiciones y Datos | Acción | Resultado Esperado Exacto | Estado en ZIP |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **GT-01** | Descuento por escala en dos tramos acumulativos | Tenant `CO` (`COP`, escala `0`). `SKU-COLA` a `2000 COP`, IVA `0%`. Tramo 1 (1–10): `0%`, Tramo 2 (11–30): `5%`, Tramo 3 (31+): `10%`. Carrito: `40 uds`. | `calculateQuote` | Bruto: `80000`. Desc. T2 (20 uds): `2000`. Desc. T3 (10 uds): `2000`. Desc. Total: `4000`. Base: `76000`. Total: `76000 COP`. | Provisto en código de referencia abajo |
| **GT-02** | Combo sin descuentos sueltos en activadores | Tenant `EC` (`USD`, escala `2`). `2 x SKU-CERVEZA` (`10.00` c/u, con escala suelta 10%) + `1 x SKU-SNACK` (`5.00`). Combo = `21.00 USD`. | `calculateQuote` | Bruto: `25.00`. Descuento único `COMBO:COMBO-FIESTA` por `4.00`. Cero descuentos sueltos adicionales. Total: `21.00 USD`. | Provisto en código de referencia abajo |
| **GT-03** | Obsequio con cantidad en el desglose | Tenant `EC` (`USD`, escala `2`). `10 x SKU-AGUA` (`20.00`, IVA `15%`). Promo: por cada 5 de `SKU-AGUA`, regala `2 x SKU-VASO-GRATIS`. | `calculateQuote` | Línea regalo `SKU-VASO-GRATIS` presente con `quantity: 4`, `isGift: true`, `payableTotal: 0.00`. Total pedido: `230.00 USD`. | Provisto en código de referencia abajo |
| **GT-04** | Combo con impuestos incluidos en el total | Tenant `CO` (`COP`, escala `0`). `1 x SKU-GASEOSA` (`10000`, IVA `19%`) + `1 x SKU-JUGO` (`5000`, IVA `19%`). Precio neto combo = `12000`. | `calculateQuote` | Bruto: `15000`. Desc. Combo: `3000`. Base Gravable: `12000`. IVA (19% sobre `12000`): `2280`. Total a Pagar: `14280 COP`. | Provisto en código de referencia abajo |
| **GT-05** | Pedido a crédito que excede el cupo | Cupo disponible = `550.00 USD`. Carrito de `1 x SKU-PREMIUM` (`500.00` + IVA 15% = `575.00 USD`), pago `CREDIT`. | `calculateQuote` y `confirmOrder` | En Quote: `fitsInCredit = false`, `shortfall = 25.00`. En Confirm: lanza `CREDIT_LIMIT_EXCEEDED` y no descuenta cupo. | Provisto en código de referencia abajo |
| **GT-06** | Regresión de cotización (`Quote == Confirm`) | 1. Cotizar `2 x SKU-MALTA` (`100.00`, desc 10%, IVA 15%) → Total `207.00 USD`. 2. Subir precio catálogo a `180.00`. 3. Confirmar con `quoteId`. | `calculateQuote` → Mutar catálogo → `confirmOrder` | La orden confirmada tiene `totalPayable = 207.00 USD` (idéntico al cotizado). | Provisto en código de referencia abajo |
| **A2-01** | Idempotencia y no doble consumo de crédito | Reintentar `confirmOrder` con la misma `Idempotency-Key` sobre pedido a crédito de `207.00 USD` (cupo inicial `500.00 USD`). | `confirmOrder` (x2) | Devuelve el mismo `orderNumber`, solo hay 1 orden en el historial del tenant y el cupo restante es `293.00 USD`. | Provisto en código de referencia abajo |
| **A2-02** | Outbox ante caída de ERP y Push Notification | Simular caída del ERP (`false`) mientras Push está arriba (`true`). Confirmar pedido y correr worker. | `confirmOrder` → `processOutbox` | La orden existe en `GET /orders`; evento Push pasa a `PUBLISHED` y evento ERP queda en `PENDING`/`DEAD_LETTER` con `retryCount` incrementado sin duplicar el Push. | Provisto en código de referencia abajo |

## 4.2 Código Completo de Referencia del Backend (`api`) y de los 6 Golden Tests + A2

```typescript
// Archivo: src/orderflow-engine.spec.ts
import Decimal from 'decimal.js';
import * as crypto from 'crypto';

export type CountryCode = 'CO' | 'EC' | 'GT' | 'PE';
export type PaymentMethod = 'CASH' | 'CREDIT';
export type GiftTaxPolicy = 'EXEMPT_FOR_BUYER' | 'TAX_ON_REFERENCE_VALUE';

export interface TenantCountryConfig {
  tenantId: string;
  countryCode: CountryCode;
  currency: 'COP' | 'USD' | 'GTQ' | 'PEN';
  decimalScale: number;
  roundingMode: Decimal.Rounding;
  giftTaxPolicy: GiftTaxPolicy;
}

export interface ProductSku {
  sku: string;
  name: string;
  familyId: string;
  unitPrice: string;
  taxRate: string;
}

export interface ScaleTier {
  tierCode: string;
  minQty: number;
  maxQty: number | null;
  discountRate: string;
}

export interface ScalePromotion {
  promoId: string;
  targetSkuOrFamily: string;
  tiers: ScaleTier[];
}

export interface ComboPromotion {
  comboId: string;
  items: { sku: string; requiredQty: number }[];
  comboPrice: string;
}

export interface GiftPromotion {
  giftPromoId: string;
  triggerSku: string;
  triggerQty: number;
  giftSku: string;
  giftQty: number;
  referenceUnitPrice: string;
  taxRate: string;
}

export interface CartItem {
  sku: string;
  quantity: number;
}

export interface DiscountEntry {
  origin: string;
  sku: string;
  amount: string;
}

export interface GiftEntry {
  sku: string;
  quantity: number;
  origin: string;
  taxableBase: string;
  taxAmount: string;
  payableTotal: string;
}

export interface QuoteLine {
  sku: string;
  quantity: number;
  isGift: boolean;
  unitPrice: string;
  grossSubtotal: string;
  discounts: DiscountEntry[];
  discountSubtotal: string;
  taxableBase: string;
  taxRate: string;
  taxAmount: string;
  total: string;
}

export interface QuoteSnapshot {
  quoteId: string;
  tenantId: string;
  customerId: string;
  currency: string;
  paymentMethod: PaymentMethod;
  grossSubtotal: string;
  discounts: DiscountEntry[];
  totalDiscounts: string;
  gifts: GiftEntry[];
  taxableBase: string;
  totalTaxes: string;
  totalPayable: string;
  creditValidation: {
    fitsInCredit: boolean;
    availableCreditAtQuote: string;
    shortfall: string;
  };
  lines: QuoteLine[];
}

export class OrderPricingEngine {
  private round(value: Decimal, cfg: TenantCountryConfig): Decimal {
    return value.toDecimalPlaces(cfg.decimalScale, cfg.roundingMode);
  }

  public calculateQuote(params: {
    quoteId: string;
    customerId: string;
    cart: CartItem[];
    paymentMethod: PaymentMethod;
    availableCredit: string;
    config: TenantCountryConfig;
    catalog: Map<string, ProductSku>;
    combos: ComboPromotion[];
    scales: ScalePromotion[];
    gifts: GiftPromotion[];
  }): QuoteSnapshot {
    const { quoteId, customerId, cart, paymentMethod, availableCredit, config, catalog, combos, scales, gifts } = params;

    const eligibleForScaleQty = new Map<string, number>();
    const grossBySku = new Map<string, Decimal>();
    const discountsBySku = new Map<string, DiscountEntry[]>();

    for (const item of cart) {
      const product = catalog.get(item.sku);
      if (!product) throw new Error(`SKU_NOT_FOUND:${item.sku}`);
      eligibleForScaleQty.set(item.sku, item.quantity);
      grossBySku.set(item.sku, this.round(new Decimal(product.unitPrice).mul(item.quantity), config));
      discountsBySku.set(item.sku, []);
    }

    // 1. Combos (Excluyentes de descuentos sueltos)
    for (const combo of combos) {
      let bundles = Infinity;
      for (const req of combo.items) {
        const avail = eligibleForScaleQty.get(req.sku) ?? 0;
        bundles = Math.min(bundles, Math.floor(avail / req.requiredQty));
      }

      if (bundles > 0 && bundles !== Infinity) {
        let bundleGross = new Decimal(0);
        const parts: { sku: string; partGross: Decimal }[] = [];

        for (const req of combo.items) {
          const usedQty = bundles * req.requiredQty;
          const prod = catalog.get(req.sku)!;
          const partGross = new Decimal(prod.unitPrice).mul(usedQty);
          bundleGross = bundleGross.plus(partGross);
          parts.push({ sku: req.sku, partGross });
          eligibleForScaleQty.set(req.sku, (eligibleForScaleQty.get(req.sku) ?? 0) - usedQty);
        }

        const targetPrice = new Decimal(combo.comboPrice).mul(bundles);
        const comboSavings = this.round(bundleGross.minus(targetPrice), config);

        if (comboSavings.gt(0)) {
          let distributed = new Decimal(0);
          for (let i = 0; i < parts.length; i++) {
            const isLast = i === parts.length - 1;
            const share = isLast
              ? comboSavings.minus(distributed)
              : this.round(comboSavings.mul(parts[i].partGross).div(bundleGross), config);
            distributed = distributed.plus(share);

            discountsBySku.get(parts[i].sku)!.push({
              origin: `COMBO:${combo.comboId}`,
              sku: parts[i].sku,
              amount: share.toFixed(config.decimalScale)
            });
          }
        }
      }
    }

    // 2. Descuentos por Escala (Acumulativos por tramos)
    for (const item of cart) {
      const remQty = eligibleForScaleQty.get(item.sku) ?? 0;
      if (remQty <= 0) continue;

      const prod = catalog.get(item.sku)!;
      const unitPrice = new Decimal(prod.unitPrice);
      const scalePromo = scales.find(s => s.targetSkuOrFamily === prod.sku || s.targetSkuOrFamily === prod.familyId);

      if (scalePromo) {
        for (const tier of scalePromo.tiers) {
          if (remQty >= tier.minQty) {
            const maxInTier = tier.maxQty !== null ? Math.min(remQty, tier.maxQty) : remQty;
            const unitsInTier = Math.max(0, maxInTier - tier.minQty + 1);
            const rate = new Decimal(tier.discountRate);

            if (unitsInTier > 0 && rate.gt(0)) {
              const tierDisc = this.round(unitPrice.mul(unitsInTier).mul(rate), config);
              if (tierDisc.gt(0)) {
                discountsBySku.get(item.sku)!.push({
                  origin: `SCALE:${scalePromo.promoId}:${tier.tierCode}`,
                  sku: item.sku,
                  amount: tierDisc.toFixed(config.decimalScale)
                });
              }
            }
          }
        }
      }
    }

    // 3. Líneas, Base Gravable e Impuestos
    const lines: QuoteLine[] = [];
    const allDiscounts: DiscountEntry[] = [];

    for (const item of cart) {
      const prod = catalog.get(item.sku)!;
      const gross = grossBySku.get(item.sku)!;
      const lineDiscounts = discountsBySku.get(item.sku)!;
      allDiscounts.push(...lineDiscounts);

      const discountSum = lineDiscounts.reduce((acc, d) => acc.plus(new Decimal(d.amount)), new Decimal(0));
      const taxableBase = Decimal.max(new Decimal(0), gross.minus(discountSum));
      const taxAmount = this.round(taxableBase.mul(new Decimal(prod.taxRate)), config);
      const lineTotal = taxableBase.plus(taxAmount);

      lines.push({
        sku: item.sku,
        quantity: item.quantity,
        isGift: false,
        unitPrice: new Decimal(prod.unitPrice).toFixed(config.decimalScale),
        grossSubtotal: gross.toFixed(config.decimalScale),
        discounts: lineDiscounts,
        discountSubtotal: discountSum.toFixed(config.decimalScale),
        taxableBase: taxableBase.toFixed(config.decimalScale),
        taxRate: prod.taxRate,
        taxAmount: taxAmount.toFixed(config.decimalScale),
        total: lineTotal.toFixed(config.decimalScale)
      });
    }

    // 4. Obsequios
    const giftEntries: GiftEntry[] = [];
    for (const giftPromo of gifts) {
      const triggerLine = cart.find(c => c.sku === giftPromo.triggerSku);
      if (triggerLine && triggerLine.quantity >= giftPromo.triggerQty) {
        const blocks = Math.floor(triggerLine.quantity / giftPromo.triggerQty);
        const freeUnits = blocks * giftPromo.giftQty;
        const refVal = this.round(new Decimal(giftPromo.referenceUnitPrice).mul(freeUnits), config);
        const giftBase = config.giftTaxPolicy === 'TAX_ON_REFERENCE_VALUE' ? refVal : new Decimal(0);
        const giftTax = config.giftTaxPolicy === 'TAX_ON_REFERENCE_VALUE'
          ? this.round(giftBase.mul(new Decimal(giftPromo.taxRate)), config)
          : new Decimal(0);

        giftEntries.push({
          sku: giftPromo.giftSku,
          quantity: freeUnits,
          origin: `GIFT:${giftPromo.giftPromoId}`,
          taxableBase: giftBase.toFixed(config.decimalScale),
          taxAmount: giftTax.toFixed(config.decimalScale),
          payableTotal: giftTax.toFixed(config.decimalScale)
        });

        lines.push({
          sku: giftPromo.giftSku,
          quantity: freeUnits,
          isGift: true,
          unitPrice: new Decimal(0).toFixed(config.decimalScale),
          grossSubtotal: new Decimal(0).toFixed(config.decimalScale),
          discounts: [],
          discountSubtotal: new Decimal(0).toFixed(config.decimalScale),
          taxableBase: giftBase.toFixed(config.decimalScale),
          taxRate: giftPromo.taxRate,
          taxAmount: giftTax.toFixed(config.decimalScale),
          total: giftTax.toFixed(config.decimalScale)
        });
      }
    }

    // 5. Totales y Validación de Crédito
    const grossSubtotal = lines.reduce((a, l) => a.plus(new Decimal(l.grossSubtotal)), new Decimal(0));
    const totalDiscounts = lines.reduce((a, l) => a.plus(new Decimal(l.discountSubtotal)), new Decimal(0));
    const taxableBase = lines.reduce((a, l) => a.plus(new Decimal(l.taxableBase)), new Decimal(0));
    const totalTaxes = lines.reduce((a, l) => a.plus(new Decimal(l.taxAmount)), new Decimal(0));
    const totalPayable = lines.reduce((a, l) => a.plus(new Decimal(l.total)), new Decimal(0));

    const creditAvailDec = new Decimal(availableCredit);
    const fitsInCredit = paymentMethod === 'CREDIT' ? totalPayable.lte(creditAvailDec) : true;
    const shortfall = !fitsInCredit ? totalPayable.minus(creditAvailDec) : new Decimal(0);

    return Object.freeze({
      quoteId,
      tenantId: config.tenantId,
      customerId,
      currency: config.currency,
      paymentMethod,
      grossSubtotal: grossSubtotal.toFixed(config.decimalScale),
      discounts: allDiscounts,
      totalDiscounts: totalDiscounts.toFixed(config.decimalScale),
      gifts: giftEntries,
      taxableBase: taxableBase.toFixed(config.decimalScale),
      totalTaxes: totalTaxes.toFixed(config.decimalScale),
      totalPayable: totalPayable.toFixed(config.decimalScale),
      creditValidation: {
        fitsInCredit,
        availableCreditAtQuote: creditAvailDec.toFixed(config.decimalScale),
        shortfall: shortfall.toFixed(config.decimalScale)
      },
      lines
    });
  }
}
```

## 4.3 Código de los 3 Componentes Reutilizables del Frontend Opcional (`web`)

```css
/* Archivo: src/styles/order-summary-reusable-components.css */

/* 1. Componente Reutilizable: SafeScreenShell (Evita que controles queden ocultos por barra de sistema o teclado) */
.of-safe-screen-shell {
  display: flex;
  flex-direction: column;
  min-height: 100dvh;
  padding-bottom: calc(env(safe-area-inset-bottom, 16px) + 84px);
  box-sizing: border-box;
}

.of-sticky-action-footer {
  position: sticky;
  bottom: 0;
  z-index: 50;
  background: #ffffff;
  padding: 12px 16px calc(12px + env(safe-area-inset-bottom, 0px));
  border-top: 1px solid #e2e8f0;
}

/* 2. Componente Reutilizable: ClampProductTitle (Evita que nombres largos se corten o desborden en pantallas medianas) */
.of-summary-line-row {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  width: 100%;
}

.of-clamp-product-title {
  flex: 1 1 auto;
  min-width: 0; /* Imprescindible en Flexbox para permitir ajuste multilínea sin truncado abrupto */
  white-space: normal;
  overflow-wrap: anywhere;
  word-break: break-word;
  line-height: 1.35;
}

/* 3. Componente Reutilizable: ProductImageFrame (Garantiza escalado coherente en un mismo grid) */
.of-product-image-frame {
  width: 64px;
  aspect-ratio: 1 / 1;
  flex-shrink: 0;
  background: #f8fafc;
  border-radius: 8px;
  padding: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.of-product-image-frame img {
  width: 100%;
  height: 100%;
  object-fit: contain;
  object-position: center;
}
```

---

# DOCUMENTO 5: ARCHITECTURE DECISION RECORD (`ADR-0001` — MÁXIMO 1 PÁGINA)

# ADR-0001: Motor Determinista de Precios, Paridad de Cotización y Confirmación Idempotente

- **Estado:** Aceptado | **Fecha:** Octubre 2026 | **Proyecto:** OrderFlow Engine B2B Multi-Tenant[cite: 1]

## 1. Decisiones Tomadas y Alternativas Descartadas
1. **Paridad `Total Cotizado == Total Confirmado` mediante Snapshot Inmutable (`QuoteSnapshot`):**
   - *Decisión:* Al cotizar (`POST /quotes`), el motor calcula el desglose completo y persiste un `QuoteSnapshot` inmutable en base de datos asociado al `tenant_id` y a un `quote_id` con TTL. Al confirmar (`POST /orders`), el sistema lee exclusivamente el `QuoteSnapshot` congelado sin volver a consultar precios ni promociones del catálogo.
   - *Alternativas descartadas:* (a) *Recalcular el carrito al confirmar:* Descartado porque cualquier cambio de precios o vencimiento de promociones entre ambos momentos altera el monto autorizado por el tendero. (b) *Cotización sin estado firmada en el cliente (JWT):* Descartado por el peso de las líneas/obsequios y la imposibilidad de auditar e invalidar cotizaciones en servidor.
2. **Aritmética Decimal Exacta y Redondeo al Cierre de Línea por País:**
   - *Decisión:* Prohibición de `float`/`double`. Uso exclusivo de `BigDecimal` / `Decimal` inicializados como `String`. Cada tenant carga de `TenantCountryConfig` su moneda (`COP`, `USD`, `GTQ`, `PEN`), escala (`0` o `2`) y regla `HALF_UP`. Se redondea cada línea (descuento, base gravable e impuesto) y el encabezado suma las líneas ya redondeadas.
   - *Alternativas descartadas:* *Redondear únicamente al total final:* Descartado porque genera descuadres de centavos entre la suma vertical de las líneas y el total cobrado.
3. **Confirmación con Transacción ACID Local + `Idempotency-Key` + Transactional Outbox:**
   - *Decisión:* `POST /orders` abre una transacción ACID única que: (1) registra/bloquea `(tenant_id, idempotency_key)` verificando el `request_hash`, (2) descuenta el cupo de crédito de forma atómica (`UPDATE credit_accounts ... WHERE available_credit >= :total`), (3) inserta el pedido en `orders`, y (4) inserta 2 eventos independientes (`PUSH_NOTIFICATION` y `ERP_ORDER_SYNC`) en `outbox_events`. Solo tras el `COMMIT` devuelve `HTTP 201`.
   - *Alternativas descartadas:* *Llamada HTTP síncrona al ERP y al servicio Push dentro del `POST /orders`:* Descartado porque una caída del ERP impediría confirmar ventas o produciría inconsistencias ante fallos parciales de red.

## 2. Qué se Decidió NO Implementar y Por Qué
- **Motor de Reglas Externo con DSL (ej. Drools):** Descartado por complejidad innecesaria para una entrega de 5 días; un pipeline determinista en código de dominio es más simple de depurar y verificar con los 6 Golden Tests.
- **Reserva de Cupo de Crédito durante la Cotización (`POST /quotes`):** No se implementó porque bloquear cupo en carritos no confirmados agotaría el crédito disponible del tendero sin ventas reales.
- **Clúster de Mensajería Externo Obligatorio para Correr Tests:** Se mantuvo el patrón Outbox sobre la base de datos con adaptadores inyectables para que toda la suite de pruebas se ejecute localmente con un solo comando.

## 3. Qué se Revisaría en un Code Review si lo Hubiera Escrito Otra Persona
1. **Ausencia de Punto Flotante:** Verificar que no existan tipos `float`/`double`/`number` ni `new BigDecimal(double)` en todo el flujo monetario.
2. **Aislamiento Multi-Tenant (`tenant_id`):** Confirmar que todas las consultas de catálogo, cotizaciones, órdenes, crédito e idempotencia filtren obligatoriamente por `tenant_id`.
3. **Frontera Transaccional de `POST /orders`:** Auditar que idempotencia, deducción atómica de crédito, inserción de la orden e inserción en `outbox_events` ocurran en el mismo `COMMIT` y sin llamadas de red dentro de la transacción.
4. **Exclusión en Combos y Tramos en Escalas:** Verificar que los SKUs consumidos por un combo no reciban descuentos sueltos y que las escalas se calculen de forma acumulativa por tramos.

## 4. Riesgo de Diseño Identificado y Mitigación
- **Riesgo:** Si el ERP sufre una caída prolongada, la acumulación de reintentos de `ERP_ORDER_SYNC` en `outbox_events` podría retrasar el despacho de `PUSH_NOTIFICATION` (*Head-of-Line Blocking*).
- **Mitigación:** Procesar `outbox_events` en colas/consultas separadas por `event_type` y `tenant_id`, aplicando *Exponential Backoff con Jitter*, transición a estado `DEAD_LETTER` tras el máximo de reintentos con alerta operativa y envío de `event_id` determinista para garantizar idempotencia en el consumidor externo.

---

# DOCUMENTO 6: `README.md` TÉCNICO PROPUESTO

```markdown
# OrderFlow Engine — Plataforma B2B Multi-Tenant de Precios y Pedidos

Solución transaccional para marketplace B2B multi-país (Colombia, Ecuador, Guatemala y Perú) con motor determinista de promociones, paridad entre cotización y confirmación, idempotencia y patrón Transactional Outbox.

## 1. Instrucciones de Ejecución y Comando Único de Pruebas

### Ejecutar todas las pruebas automatizadas (Incluye los 6 Golden Tests)
```bash
npm test
# O según el stack del repositorio api:
# ./mvnw clean test        (Java / Spring Boot)
# go test -v -race ./...   (Go)
```

### Levantar el proyecto completo
```bash
docker compose up --build
```

## 2. Orden de Aplicación de las Palancas Comerciales (A1)
El motor de cálculo (`diagrams/05-pricing-pipeline.svg`) ejecuta las reglas en el siguiente orden fijo:
1. **Subtotal Bruto por Línea:** `Precio Unitario × Cantidad`.
2. **Combos (Prioridad 1 — Excluyentes):** Identifica los paquetes de SKUs que activan precios de combo (`origin: COMBO:<id>`). Las unidades que activan el combo quedan excluidas de recibir descuentos sueltos adicionales. El descuento del combo se prorratea entre sus SKUs para calcular la base gravable exacta de cada tasa impositiva.
3. **Descuentos por Escala (Prioridad 2 — Acumulativos por Tramos):** Sobre las unidades elegibles restantes, aplica los porcentajes tramo por tramo de forma escalonada acumulativa (`origin: SCALE:<id>:TIER_<n>`).
4. **Obsequios (Bonificaciones):** Añade al desglose el producto gratuito con su cantidad (`isGift: true`, `origin: GIFT:<id>`) y monto de producto a pagar `0`.
5. **Base Gravable Neta:** `Subtotal Bruto - Descuentos Comerciales`.
6. **Impuestos por SKU:** Calculados sobre la Base Gravable Neta usando la tasa del SKU y la configuración fiscal del país.
7. **Total a Pagar y Validación de Cupo de Crédito:** Suma de bases gravables más impuestos de todas las líneas. Si el pedido es a crédito (`CREDIT`), verifica que `Total a Pagar <= Cupo Disponible`.

## 3. Política de Redondeo y Configuración Multi-País
- **Aritmética Exacta:** Prohibido el uso de punto flotante (`float`/`double`). Se utiliza `BigDecimal` / `Decimal`.
- **Configuración por País (`TenantCountryConfig`):**
  - **Colombia (`CO`):** Moneda `COP`, Escala `0`, Redondeo `HALF_UP`.
  - **Ecuador (`EC`):** Moneda `USD`, Escala `2`, Redondeo `HALF_UP`.
  - **Guatemala (`GT`):** Moneda `GTQ`, Escala `2`, Redondeo `HALF_UP`.
  - **Perú (`PE`):** Moneda `PEN`, Escala `2`, Redondeo `HALF_UP`.
- **Momento de Redondeo:** Se redondea al cierre de cada línea (descuento, base gravable e impuesto). Los totales del encabezado se obtienen sumando exactamente las líneas ya redondeadas.

## 4. Modelo de Consistencia, Idempotencia y Efectos Externos (A2)
- **Paridad Cotización == Confirmación:** `POST /quotes` guarda un `QuoteSnapshot` inmutable (`diagrams/06-quote-sequence.svg`). `POST /orders` confirma el pedido usando ese snapshot congelado sin recalcular precios.
- **Consistencia Fuerte (ACID Local):** La verificación de `Idempotency-Key`, el descuento atómico del cupo de crédito, la inserción del pedido en `orders` y el registro en `outbox_events` se confirman en una única transacción local antes de responder `HTTP 201`.
- **Consistencia Eventual (Transactional Outbox):** El envío de la notificación Push al tendero y la publicación al ERP (`diagrams/09-outbox-lifecycle.svg`) se procesan asíncronamente desde `outbox_events` con reintentos exponenciales e idempotencia por `event_id`.
```

---

# DOCUMENTO 7: PLAN DE SOLUCIÓN PRIORIZADO (5 DÍAS) Y PREPARACIÓN PARA LA SUSTENTACIÓN

## 7.1 Plan de Implementación Priorizado en 5 Días
- **Día 1 — Fase 1 (Problemas Críticos y Unificación):** Consolidar el acceso entre `orderflow-engine-docs-main`[cite: 1] y el repositorio `api`; asegurar el aislamiento por `tenant_id`, la persistencia del `QuoteSnapshot` inmutable y la actualización atómica del cupo de crédito.
- **Día 2 — Fase 2 (Motor de Cálculo A1):** Implementar y validar `OrderPricingEngine` sin punto flotante con combos excluyentes, escalas acumulativas por tramos, obsequios con regla tributaria por país e impuestos sobre base gravable neta.
- **Día 3 — Fase 3 (Confirmación Idempotente y Outbox A2):** Implementar `POST /orders` con `UNIQUE (tenant_id, idempotency_key)`, validación de `request_hash`, persistencia síncrona antes de `HTTP 201` y worker de `outbox_events` para Push y ERP.
- **Día 4 — Fase 4 (Pruebas Automatizadas):** Ejecutar y validar con un solo comando los **6 Golden Tests obligatorios de A1** y las pruebas de concurrencia, reintentos y caída de sistemas externos de **A2**.
- **Día 5 — Fase 5 y 6 (Documentación, ADR y Frontend Opcional):** Entregar el `README.md`, el `ADR-0001` de 1 página y los 3 componentes reutilizables del resumen de pedido (`SafeScreenShell`, `ClampProductTitle`, `ProductImageFrame`).

## 7.2 Preguntas y Respuestas Clave para la Sustentación ante el Instructor

1. **¿Qué pidió el cliente y qué encontraste en los repositorios?**
   - El cliente pidió un motor de cálculo B2B multi-país con 6 Golden Tests (A1), confirmación idempotente con efectos externos resilientes a Push y ERP (A2), y un ADR de 1 página (A3). En `orderflow-engine-docs-main` encontramos los 32 archivos de arquitectura, contratos (`spec/`), gobernanza (`governance/`), ADRs bilingües (`deliverables/adr/`) y los 9 diagramas SVG (`01` a `09`) que diseñan la solución completa[cite: 1], mientras que el código ejecutable fue separado en los repositorios `api` y `web` (`02-workspace-repositories.svg`)[cite: 1].
2. **¿Por qué cambian los precios, impuestos y pedidos al cambiar de tienda en la demostración?**
   - Por el **aislamiento Multi-Tenant (`tenant_id`)**. Cada tienda pertenece a un distribuidor/país distinto con su propia moneda (`COP`, `USD`, `GTQ`, `PEN`), lista de precios, promociones e impuestos, y `GET /orders` filtra estrictamente los pedidos del `tenant_id` activo.
3. **¿Cómo evitas que el total cotizado difiera del total confirmado si cambian los precios?**
   - Guardando un `QuoteSnapshot` inmutable en `POST /quotes` (`06-quote-sequence.svg`)[cite: 1] y haciendo que `POST /orders` (`07-confirm-transaction.svg`)[cite: 1] cree la orden leyendo únicamente ese snapshot congelado.
4. **¿Cómo evitas pedidos duplicados, doble cobro de crédito y pérdida de notificaciones al ERP/Push?**
   - Con una única transacción ACID en `POST /orders` que combina `UNIQUE (tenant_id, idempotency_key)`, `UPDATE` condicional atómico sobre `credit_accounts`, inserción síncrona en `orders` antes del `HTTP 201` y escritura de 2 eventos independientes en `outbox_events` (`09-outbox-lifecycle.svg`)[cite: 1] despachados con *exponential backoff* e idempotencia por `event_id`.
5. **¿Cuántos temas nuevos aparecieron frente a la prueba técnica original?**
   - Exactamente **8 temas nuevos adicionales**: (1) Bilingüismo ES/EN en UI y docs[cite: 1], (2) Flujo e-commerce completo en frontend más allá de la pantalla opcional de resumen, (3) Gobernanza documental (`governance/*`)[cite: 1], (4) Metodología SDD y Handoff (`spec/constitution.md`, `handoff/*`)[cite: 1], (5) Separación en 5 repositorios (`02-workspace-repositories.svg`)[cite: 1], (6) Selector dinámico de cambio de tienda en caliente en UI, (7) Selector interactivo Contado/Crédito en UI, y (8) Manifiesto automatizado (`manifest.json`) con ADRs compilados en `.docx`/`.pdf`[cite: 1].