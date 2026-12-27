USE restaurante;

INSERT INTO categorias (nombre) VALUES
('Entradas'),
('Platos fuertes'),
('Tragos'),
('Cocteles'),
('Vinos');

INSERT INTO productos (id_categoria, nombre, precio) VALUES
(1, 'Croquetas de pollo', 295.00),
(1, 'Tostones con queso frito', 275.00),
(1, 'Ceviche de camarones', 520.00),
(1, 'Bolitas de yuca', 250.00),
(2, 'Mofongo de chicharrón', 595.00),
(2, 'Churrasco con papas fritas', 1150.00),
(2, 'Chillo frito con tostones', 980.00),
(2, 'Pechuga a la plancha con arroz', 650.00),
(2, 'Pasta Alfredo con camarones', 790.00),
(3, 'Ron añejo', 275.00),
(3, 'Whisky 12 años', 450.00),
(3, 'Vodka', 300.00),
(3, 'Tequila', 325.00),
(4, 'Mojito', 375.00),
(4, 'Piña colada', 395.00),
(4, 'Margarita', 400.00),
(4, 'Cuba libre', 325.00),
(5, 'Copa de tinto Cabernet Sauvignon', 350.00),
(5, 'Copa de blanco Chardonnay', 350.00),
(5, 'Botella de tinto Malbec', 1850.00);

INSERT INTO mesas (numero, capacidad) VALUES
(1, 2),
(2, 2),
(3, 4),
(4, 4),
(5, 6),
(6, 8);

INSERT INTO empleados (nombre, apellido, puesto) VALUES
('Carlos', 'Peña', 'Mesero'),
('Yudelka', 'Santos', 'Mesera'),
('Miguel', 'Rosario', 'Mesero'),
('Ana', 'Polanco', 'Cajera');

INSERT INTO pedidos (id_mesa, id_empleado, fecha, estado) VALUES
(3, 1, '2026-12-18 19:15:00', 'pagado'),
(1, 2, '2026-12-18 20:05:00', 'pagado'),
(5, 1, '2026-12-19 20:40:00', 'pagado'),
(2, 3, '2026-12-19 21:10:00', 'cancelado'),
(4, 2, '2026-12-20 13:30:00', 'pagado'),
(6, 3, '2026-12-20 14:20:00', 'abierto');

INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 295.00),
(1, 5, 2, 595.00),
(1, 14, 2, 375.00),
(2, 9, 1, 790.00),
(2, 8, 1, 650.00),
(2, 19, 2, 350.00),
(3, 3, 2, 520.00),
(3, 6, 3, 1150.00),
(3, 7, 1, 980.00),
(3, 20, 1, 1850.00),
(3, 11, 2, 450.00),
(4, 14, 2, 375.00),
(5, 2, 1, 275.00),
(5, 5, 1, 595.00),
(5, 7, 2, 980.00),
(5, 15, 3, 395.00),
(6, 4, 2, 250.00),
(6, 6, 2, 1150.00),
(6, 10, 4, 275.00);
