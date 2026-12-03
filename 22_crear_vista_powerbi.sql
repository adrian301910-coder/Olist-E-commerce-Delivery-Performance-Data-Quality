-- Paso 22: guardar una vista de pedidos y clientes para el dashboard.
-- A) CREATE VIEW guarda una definición de consulta, no una copia de las filas.
-- Ejecutar una sola vez. Si la vista ya existe, revisar el mensaje antes de continuar.
-- No se usan DROP ni OR REPLACE, y no se modifican pedidos ni clientes.
-- B) La consulta final comprueba los conteos de la vista.

CREATE VIEW olist_portfolio.vw_pedidos_clientes AS
SELECT
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    c.customer_zip_code_prefix,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    CASE
        WHEN o.order_status = 'delivered'
             AND o.order_purchase_timestamp IS NOT NULL
             AND o.order_delivered_customer_date IS NOT NULL
             AND o.order_delivered_customer_date >= o.order_purchase_timestamp
        THEN 1 ELSE 0
    END AS evaluable_tiempo_entrega,
    CASE
        WHEN o.order_status = 'delivered'
             AND o.order_purchase_timestamp IS NOT NULL
             AND o.order_delivered_customer_date IS NOT NULL
             AND o.order_estimated_delivery_date IS NOT NULL
             AND o.order_delivered_customer_date >= o.order_purchase_timestamp
        THEN 1 ELSE 0
    END AS evaluable_puntualidad
FROM olist_portfolio.orders AS o
LEFT JOIN olist_portfolio.customers AS c
    ON o.customer_id = c.customer_id;

-- Si CREATE VIEW terminó correctamente, ejecutar esta comprobación de solo lectura.
SELECT
    COUNT(*) AS filas_vista,
    COUNT(DISTINCT order_id) AS pedidos_unicos,
    SUM(evaluable_tiempo_entrega) AS pedidos_para_tiempos,
    SUM(evaluable_puntualidad) AS pedidos_para_puntualidad
FROM olist_portfolio.vw_pedidos_clientes;

-- Esperado con los datos comprobados: 99441, 99441, 96470, 96470.
-- Cada fila es un pedido, incluidos estados no entregados y fechas ausentes.
-- 1 en una marca evaluable permite incluir el pedido en ese indicador; 0 lo excluye.
-- Las marcas reproducen exactamente los filtros de los pasos 15 y 16.
-- Para puntualidad deberá compararse el día calendario de entrega con el estimado.
-- El código postal conserva el tipo de texto de la tabla customers.
-- customer_unique_id sirve para distinguir personas de registros customer_id.
-- La vista refleja las tablas actuales al consultarla; no es un respaldo histórico.
-- Referencia: https://dev.mysql.com/doc/refman/8.0/en/create-view.html
