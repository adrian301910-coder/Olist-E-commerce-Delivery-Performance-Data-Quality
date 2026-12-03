-- Paso 10: comprobar la tabla orders tras crearla correctamente.
-- Solo lectura. El conteo de la fuente es una subconsulta que devuelve un número.

SELECT
    (SELECT COUNT(*) FROM olist_portfolio.orders_staging) AS filas_origen,
    COUNT(*) AS filas_orders,
    COUNT(DISTINCT order_id) AS ids_unicos,
    SUM(CASE
        WHEN order_status = 'delivered'
             AND order_delivered_customer_date IS NULL
        THEN 1 ELSE 0
    END) AS entregados_sin_fecha,
    SUM(CASE
        WHEN order_status = 'canceled'
             AND order_delivered_customer_date IS NOT NULL
        THEN 1 ELSE 0
    END) AS cancelados_con_fecha
FROM olist_portfolio.orders;

-- Si la fuente no cambió, esperamos: 99441, 99441, 99441, 8 y 6.
-- Estos controles no sustituyen la comprobación de coherencia temporal.

