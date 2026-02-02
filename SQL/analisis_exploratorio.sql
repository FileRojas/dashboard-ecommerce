/* 
Proyecto: Analisis Ecommerce - SQL
Autor: Jose Rojas
Base de datos: ecommerce_portafolio
Periodo analizado: Enero 2025 - Diciembre 2025

Descripcion:
Este archivo contiene consultas SQL orientadas al analisis de negocio
para un ecommerce ficticio. Las queries buscan responder preguntas
reales de negocio relacionadas con ventas, rentabilidad, conversion
y devoluciones, utilizando datos simulados.

Herramientas:
- MySQL
- SQL (CTEs, agregaciones, joins)

*/

-- =====================================================
-- Query 1
-- Pregunta:
-- ¿Cuál fue la evolucion de las ventas netas y el margen
-- bruto por mes en 2025, considerando solo ordenes completed?
-- =====================================================

SELECT 
DATE_FORMAT(o.fecha_orden, '%Y-%m') AS mes,
SUM(i.cantidad * i.precio_unitario) AS ventas_netas,
SUM(i.cantidad * i.precio_unitario) - SUM(i.cantidad * i.costo_unitario) AS margen_bruto
FROM ordenes o
JOIN items_orden i 
	ON o.id_orden = i.id_orden
WHERE o.estado = 'completed'
  AND YEAR(o.fecha_orden) = 2025
GROUP BY DATE_FORMAT(o.fecha_orden, '%Y-%m')
ORDER BY mes;

-- =====================================================
-- Query 2
-- Pregunta:
-- ¿Cual fue el ticket promedio por mes en 2025
-- considerando solo ordenes completed?
-- =====================================================
    
WITH cte AS (
SELECT 
o.id_orden,
o.fecha_orden,
SUM(i.cantidad * i.precio_unitario) AS order_total
FROM ordenes o
JOIN items_orden i 
	ON o.id_orden = i.id_orden
WHERE o.estado = 'completed'
AND YEAR(o.fecha_orden) = 2025
GROUP BY o.id_orden, o.fecha_orden
)

SELECT 
DATE_FORMAT(fecha_orden, '%Y-%m') AS mes,
AVG(order_total) AS ticket_promedio
FROM cte
GROUP BY DATE_FORMAT(fecha_orden, '%Y-%m')
ORDER BY ticket_promedio DESC;

-- =====================================================
-- Query 3
-- Pregunta:
-- ¿Cuales fueron los 10 productos con mayor facturacion
-- total en 2025 considerando solo ordenes completed?
-- =====================================================

SELECT 
p.nombre_producto AS producto,
SUM(i.cantidad * i.precio_unitario) AS facturacion_total
FROM productos p
JOIN items_orden i
	ON p.id_producto = i.id_producto
JOIN ordenes o 
	ON i.id_orden = o.id_orden
WHERE YEAR(o.fecha_orden) = 2025
	AND o.estado = 'completed'
GROUP BY p.id_producto, p.nombre_producto
ORDER BY facturacion_total DESC 
LIMIT 10;

-- =====================================================
-- Query 4
-- Pregunta:
-- ¿Cual fue la conversion por mes en 2025
-- definida como ordenes completed / sesiones?
-- =====================================================

WITH ordenes_total AS (
SELECT 
DATE_FORMAT(fecha_orden, '%Y-%m') AS mes,
COUNT(*) AS total_ordenes
FROM ordenes o 
WHERE YEAR(o.fecha_orden) = 2025
	AND estado = 'completed'
GROUP BY DATE_FORMAT(o.fecha_orden, '%Y-%m')
),

sesiones_total AS (
SELECT DATE_FORMAT(fecha_sesion, '%Y-%m') AS mes, 
COUNT(*) AS total_sesiones
FROM sesiones
WHERE YEAR(fecha_sesion) = 2025
GROUP BY DATE_FORMAT(fecha_sesion, '%Y-%m')
)

SELECT
s.mes,
s.total_sesiones,
COALESCE(o.total_ordenes, 0) AS total_ordenes_completed,
ROUND(COALESCE(o.total_ordenes, 0) / NULLIF(s.total_sesiones, 0), 4) AS conversion
FROM sesiones_total s
LEFT JOIN ordenes_total o
ON o.mes = s.mes
ORDER BY s.mes;

-- =====================================================
-- Query 5
-- Pregunta:
-- ¿Cual fue la tasa de devolucion por mes en 2025?
-- Definicion: unidades devueltas / unidades vendidas
-- Considerar solo ordenes completed.
-- =====================================================


WITH ventas AS (
SELECT 
DATE_FORMAT(o.fecha_orden, '%Y-%m') AS mes,
SUM(i.cantidad) unidades_vendidas
FROM ordenes o 
JOIN items_orden i 
	ON o.id_orden = i.id_orden
WHERE o.estado = 'completed'
	AND YEAR(o.fecha_orden) = 2025
GROUP BY DATE_FORMAT(o.fecha_orden, '%Y-%m')
),

devolucion AS (
SELECT DATE_FORMAT(fecha_devolucion, '%Y-%m') AS mes,
SUM(cantidad_devuelta) unidades_devueltas
FROM devoluciones
WHERE YEAR(fecha_devolucion) = 2025
GROUP BY DATE_FORMAT(fecha_devolucion, '%Y-%m')
)

SELECT v.mes, 
v.unidades_vendidas, 
d.unidades_devueltas,
ROUND(COALESCE(d.unidades_devueltas, 0) / NULLIF(v.unidades_vendidas, 0), 4) AS tasa_devolucion
FROM ventas v
LEFT JOIN devolucion d 
	ON v.mes = d.mes
ORDER BY v.mes;

-- =====================================================
-- Query 6
-- Pregunta:
-- ¿Cuales son las 10 combinaciones (categoria, marca) con mayor margen bruto total en 2025?
-- Considerar solo ordenes completed.
-- =====================================================

SELECT p.categoria, 
p.marca, 
SUM(i.cantidad * i.precio_unitario) - SUM(i.cantidad * i.costo_unitario) AS margen_bruto
FROM productos p 
JOIN items_orden i 
	ON p.id_producto = i.id_producto
JOIN ordenes o 
	ON i.id_orden = o.id_orden
WHERE YEAR(o.fecha_orden) = 2025
	AND o.estado = 'completed'
GROUP BY p.categoria, p.marca
ORDER BY margen_bruto DESC
LIMIT 10;