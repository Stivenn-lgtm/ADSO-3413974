# A1 · Formato Propio de Ficha Técnica — SAB (v2.3)

**Producto:** G3-P1 · **Estándares de referencia:** `ISO/IEC/IEEE 29148:2018` (requisitos verificables) e `ISO/IEC 25010:2023` (calidad de producto).  
**Regla de neutralidad:** Ninguna ficha técnica exige marcas ni modelos comerciales como requisito obligatorio; toda característica incluye **valor mínimo, unidad y método objetivo de verificación**.

## Plantilla Estándar (`14` Campos Obligatorios ≥ `12` Exigidos)

| # | Campo | Propósito en el proceso de evaluación y compra |
|---|---|---|
| 01 | **Código de ficha** | Identificador único trazable (`FT-SAB-SW-01`, `FT-SAB-SW-02`, `FT-SAB-HW-01`, `FT-SAB-HW-02`). |
| 02 | **Nombre del bien o servicio** | Denominación genérica sin marca comercial. |
| 03 | **Categoría** | Software propio, Servicio en nube / API, Hardware periférico o Estación de trabajo. |
| 04 | **Versión y fecha** | Control de vigencia de la especificación. |
| 05 | **Descripción funcional y propósito** | Para qué sirve dentro del proyecto SAB (`SRS-SAB-001` v2.3). |
| 06 | **Cantidad y unidad de medida** | Cantidad derivada de la Variante B (`120` usuarios, `30` concurrentes, `2` sedes Neiva). |
| 07 | **Tabla de características técnicas medibles** | Mínimo `6` características con **valor, unidad y método de verificación** al recibir el bien o servicio. |
| 08 | **Compatibilidad e interoperabilidad** | Navegadores, protocolos (`HTTPS`, `WebAuthn`, `UVC`, `OpenAPI`), sistema operativo e integración con SAB. |
| 09 | **Normas y estándares aplicables** | Referentes legales y técnicos obligatorios (Ley 1581, WCAG 2.1 AA, TLS 1.3, W3C WebAuthn, ISO 25010). |
| 10 | **Requisitos de seguridad y privacidad** | Cifrado, control de acceso, no almacenamiento de imágenes en logs y revocación. |
| 11 | **Condiciones de entrega / despliegue** | Modo de entrega, Docker Compose o instalación en las 2 sedes. |
| 12 | **Garantía mínima** | Plazo y tiempo máximo de reposición o corrección sin costo. |
| 13 | **Soporte y mantenimiento** | Cobertura de acompañamiento y actualización requerida. |
| 14 | **Observaciones y exclusiones** | Aclaraciones técnicas, dependencias pendientes de aprobación o exclusiones. |
