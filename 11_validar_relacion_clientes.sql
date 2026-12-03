-- Paso 11: comprobar la relación de pedidos con clientes.
-- Solo lectura. Usar orders, la tabla ya preparada con fechas DATETIME.
-- LEFT JOIN mantiene los pedidos aunque no encuentre un cliente relacionado.

SELECT
    COUNT(*) AS filas_resultado,
    COUNT(DISTINCT o.order_id) AS pedidos_unicos,
    SUM(CASE
        WHEN c.customer_id IS NULL THEN 1
        ELSE 0
    END) AS pedidos_sin_cliente
FROM olist_portfolio.orders AS o
LEFT JOIN olist_portfolio.customers AS c
    ON o.customer_id = c.customer_id;

-- Esperado si la relación es completa y no multiplica filas:
-- filas_resultado = 99441, pedidos_unicos = 99441, pedidos_sin_cliente = 0.
-- Una diferencia entre filas_resultado y pedidos_unicos requiere investigar
-- coincidencias múltiples antes de sumar ventas u otras métricas.
-- Un pedido sin cliente se conserva en el resultado y se marca con el CASE.
