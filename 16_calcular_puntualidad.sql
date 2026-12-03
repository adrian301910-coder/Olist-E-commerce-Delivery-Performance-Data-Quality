-- Paso 16: calcular puntualidad respecto al día estimado de entrega.
-- Solo lectura.
-- Regla del indicador: entrega en el día estimado o antes = a tiempo.
-- DATE extrae el día calendario; la comparación no utiliza horas.
-- Se parte de la población del paso 15 y se exige además una fecha estimada.

SELECT
    COUNT(*) AS pedidos_evaluados,
    SUM(CASE
        WHEN DATE(order_delivered_customer_date)
             <= DATE(order_estimated_delivery_date)
        THEN 1 ELSE 0
    END) AS a_tiempo,
    SUM(CASE
        WHEN DATE(order_delivered_customer_date)
             > DATE(order_estimated_delivery_date)
        THEN 1 ELSE 0
    END) AS con_retraso,
    ROUND(
        100.0 * SUM(CASE
            WHEN DATE(order_delivered_customer_date)
                 <= DATE(order_estimated_delivery_date)
            THEN 1 ELSE 0
        END) / NULLIF(COUNT(*), 0),
        2
    ) AS porcentaje_a_tiempo
FROM olist_portfolio.orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_delivered_customer_date >= order_purchase_timestamp;

-- Puntualidad (%) = pedidos a tiempo / pedidos evaluados * 100.
-- NULLIF evita dividir entre cero si no hubiera pedidos evaluables.
-- Los entregados sin entrega real o sin fecha estimada no se clasifican.
-- Los cancelados quedan fuera por el filtro de estado.
-- a_tiempo + con_retraso debe coincidir con pedidos_evaluados.
-- El denominador podría ser menor a 96470 si faltan fechas estimadas.
-- No se penaliza una entrega por ocurrir después de medianoche del día prometido.
-- Regla analítica por día; no se supone una promesa específica de hora.
-- Resultado comprobado el 27 de octubre de 2026:
-- evaluados 96470; a tiempo 89936; con retraso 6534; puntualidad 93.23 %.
