-- Paso 8: comprobar la conversión de las cinco columnas en todos los pedidos.
-- Solo lectura. Pegar debajo de la consulta anterior y ejecutar este bloque completo.
-- Sin LIMIT: COUNT y las conversiones revisan toda orders_staging.
-- Se compara el número de textos presentes con el de fechas convertidas.
-- Los valores ausentes no cuentan como fallos de conversión.

SELECT
    COUNT(*) AS total_pedidos,
    COUNT(NULLIF(TRIM(order_purchase_timestamp), ''))
    - COUNT(STR_TO_DATE(
        NULLIF(TRIM(order_purchase_timestamp), ''),
        '%Y-%m-%d %H:%i:%s'
    )) AS compra_no_convertida,
    COUNT(NULLIF(TRIM(order_approved_at), ''))
    - COUNT(STR_TO_DATE(
        NULLIF(TRIM(order_approved_at), ''),
        '%Y-%m-%d %H:%i:%s'
    )) AS aprobacion_no_convertida,
    COUNT(NULLIF(TRIM(order_delivered_carrier_date), ''))
    - COUNT(STR_TO_DATE(
        NULLIF(TRIM(order_delivered_carrier_date), ''),
        '%Y-%m-%d %H:%i:%s'
    )) AS transportista_no_convertida,
    COUNT(NULLIF(TRIM(order_delivered_customer_date), ''))
    - COUNT(STR_TO_DATE(
        NULLIF(TRIM(order_delivered_customer_date), ''),
        '%Y-%m-%d %H:%i:%s'
    )) AS entrega_no_convertida,
    COUNT(NULLIF(TRIM(order_estimated_delivery_date), ''))
    - COUNT(STR_TO_DATE(
        NULLIF(TRIM(order_estimated_delivery_date), ''),
        '%Y-%m-%d %H:%i:%s'
    )) AS estimada_no_convertida
FROM olist_portfolio.orders_staging;

-- Si termina correctamente, cada diferencia debe ser 0 para continuar.
-- Si MySQL devuelve un error o advertencias, revisar ese resultado primero.
-- Una fecha fuera de rango puede causar un error en vez de devolver NULL.
-- Esto no comprueba que la entrega sea posterior a la compra.
-- La tabla original permanece sin cambios.

