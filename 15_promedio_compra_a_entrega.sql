-- Paso 15: calcular el tiempo promedio desde la compra hasta la entrega.
-- Pregunta de negocio: ¿cuántos días transcurren, en promedio, entre ambos eventos?
-- Solo lectura. Se utilizan pedidos delivered con ambas fechas y duración no negativa.
-- Este indicador NO usa la fecha de envío al transportista.

SELECT
    COUNT(*) AS pedidos_utilizados,
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                SECOND,
                order_purchase_timestamp,
                order_delivered_customer_date
            ) / 86400.0
        ),
        2
    ) AS promedio_dias_entrega
FROM olist_portfolio.orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL
  AND order_delivered_customer_date >= order_purchase_timestamp;

-- TIMESTAMPDIFF obtiene los segundos transcurridos entre compra y entrega.
-- Dividir entre 86400 transforma segundos en días de 24 horas, incluidos decimales.
-- AVG calcula la media de esas duraciones y ROUND la presenta con dos decimales.
-- COUNT(*) informa cuántos pedidos entran en el indicador.
-- Se excluyen cancelados y los delivered sin las fechas necesarias.
-- Un problema de la fecha de envío no excluye por sí solo un pedido de esta media:
-- aquí se utilizan únicamente compra y entrega real, siempre que cumplan los filtros.
-- No se estima ni se rellena una fecha real ausente, y no se calculan días hábiles.
-- El promedio es global; no permite concluir por sí solo si la operación fue buena o mala.
-- Resultado comprobado el 27 de octubre de 2026:
-- pedidos_utilizados = 96470; promedio_dias_entrega = 12.56.
