-- Olist: revisar fechas de entrega ausentes según el estado del pedido.
-- Solo lectura. Ejecutar únicamente esta consulta.
-- La columna todavía es texto; no se convierte ni modifica en este paso.
-- Se consideran ausentes los NULL, las cadenas vacías y los espacios.

SELECT
    order_status,
    COUNT(*) AS cantidad_pedidos,
    SUM(
        CASE
            WHEN order_delivered_customer_date IS NULL
                 OR TRIM(order_delivered_customer_date) = ''
            THEN 1
            ELSE 0
        END
    ) AS sin_fecha_entrega
FROM olist_portfolio.orders_staging
GROUP BY order_status
ORDER BY cantidad_pedidos DESC;

-- CASE marca cada fecha ausente con 1 y las demás con 0.
-- SUM suma esas marcas para cada estado.
-- TRIM elimina espacios para detectar valores que parecen vacíos.
-- Este control no verifica el formato ni la validez de las fechas presentes.
-- Una fecha ausente en un pedido entregado requiere revisión.
-- No eliminar pedidos ni rellenar fechas sin investigar el contexto.
