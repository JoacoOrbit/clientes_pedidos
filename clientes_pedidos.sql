INSERT INTO clientes(nombre, direccion, telefono) 
VALUES	('Armando Diaz', 'San Ernesto 230', 94835728),
		('Ramiro Perez', 'Cruz Cerrada 203', 58396028),
		('Jose Prieto', 'Altura Tremenda 405', 25976843),
		('Arturo Prat', 'Buen Barrio 12', 48650932),
		('Jasmin Flores', 'Gran Cerro 706', 49567344);
        
INSERT INTO pedidos(clientes_id, fecha, total)
VALUES 	(4,NOW(),40000),
		(4,NOW(),50000),
		(1,NOW(),12000),
		(3,NOW(),8000),
		(2,NOW(),26000),
		(4,NOW(),200000),
		(5,NOW(),3000),
		(1,NOW(),15000),
		(3,NOW(),3000),
		(4,NOW(),80000);
        
SELECT * 
FROM clientes JOIN pedidos
ON clientes.id = pedidos.clientes_id;

SELECT *
FROM clientes JOIN pedidos
ON pedidos.clientes_id = clientes.id
WHERE clientes_id = 4;

SELECT clientes.nombre, SUM(total) AS total_por_cliente
FROM clientes JOIN pedidos
	ON clientes.id = pedidos.clientes_id
GROUP BY clientes.id;

DELETE FROM pedidos
WHERE clientes_id = 1;
DELETE FROM clientes
WHERE id = 1;

SELECT c.nombre, COUNT(p.id) AS cantidad_pedidos_por_cliente
FROM clientes c JOIN pedidos p
	ON c.id = p.clientes_id
GROUP BY c.id
ORDER BY cantidad_pedidos_por_cliente DESC
LIMIT 3;