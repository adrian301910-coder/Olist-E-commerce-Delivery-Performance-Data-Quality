-- Paso 19: medir cuántos días duran los retrasos.
-- Solo lectura. Se conserva la misma población y regla de puntualidad del paso 16.
-- Se incluyen únicamente pedidos que llegaron después del día estimado.

SELECT
    COUNT(*) AS pedidos_retrasados,
    ROUND(
        AVG(DATEDIFF(
            order_delivered_customer_date,
            order_estimated_delivery_date
        )),
        2
    ) AS promedio_dias_retraso,
    MAX(DATEDIFF(
        order_delivered_customer_date,
        order_estimated_delivery_date
    )) AS maximo_dias_retraso
FROM olist_portfolio.orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_delivered_customer_date >= order_purchase_timestamp
  AND DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date);

-- DATEDIFF(fin, inicio) = fin menos inicio en días calendario; ignora las horas.
-- AVG calcula el retraso medio SOLO entre los pedidos retrasados.
-- MAX devuelve el mayor retraso; no describe el retraso típico.
-- COUNT(*) debería ser 6534 si no cambió la población desde el paso 16.
-- Se promedian diferencias enteras por día calendario, distintas de los días
-- transcurridos con decimales calculados con segundos en el paso 15.
-- Un máximo extremo puede influir en la media y requerir inspección posterior.
-- Referencia: https://dev.mysql.com/doc/refman/8.0/en/date-and-time-functions.html#function_datediff
-- Resultado comprobado el 27 de octubre de 2026:
-- pedidos_retrasados 6534; promedio_dias_retraso 10.62; maximo_dias_retraso 188.
