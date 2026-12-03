-- Paso 20: contar pedidos por rango de días de retraso.
-- Solo lectura. Copiar y ejecutar todo el bloque desde WITH hasta el último ;.
-- WITH prepara un resultado con nombre que solo existe para esta consulta.
-- Los rangos son exploratorios; no representan categorías oficiales de la empresa.

WITH retrasos AS (
    SELECT
        order_id,
        DATEDIFF(
            order_delivered_customer_date,
            order_estimated_delivery_date
        ) AS dias_retraso
    FROM olist_portfolio.orders
    WHERE order_status = 'delivered'
      AND order_purchase_timestamp IS NOT NULL
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
      AND order_delivered_customer_date >= order_purchase_timestamp
      AND DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date)
)
SELECT
    CASE
        WHEN dias_retraso <= 3 THEN '1 a 3 dias'
        WHEN dias_retraso <= 7 THEN '4 a 7 dias'
        WHEN dias_retraso <= 14 THEN '8 a 14 dias'
        WHEN dias_retraso <= 30 THEN '15 a 30 dias'
        ELSE 'Mas de 30 dias'
    END AS tramo_retraso,
    COUNT(*) AS pedidos_retrasados
FROM retrasos
GROUP BY tramo_retraso
ORDER BY MIN(dias_retraso);

-- El primer bloque mantiene la población tardía de los pasos 16 y 19.
-- Todos sus dias_retraso deben ser positivos por el filtro de días calendario.
-- CASE se evalúa de arriba abajo: un retraso de 5 días entra en 4 a 7.
-- GROUP BY cuenta los pedidos que recibieron la misma etiqueta.
-- MIN ordena los grupos por su menor retraso observado, no alfabéticamente.
-- La suma de los grupos debe ser 6534 si no cambió la población.
-- Los rangos sin pedidos no aparecerán como filas con cero.
-- No hay LIMIT: se muestran todos los grupos presentes.
-- El máximo de 188 días sigue pendiente de inspección del registro concreto.
-- Referencia: https://dev.mysql.com/doc/refman/8.0/en/with.html
-- Resultado comprobado el 27 de octubre de 2026:
-- 1-3 días: 1870; 4-7: 1802; 8-14: 1478; 15-30: 1039; más de 30: 345.
-- Total: 6534 pedidos retrasados.
