-- Paso 21: identificar el pedido o pedidos con el mayor retraso registrado.
-- Solo lectura. Ejecutar todo el bloque desde WITH hasta el último ;.
-- Se mantiene la población tardía de los pasos 16, 19 y 20.

WITH retrasos AS (
    SELECT
        order_id,
        order_purchase_timestamp AS compra,
        order_estimated_delivery_date AS estimada,
        order_delivered_customer_date AS entrega_real,
        DATEDIFF(
            order_delivered_customer_date,
            order_estimated_delivery_date
        ) AS dias_retraso
    FROM olist_portfolio.orders
    WHERE order_status = 'delivered'
      AND order_purchase_timestamp IS NOT NULL
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
      AND order_delivered_customer_date >= order_purchase_timestamp
      AND DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date)
)
SELECT
    order_id,
    compra,
    estimada,
    entrega_real,
    dias_retraso
FROM retrasos
WHERE dias_retraso = (SELECT MAX(dias_retraso) FROM retrasos)
ORDER BY order_id;

-- La subconsulta entre paréntesis obtiene un solo valor: el mayor retraso.
-- El WHERE recupera las filas cuyo retraso coincide con ese valor.
-- Se esperan 188 días si no cambió la población; puede haber empates.
-- No hay LIMIT para conservar todos los pedidos empatados en el máximo.
-- La inspección comprueba las fechas registradas, no la verdad del evento real.
-- No eliminar ni corregir un caso solo por ser extremo.
-- Resultado comprobado el 27 de octubre de 2026: una fila con 188 días.
-- Compra 2018-02-23; estimada 2018-03-15; entrega real 2018-09-19.
