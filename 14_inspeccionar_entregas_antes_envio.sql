-- Paso 14: inspeccionar entregas registradas antes del envío.
-- Solo lectura. El paso 12 detectó 23 pedidos con esta señal.
-- Se muestran los diez casos con la diferencia más negativa.

SELECT
    order_id,
    order_status,
    order_delivered_carrier_date AS envio,
    order_delivered_customer_date AS entrega,
    TIMESTAMPDIFF(
        SECOND,
        order_delivered_carrier_date,
        order_delivered_customer_date
    ) AS segundos_envio_a_entrega
FROM olist_portfolio.orders
WHERE order_delivered_customer_date < order_delivered_carrier_date
ORDER BY segundos_envio_a_entrega, order_id
LIMIT 10;

-- Diferencia = entrega menos envío, en segundos.
-- Los resultados son negativos porque el WHERE exige entrega anterior al envío.
-- Esta muestra no explica la causa ni representa todos los 23 pedidos.
-- No corregir fechas ni borrar pedidos a partir de este resultado.
