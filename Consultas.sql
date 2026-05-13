USE libreria;

-- Consulta 1
SELECT 
l.Titulo, l.ISBN, a.Primer_nombre, a.Segundo_nombre, a.Apellido_paterno, a.Apellido_materno, 
c.Nombre_categoria, l.Precio_venta, l.Existencia_disponible
FROM Libros AS l
JOIN Autor AS a ON l.id_Autor = a.id_Autor
JOIN Categoria AS c ON l.id_Categoria = c.id_Categoria;


-- Consulta 2
SELECT
v.Folio_venta, v.Fecha,c.Primer_nombre, c.Segundo_nombre, c.Apellido_paterno, c.Apellido_materno, c.Correo_electronico
FROM Ventas AS v JOIN Cliente AS c ON v.id_Cliente = c.id_Cliente;


-- Consulta 3
SELECT
dv.Folio_venta, l.Titulo, dv.Cantidad_comprada,dv.Precio_aplicado,
(dv.Cantidad_comprada * dv.Precio_aplicado) AS Subtotal
FROM Detalles_ventas AS dv
JOIN Libros AS l ON dv.ISBN = l.ISBN
WHERE dv.Folio_venta = 8;

-- Consulta 4
SELECT
v.Folio_venta, c.Primer_nombre, c.Segundo_nombre, c.Apellido_paterno, c.Apellido_materno, v.Fecha,
SUM(dv.Cantidad_comprada * dv.Precio_aplicado) AS Total_venta
FROM Ventas AS v
JOIN Cliente AS c ON v.id_Cliente = c.id_Cliente
JOIN Detalles_ventas AS dv ON v.Folio_venta = dv.Folio_venta
GROUP BY
v.Folio_venta, c.Primer_nombre, c.Segundo_nombre, c.Apellido_paterno, c.Apellido_materno, v.Fecha;

-- Consulta 5
SELECT
c.Primer_nombre, c.Segundo_nombre, c.Apellido_paterno, c.Apellido_materno,
COUNT(DISTINCT l.id_Categoria) AS Categorias_diferentes,
SUM(dv.Cantidad_comprada) AS Total_libros_adquiridos,
SUM(dv.Cantidad_comprada * dv.Precio_aplicado) AS Total_gastado
FROM Cliente AS c
JOIN Ventas AS v ON c.id_Cliente = v.id_Cliente
JOIN Detalles_ventas AS dv ON v.Folio_venta = dv.Folio_venta
JOIN Libros AS l ON dv.ISBN = l.ISBN
GROUP BY
c.id_Cliente, c.Primer_nombre, c.Segundo_nombre, c.Apellido_paterno, c.Apellido_materno
HAVING
COUNT(DISTINCT l.id_Categoria) > 1 
AND
SUM(dv.Cantidad_comprada * dv.Precio_aplicado) > 1000;