-- Motor utilizado: SQL Server (SSMS)
USE Ventas_Tech_DB;
GO


-- === CONSULTA 1: Resumen ejecutivo mensual ===
SELECT
    MONTH(fecha_venta)               AS mes,
    SUM(cantidad * precio_unitario)  AS total_facturado,
    COUNT(*)                         AS cantidad_pedidos,
    AVG(cantidad * precio_unitario)  AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);


-- === CONSULTA 2: Ranking de productos (Top 5) ===
SELECT TOP 5
    id_producto,
    SUM(cantidad)                    AS unidades_vendidas,
    SUM(cantidad * precio_unitario)  AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;


-- === CONSULTA 3: Clientes recurrentes ===
SELECT
    id_cliente,
   COUNT(*)  AS cantidad_pedidos,
   SUM(cantidad * precio_unitario)   AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;



-- === CONSULTA 4: Productos por encima/debajo del promedio ===
WITH totales AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario)  AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM totales) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM totales;


-- === HALLAZGOS ===
-- 1. El producto 1 concentra el 55,9% de la facturación total (3600 de 6444).
-- 2. El producto 2 vendió más unidades (13), pero quedó en el puesto 5 de 6 por facturación (364).
-- 3. Los 5 clientes hicieron 2 pedidos cada uno, es decir, todos son clientes recurrentes.