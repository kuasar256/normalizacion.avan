-- base de datos: caotica mini market
-- SQL para crear tablas normalizadas a partir de la tabla caótica "ordenes_caoticas"
-- paso1. Creamos la tabla (Caótica Mini Market)
CREATE TABLE ordenes_caoticas (
    id_orden INT,
    fecha DATE,
    cliente_nombre TEXT,
    cliente_dni TEXT,
    cliente_direccion TEXT,
    items_comprados TEXT,
    sucursal_nombre TEXT,
    sucursal_ciudad TEXT,
    vendedor_nombre TEXT,
    precio_total DECIMAL
);

-- paso 2. Insertamos datos
-- (Estos datos son inventados para el ejemplo, pero reflejan la estructura caótica original)

INSERT INTO ordenes_caoticas VALUES 
(1, '2023-10-01', 'Juan Perez', '12345', 'Calle Falsa 123', 'Arroz, Leche', 'Sucursal Norte', 'Santa Cruz', 'Carlos Gomez', 50.00),
(2, '2023-10-01', 'Ana Lopez', '67890', 'Av. Bush 456', 'Pan, Cafe', 'Sucursal Norte', 'Santa Cruz', 'Carlos Gomez', 30.00),
(3, '2023-10-02', 'Juan Perez', '12345', 'Calle Falsa 123', 'Soda', 'Sucursal Sur', 'La Paz', 'Maria Rojas', 10.00),
(4, '2023-10-02', 'Ricardo Sosa', '11223', 'Calle Aroma 78', 'Leche, Galletas', 'Sucursal Norte', 'Santa Cruz', 'Carlos Gomez', 25.50),
(5, '2023-10-03', 'Juan Perez', '12345', 'Calle Falsa 123', 'Aceite', 'Sucursal Norte', 'Santa Cruz', 'Carlos Gomez', 15.00),
(6, '2023-10-03', 'Ana Lopez', '67890', 'Av. Bush 456', 'Fideos, Salsa', 'Sucursal Sur', 'La Paz', 'Maria Rojas', 22.00),
(7, '2023-10-04', 'Marta Quiroga', '44556', 'Calle Mexico 10', 'Manzanas, Peras', 'Sucursal Este', 'Cochabamba', 'Jose Mamani', 18.00),
(8, '2023-10-04', 'Ricardo Sosa', '11223', 'Calle Aroma 78', 'Detergente', 'Sucursal Este', 'Cochabamba', 'Jose Mamani', 40.00),
(9, '2023-10-05', 'Juan Perez', '12345', 'Calle Nueva 999', 'Papel Higienico', 'Sucursal Norte', 'Santa Cruz', 'Carlos Gomez', 12.00), -- ¡CAMBIO DE DIRECCIÓN!
(10, '2023-10-05', 'Marta Quiroga', '44556', 'Calle Mexico 10', 'Carne de Res', 'Sucursal Sur', 'La Paz', 'Maria Rojas', 60.00),
(11, '2023-10-06', 'Ana Lopez', '67890', 'Av. Bush 456', 'Shampoo', 'Sucursal Norte', 'Santa Cruz', 'Carlos Gomez', 35.00),
(12, '2023-10-06', 'Carlos Ruiz', '99887', 'Calle Lanza 5', 'Pilas, Linterna', 'Sucursal Este', 'Cochabamba', 'Jose Mamani', 100.00),
(13, '2023-10-07', 'Ricardo Sosa', '11223', 'Calle Aroma 78', 'Yogurt', 'Sucursal Norte', 'Santa Cruz', 'Carlos Gomez', 8.50),
(14, '2023-10-07', 'Marta Quiroga', '44556', 'Calle Mexico 10', 'Jugo de Naranja', 'Sucursal Este', 'Cochabamba', 'Jose Mamani', 14.00),
(15, '2023-10-08', 'Juan Perez', '12345', 'Calle Nueva 999', 'Pan, Mantequilla', 'Sucursal Sur', 'La Paz', 'Maria Rojas', 20.00);