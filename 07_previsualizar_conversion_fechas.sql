-- Olist: previsualizar la conversión de texto a fecha y hora.
-- Solo lectura. No cambia los tipos ni los valores de orders_staging.
-- LIMIT 10 permite observar ejemplos; no valida todos los registros.
-- Control anterior: las cinco columnas respetan la estructura
-- YYYY-MM-DD HH:MM:SS en los valores no vacíos, tras TRIM.

SELECT
    order_id,
    order_purchase_timestamp AS compra_original,
    STR_TO_DATE(
        NULLIF(TRIM(order_purchase_timestamp), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS compra_fecha,
    STR_TO_DATE(
        NULLIF(TRIM(order_delivered_customer_date), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS entrega_fecha
FROM olist_portfolio.orders_staging
LIMIT 10;

-- %Y: año de cuatro dígitos. %m: mes. %d: día.
-- %H: hora de 00 a 23. %i: minutos. %s: segundos.
-- NULLIF conserva como NULL las fechas ausentes tras quitar espacios.
-- El texto original y la fecha convertida pueden verse iguales en la cuadrícula;
-- la diferencia es el tipo del resultado, útil para operaciones de fechas.
-- Una fecha imposible puede provocar un error en MySQL 8.0.35 o posterior.
-- No se debe interpretar un formato correcto como garantía de fecha válida.
-- Referencia: https://dev.mysql.com/doc/refman/8.0/en/date-and-time-functions.html#function_str-to-date
