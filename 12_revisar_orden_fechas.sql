-- Paso 12: comprobar la secuencia de fechas en orders.
-- Solo lectura. Agregar debajo del paso 11 y ejecutar este bloque completo.
-- Cada columna cuenta una señal independiente; un pedido puede aparecer en varias.
-- Si falta alguna fecha, la comparación devuelve NULL y el CASE cuenta 0.
-- Por ello, estas columnas no sustituyen los controles de fechas ausentes.

SELECT
    SUM(CASE
        WHEN order_approved_at < order_purchase_timestamp
        THEN 1 ELSE 0
    END) AS aprobacion_antes_compra,
    SUM(CASE
        WHEN order_delivered_carrier_date < order_purchase_timestamp
        THEN 1 ELSE 0
    END) AS envio_antes_compra,
    SUM(CASE
        WHEN order_delivered_customer_date < order_purchase_timestamp
        THEN 1 ELSE 0
    END) AS entrega_antes_compra,
    SUM(CASE
        WHEN order_delivered_customer_date < order_delivered_carrier_date
        THEN 1 ELSE 0
    END) AS entrega_antes_envio
FROM olist_portfolio.orders;

-- No se espera ni se presupone un número concreto de incidencias.
-- Los valores mayores que cero requieren inspeccionar los registros.
-- No corregir ni eliminar registros por el solo resultado de este conteo.
-- No sumar las cuatro columnas como si fueran pedidos distintos.
