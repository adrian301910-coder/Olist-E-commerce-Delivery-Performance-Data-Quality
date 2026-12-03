-- Paso 9: crear y cargar orders con fechas de tipo DATETIME.
-- Este bloque SÍ crea una tabla y guarda sus datos.
-- La fuente orders_staging se conserva sin modificaciones.
-- Ejecutar una sola vez. Si orders ya existe, detenerse y revisar el mensaje.
-- No usar DROP, TRUNCATE, IGNORE ni REPLACE para repetir este paso.

CREATE TABLE olist_portfolio.orders (
    order_id VARCHAR(100) NOT NULL PRIMARY KEY,
    customer_id VARCHAR(100),
    order_status VARCHAR(50),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME,
    INDEX idx_orders_customer_id (customer_id)
) ENGINE = InnoDB
AS
SELECT
    NULLIF(TRIM(order_id), '') AS order_id,
    NULLIF(TRIM(customer_id), '') AS customer_id,
    NULLIF(TRIM(order_status), '') AS order_status,
    STR_TO_DATE(
        NULLIF(TRIM(order_purchase_timestamp), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS order_purchase_timestamp,
    STR_TO_DATE(
        NULLIF(TRIM(order_approved_at), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS order_approved_at,
    STR_TO_DATE(
        NULLIF(TRIM(order_delivered_carrier_date), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS order_delivered_carrier_date,
    STR_TO_DATE(
        NULLIF(TRIM(order_delivered_customer_date), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS order_delivered_customer_date,
    STR_TO_DATE(
        NULLIF(TRIM(order_estimated_delivery_date), ''),
        '%Y-%m-%d %H:%i:%s'
    ) AS order_estimated_delivery_date
FROM olist_portfolio.orders_staging;

-- PRIMARY KEY exige identificadores de pedido únicos y no nulos.
-- Los VARCHAR mantienen el tamaño máximo de las columnas de carga.
-- El índice de customer_id facilitará las consultas con clientes.
-- Las fechas ausentes permanecen como NULL y se conservan todos los estados.
-- No se declara todavía una clave foránea: falta verificar las relaciones con customers.
-- Referencia: https://dev.mysql.com/doc/refman/8.0/en/create-table-select.html

