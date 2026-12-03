-- Paso 0: limpiar y validar clientes (customers_staging -> customers).
-- customers_staging contiene el CSV original de Olist cargado como texto.
-- TRIM quita espacios; LPAD devuelve a 5 dígitos los códigos postales
-- que perdieron su cero inicial (por ejemplo, 9790 -> 09790).

USE olist_portfolio;

INSERT INTO customers (
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
)
SELECT
    TRIM(customer_id),
    TRIM(customer_unique_id),
    LPAD(TRIM(customer_zip_code_prefix), 5, '0'),
    TRIM(customer_city),
    TRIM(customer_state)
FROM customers_staging;

-- Validación de la tabla final.
SELECT
    COUNT(*) AS total_clientes,
    COUNT(DISTINCT customer_id) AS ids_unicos,
    COUNT(DISTINCT customer_unique_id) AS clientes_unicos,
    SUM(CHAR_LENGTH(customer_zip_code_prefix) <> 5)
        AS codigos_postales_invalidos,
    SUM(customer_zip_code_prefix LIKE '0%')
        AS codigos_con_cero_inicial
FROM customers;

-- Resultado comprobado el 12 de octubre de 2026:
-- 99441 filas insertadas, 0 duplicados, 0 advertencias.
-- 99441 total, 99441 ids únicos, 96096 clientes únicos,
-- 0 códigos postales inválidos, 23995 con cero inicial.
