-- Paso 17: localizar los estados del cliente con más pedidos retrasados.
-- Pregunta de negocio: ¿en qué ubicaciones se concentra el mayor número de retrasos?
-- Solo lectura. Se conserva la misma población evaluable y regla del paso 16.
-- customer_state es el estado geográfico; order_status es la situación del pedido.

SELECT
    c.customer_state AS estado_cliente,
    COUNT(*) AS pedidos_evaluados,
    SUM(CASE
        WHEN DATE(o.order_delivered_customer_date)
             > DATE(o.order_estimated_delivery_date)
        THEN 1 ELSE 0
    END) AS con_retraso,
    ROUND(
        100.0 * SUM(CASE
            WHEN DATE(o.order_delivered_customer_date)
                 > DATE(o.order_estimated_delivery_date)
            THEN 1 ELSE 0
        END) / NULLIF(COUNT(*), 0),
        2
    ) AS porcentaje_retraso
FROM olist_portfolio.orders AS o
LEFT JOIN olist_portfolio.customers AS c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp IS NOT NULL
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
  AND o.order_delivered_customer_date >= o.order_purchase_timestamp
GROUP BY c.customer_state
ORDER BY con_retraso DESC, porcentaje_retraso DESC, estado_cliente
LIMIT 10;

-- LEFT JOIN añade la ubicación del cliente, manteniendo los pedidos.
-- El paso 11 verificó que esta relación no multiplica filas ni deja pedidos sin cliente.
-- GROUP BY calcula los conteos y la tasa por cada estado.
-- Se ordena primero por cantidad de retrasos, no por mayor porcentaje.
-- La tasa usa los pedidos evaluados dentro de cada estado como denominador.
-- LIMIT 10 presenta solo diez estados; no sumar esta muestra como si fuera el total.
-- Un volumen alto de retrasos y una tasa alta responden preguntas diferentes.
-- La ubicación del cliente no demuestra por sí sola la causa de los retrasos.
-- Resultados en el README.
