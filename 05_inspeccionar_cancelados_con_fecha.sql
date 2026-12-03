-- Olist: inspeccionar pedidos cancelados con un valor de fecha de entrega.
-- Solo lectura. Resultado esperado según el conteo previo: 6 filas.
-- No se supone que el valor sea una fecha válida ni se cambia el estado.

SELECT
    order_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM olist_portfolio.orders_staging
WHERE order_status = 'canceled'
  AND order_delivered_customer_date IS NOT NULL
  AND TRIM(order_delivered_customer_date) <> ''
ORDER BY order_purchase_timestamp, order_id;

-- IS NOT NULL descarta la ausencia de valor.
-- <> significa distinto de: se descartan también los textos vacíos o con espacios.
-- La combinación de estado canceled y fecha de entrega se investiga;
-- por sí sola no prueba una devolución ni un error del registro.
