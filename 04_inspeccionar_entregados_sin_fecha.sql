-- Olist: inspeccionar pedidos entregados sin fecha de entrega registrada.
-- Solo lectura. No eliminar registros ni rellenar fechas en este paso.
-- Resultado previo: 8 pedidos cumplen esta condición.

SELECT
    order_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM olist_portfolio.orders_staging
WHERE order_status = 'delivered'
  AND (
      order_delivered_customer_date IS NULL
      OR TRIM(order_delivered_customer_date) = ''
  )
ORDER BY order_purchase_timestamp, order_id;

-- WHERE muestra los registros concretos detrás del conteo agregado.
-- AND exige que el pedido sea delivered y que falte la fecha.
-- Los paréntesis agrupan las dos formas de ausencia: NULL o texto vacío.
-- La fecha estimada no reemplaza la fecha de entrega real.
-- No se ha ejecutado esta consulta desde el asistente.
