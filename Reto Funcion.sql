CREATE DATABASE tienda_virtual;
USE tienda_virtual;

CREATE TABLE productos (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(200),
    precio DECIMAL(10,2)
);

INSERT INTO productos (nombre, precio) VALUES
('televisor', 10000.00),
('pc', 150000.00),
('nevera', 200000.00),
('Altavoz', 80000),
('Camara', 120000);

DELIMITER $$
CREATE PROCEDURE venderProducto(IN id_producto_vendido INT, INOUT beneficio_acumulado DECIMAL(10,2)) 
BEGIN
    DECLARE precio DECIMAL(10,2);
    SELECT precio INTO precio FROM productos WHERE id = id_producto_vendido;
    SET beneficio_acumulado = beneficio_acumulado + precio;
END $$
DELIMITER ;

SET @beneficioTotal = 0.00;
CALL venderProducto(1, @beneficioTotal);
CALL venderProducto(3, @beneficioTotal);

SELECT @beneficioTotal AS beneficio_total;
