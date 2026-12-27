USE restaurante;

SELECT c.nombre AS categoria, p.nombre AS producto, p.precio
FROM productos p
JOIN categorias c ON p.id_categoria = c.id_categoria
WHERE p.disponible = TRUE
ORDER BY c.id_categoria, p.precio;

SELECT p.nombre, p.precio
FROM productos p
JOIN categorias c ON p.id_categoria = c.id_categoria
WHERE c.nombre = 'Cocteles';

SELECT pe.id_pedido, m.numero AS mesa, CONCAT(e.nombre, ' ', e.apellido) AS atendido_por, pe.fecha, pe.estado
FROM pedidos pe
JOIN mesas m ON pe.id_mesa = m.id_mesa
JOIN empleados e ON pe.id_empleado = e.id_empleado
ORDER BY pe.fecha;

SELECT p.nombre, d.cantidad, d.precio_unitario, d.cantidad * d.precio_unitario AS importe
FROM detalle_pedidos d
JOIN productos p ON d.id_producto = p.id_producto
WHERE d.id_pedido = 1;

SELECT pe.id_pedido, SUM(d.cantidad * d.precio_unitario) AS total
FROM pedidos pe
JOIN detalle_pedidos d ON pe.id_pedido = d.id_pedido
WHERE pe.estado = 'pagado'
GROUP BY pe.id_pedido;

SELECT p.nombre, SUM(d.cantidad) AS vendidos
FROM detalle_pedidos d
JOIN productos p ON d.id_producto = p.id_producto
JOIN pedidos pe ON d.id_pedido = pe.id_pedido
WHERE pe.estado = 'pagado'
GROUP BY p.id_producto, p.nombre
ORDER BY vendidos DESC, p.nombre
LIMIT 5;

SELECT c.nombre AS categoria, SUM(d.cantidad * d.precio_unitario) AS total_vendido
FROM detalle_pedidos d
JOIN productos p ON d.id_producto = p.id_producto
JOIN categorias c ON p.id_categoria = c.id_categoria
JOIN pedidos pe ON d.id_pedido = pe.id_pedido
WHERE pe.estado = 'pagado'
GROUP BY c.id_categoria, c.nombre
ORDER BY total_vendido DESC;
