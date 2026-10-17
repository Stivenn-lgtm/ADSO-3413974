# Preguntas técnicas para la sustentación — OrderFlow Engine

1. **¿Cuál es la secuencia de procesamiento que debe seguir el motor de precios para aplicar correctamente los combos, los descuentos por escala, los obsequios, la base gravable y los impuestos, evitando descuentos duplicados?**

2. **¿Qué mecanismos de arquitectura y cálculo monetario permiten garantizar que el importe de una cotización se mantenga idéntico al confirmar el pedido, incluso cuando cambian los precios o las promociones?**

3. **¿Cómo debe implementarse la idempotencia en el endpoint `POST /orders` para prevenir la creación de pedidos duplicados y asegurar que el cupo de crédito no se reserve ni se consuma más de una vez?**

4. **¿Cómo debe diseñarse el procesamiento de eventos y efectos externos, como las notificaciones y la integración con el ERP, para gestionar fallos y reintentos sin comprometer la consistencia del pedido?**

5. **¿Qué elementos técnicos debe documentar un Architecture Decision Record (ADR) para justificar una decisión de arquitectura, evaluar alternativas y registrar riesgos y mitigaciones, y qué criterios deben considerarse para corregir los defectos opcionales del frontend?**
