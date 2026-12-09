-- Norte Logística · Mis consultas SQL (SQLite · DB Browser for SQLite)

-- ============================================
-- Día 12 · 3 de diciembre de 2026
-- SELECT, WHERE, ORDER BY, GROUP BY y mi primera vista
-- ============================================

SELECT * FROM camiones;

SELECT id_camion, marca, modelo, anio_matriculacion
FROM camiones
ORDER BY  anio_matriculacion;

SELECT id_envio, id_cliente,id_camion, dias_retraso, tipo_envio
FROM envios
WHERE dias_retraso > 0 AND tipo_envio ='Refrigerado'
ORDER BY dias_retraso DESC;

SELECT id_camion, COUNT(*) AS retrasos_refrigerado
FROM envios
WHERE dias_retraso > 0 AND tipo_envio = 'Refrigerado'
GROUP BY id_camion
ORDER BY count(*) DESC;

CREATE VIEW retrasos_refrigerado_camion AS
SELECT id_camion, COUNT(*) AS retrasos_refrigerado
FROM envios
WHERE dias_retraso > 0 AND tipo_envio = 'Refrigerado'
GROUP BY id_camion;

SELECT * FROM retrasos_refrigerado_camion;

-- ============================================
-- Día 13 · 9 de diciembre de 2026
-- SUM, AVG, ROUND, fechas, JOIN, LEFT JOIN y HAVING
-- ============================================

SELECT SUM(importe_facturado) AS total_facturado
FROM envios;

SELECT tipo_envio, SUM(importe_facturado) AS suma_facturado
FROM envios
GROUP BY tipo_envio
ORDER BY suma_facturado DESC;

SELECT SUM(importe_facturado) AS refrigerado_antes_mayo
FROM envios
WHERE tipo_envio = 'Refrigerado' AND fecha_salida < '2026-05-01';

SELECT SUM(importe_facturado) AS refrigerado_despues_mayo
FROM envios
WHERE tipo_envio = 'Refrigerado' AND fecha_salida > '2026-05-01';

SELECT envios.id_envio,clientes.empresa
FROM envios
JOIN clientes ON envios.id_cliente = clientes.id_cliente
LIMIT 10;

SELECT clientes.empresa,SUM(envios.importe_facturado) AS mas_facturan
FROM envios
JOIN clientes ON envios.id_cliente = clientes.id_cliente
GROUP BY clientes.empresa
ORDER BY mas_facturan DESC
LIMIT 5;

SELECT envios.id_envio, envios.id_cliente, clientes.empresa
FROM envios
LEFT JOIN clientes ON envios.id_cliente = clientes.id_cliente
WHERE clientes.empresa IS NULL;

SELECT envios.id_camion, camiones.marca, camiones.anio_matriculacion, ROUND(AVG(envios.dias_retraso),2) AS media_retraso
FROM envios
JOIN camiones ON envios.id_camion = camiones.id_camion
GROUP BY envios.id_camion
ORDER BY media_retraso DESC;

SELECT id_camion, COUNT(*) AS num_envios
FROM envios
GROUP BY id_camion
HAVING COUNT(*) >50
ORDER BY num_envios DESC;

SELECT clientes.empresa,envios.tipo_envio, envios.id_camion, COUNT(*) AS num_retrasos
FROM envios
JOIN clientes ON envios.id_cliente = clientes.id_cliente
WHERE dias_retraso > 0
GROUP BY clientes.empresa, envios.tipo_envio, envios.id_camion
ORDER BY clientes.empresa;
