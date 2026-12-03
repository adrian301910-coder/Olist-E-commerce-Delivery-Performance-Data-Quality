-- Paso 18: ordenar estados por porcentaje de retraso.
-- Pregunta: ¿dónde fue más frecuente el retraso entre los pedidos evaluados?
-- Solo lectura. Se mantiene la población del paso 17.
-- Umbral exploratorio elegido para este ejercicio: al menos 100 pedidos por estado.
-- No es una regla de la empresa ni garantiza por sí solo precisión estadística.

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
HAVING COUNT(*) >= 100
ORDER BY porcentaje_retraso DESC, con_retraso DESC, estado_cliente
LIMIT 10;

-- WHERE filtra pedidos antes de agrupar.
-- HAVING filtra grupos después de calcular el total de pedidos de cada estado.
-- Ejemplo: un estado con 80 pedidos no aparece; uno con 500 sí puede aparecer.
-- El porcentaje usa los pedidos evaluados del propio estado como denominador.
-- Ahora el orden principal es la tasa, no el número absoluto de retrasos.
-- LIMIT 10 no muestra todos los estados que superan el umbral.
-- El resultado describe diferencias observadas; no identifica causas.
-- Resultados en el README.
