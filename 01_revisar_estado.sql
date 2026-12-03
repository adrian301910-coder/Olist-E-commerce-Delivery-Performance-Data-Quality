-- Olist: retomar el proyecto y comprobar el estado de los pedidos.
-- Estas consultas solo leen datos; no crean ni modifican tablas.
-- Última evidencia previa: customers, customers_staging y orders_staging.

-- 1. Seleccionar la base usada en el proyecto.
USE olist_portfolio;

-- 2. Comprobar qué tablas existen actualmente.
SHOW TABLES;

-- 3. Comprobar si la tabla de carga de pedidos contiene filas.
-- Este conteo mide filas; aún no comprueba pedidos únicos ni duplicados.
SELECT COUNT(*) AS filas_pedidos
FROM orders_staging;

-- 4. Revisar nombres de columnas y ejemplos de valores.
SELECT *
FROM orders_staging
LIMIT 5;
