-- Olist: comprobar la estructura de las cinco columnas de fecha antes de convertir.
-- Solo lectura. Devuelve una fila con cinco conteos.
-- Formato esperado: YYYY-MM-DD HH:MM:SS.
-- TRIM quita espacios externos; NULLIF convierte el texto vacío a NULL.
-- Este control separa valores ausentes de valores con estructura distinta.
-- No valida aún rangos, días del calendario ni secuencia de eventos.

SELECT
    SUM(CASE WHEN NULLIF(TRIM(order_purchase_timestamp), '')
        NOT REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
        THEN 1 ELSE 0 END) AS compra_formato_distinto,
    SUM(CASE WHEN NULLIF(TRIM(order_approved_at), '')
        NOT REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
        THEN 1 ELSE 0 END) AS aprobacion_formato_distinto,
    SUM(CASE WHEN NULLIF(TRIM(order_delivered_carrier_date), '')
        NOT REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
        THEN 1 ELSE 0 END) AS transportista_formato_distinto,
    SUM(CASE WHEN NULLIF(TRIM(order_delivered_customer_date), '')
        NOT REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
        THEN 1 ELSE 0 END) AS entrega_formato_distinto,
    SUM(CASE WHEN NULLIF(TRIM(order_estimated_delivery_date), '')
        NOT REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
        THEN 1 ELSE 0 END) AS estimada_formato_distinto
FROM olist_portfolio.orders_staging;

-- Un cero indica que no se encontraron textos presentes con estructura distinta.
-- No significa que no existan fechas ausentes ni que todas las fechas sean válidas.
-- Referencia técnica: https://dev.mysql.com/doc/refman/8.0/en/regexp.html
