-- Paso 13: inspeccionar los diez mayores adelantos del envío respecto a la compra.
-- Solo lectura. El paso 12 detectó 166 pedidos con esta señal.
-- Esta muestra se ordena por la diferencia más negativa; no es aleatoria.

SELECT
    order_id,
    order_status,
    order_purchase_timestamp AS compra,
    order_delivered_carrier_date AS envio,
    TIMESTAMPDIFF(
        SECOND,
        order_purchase_timestamp,
        order_delivered_carrier_date
    ) AS segundos_compra_a_envio
FROM olist_portfolio.orders
WHERE order_delivered_carrier_date < order_purchase_timestamp
ORDER BY segundos_compra_a_envio, order_id
LIMIT 10;

-- TIMESTAMPDIFF(unidad, inicio, fin) calcula fin menos inicio en esa unidad.
-- Un número negativo indica que el envío está registrado antes de la compra.
-- SECOND conserva la precisión a segundos de estas columnas DATETIME.
-- No se modifican registros ni se atribuye una causa a la diferencia.
-- Queda pendiente inspeccionar las 23 entregas anteriores al envío.
