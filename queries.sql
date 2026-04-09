--  1. CREACIÓN DE LAS TABLAS PASRA LA BASE DE DATOS

--  CREACION DE TABLAS

--  CLIENTES
CREATE TABLE clientes (
    dni TEXT PRIMARY KEY,
    nombre TEXT,
    direccion TEXT
);

--  SUCURSALES
CREATE TABLE sucursales (
    nombre TEXT PRIMARY KEY,
    ciudad TEXT
);

--  VENDEDORES
CREATE TABLE vendedores (
    id SERIAL PRIMARY KEY,
    nombre TEXT UNIQUE
);

--  ORDENES
-- (foreign keys para cliente, sucursal y vendedor)
CREATE TABLE ordenes (
    id_orden INT PRIMARY KEY,
    fecha DATE,
    dni_cliente TEXT,
    sucursal_nombre TEXT,
    vendedor_id INT,
    precio_total DECIMAL,

    FOREIGN KEY (dni_cliente) REFERENCES clientes(dni),
    FOREIGN KEY (sucursal_nombre) REFERENCES sucursales(nombre),
    FOREIGN KEY (vendedor_id) REFERENCES vendedores(id)
);

--  DETALLE ORDEN (1FN)
CREATE TABLE detalle_orden (
    id SERIAL PRIMARY KEY,
    id_orden INT,
    producto TEXT,

    FOREIGN KEY (id_orden) REFERENCES ordenes(id_orden)
);

--  2. MIGRACIÓN DE DATOS 

-- dirección más reciente por DNI
INSERT INTO clientes (dni, nombre, direccion)
SELECT DISTINCT ON (cliente_dni)
    cliente_dni,
    cliente_nombre,
    cliente_direccion
FROM ordenes_caoticas
ORDER BY cliente_dni, fecha DESC;


--  SUCURSALES
INSERT INTO sucursales (nombre, ciudad)
SELECT DISTINCT sucursal_nombre, sucursal_ciudad
FROM ordenes_caoticas;


--  VENDEDORES
INSERT INTO vendedores (nombre)
SELECT DISTINCT vendedor_nombre
FROM ordenes_caoticas;


--  ORDENES
INSERT INTO ordenes (id_orden, fecha, dni_cliente, sucursal_nombre, vendedor_id, precio_total)
SELECT 
    oc.id_orden,
    oc.fecha,
    oc.cliente_dni,
    oc.sucursal_nombre,
    v.id,
    oc.precio_total
FROM ordenes_caoticas oc
JOIN vendedores v ON oc.vendedor_nombre = v.nombre;


--  DETALLE_ORDEN (1FN )
INSERT INTO detalle_orden (id_orden, producto)
SELECT 
    id_orden,
    TRIM(producto)
FROM (
    SELECT 
        id_orden,
        unnest(string_to_array(items_comprados, ',')) AS producto
    FROM ordenes_caoticas
) AS sub;


--  3. VISTA FINAL (TEST DE INTEGRIDAD)
-- Creamos una vista que combine toda la información para validar que los datos migrados reflejan correctamente la información original

CREATE VIEW v_reporte_ventas AS
SELECT 
    o.id_orden,
    o.fecha,
    c.nombre AS cliente_nombre,
    c.dni AS cliente_dni,
    c.direccion AS cliente_direccion,
    STRING_AGG(d.producto, ', ') AS items_comprados,
    s.nombre AS sucursal_nombre,
    s.ciudad AS sucursal_ciudad,
    v.nombre AS vendedor_nombre,
    o.precio_total
FROM ordenes o
JOIN clientes c ON o.dni_cliente = c.dni
JOIN sucursales s ON o.sucursal_nombre = s.nombre
JOIN vendedores v ON o.vendedor_id = v.id
JOIN detalle_orden d ON o.id_orden = d.id_orden
GROUP BY 
    o.id_orden, o.fecha,
    c.nombre, c.dni, c.direccion,
    s.nombre, s.ciudad,
    v.nombre,
    o.precio_total;


--  VALIDACIÓN FINAL
-- Debería mostrar los mismos datos que la tabla original, pero con la estructura normalizada

SELECT * FROM v_reporte_ventas ORDER BY id_orden;