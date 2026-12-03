-- Olist: distribución de pedidos por estado.
-- Solo lectura. Ejecutar este bloque en una pestaña nueva de MySQL Workbench.
-- Se usa el nombre completo de la tabla para trabajar en olist_portfolio.

SELECT
    order_status,
    COUNT(*) AS cantidad_pedidos
FROM olist_portfolio.orders_staging
GROUP BY order_status
ORDER BY cantidad_pedidos DESC;

-- Interpretación:
-- GROUP BY reúne las filas con el mismo valor de order_status.
-- COUNT(*) cuenta los pedidos de cada grupo, dado el control previo de unicidad.
-- ORDER BY ... DESC presenta primero los estados más frecuentes.
-- Observar también si aparecen valores vacíos o NULL.
-- No se ha ejecutado esta consulta desde el asistente ni se han supuesto resultados.
