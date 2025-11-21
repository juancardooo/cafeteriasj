-- Proyecto Cafetería SJ - Base de Datos Completa
CREATE DATABASE IF NOT EXISTS cafeteria_sj;
USE cafeteria_sj;

-- Tabla Categoria
CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion VARCHAR(150)
);

-- Tabla Producto
CREATE TABLE Producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

-- Tabla Cliente
CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(150)
);

-- Tabla Pedido
CREATE TABLE Pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

-- Tabla Detalles_Pedido
CREATE TABLE Detalles_Pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

-- Insertar datos Categoria
INSERT INTO Categoria (nombre, descripcion) VALUES
('Café', 'Bebidas calientes'),
('Postres', 'Dulces y repostería'),
('Bebidas Frías', 'Bebidas heladas'),
('Sandwiches', 'Comidas rápidas'),
('Snacks', 'Empaques y botanas');

-- Insertar datos Producto
INSERT INTO Producto (nombre, precio, id_categoria) VALUES
('Capuchino', 5500, 1),
('Latte', 5000, 1),
('Moca', 6000, 1),
('Pastel de Chocolate', 8000, 2),
('Galleta de Avena', 2500, 2),
('Frappe Vainilla', 7500, 3),
('Frappe Café', 7800, 3),
('Sandwich de Pollo', 9500, 4),
('Sandwich Vegetariano', 9000, 4),
('Papas Fritas', 2000, 5);

-- Insertar datos Cliente
INSERT INTO Cliente (nombre, telefono, direccion) VALUES
('Juan Pérez', '3001112222', 'Calle 1'),
('María López', '3003334444', 'Calle 2'),
('Carlos Gómez', '3005556666', 'Calle 3'),
('Ana Torres', '3007778888', 'Calle 4'),
('Laura Sánchez', '3009990000', 'Calle 5');

-- Insertar datos Pedido
INSERT INTO Pedido (id_cliente, fecha, total) VALUES
(1, '2025-01-10', 10500),
(2, '2025-01-11', 8000),
(3, '2025-01-12', 15000),
(4, '2025-01-13', 9000),
(5, '2025-01-14', 14000);

-- Insertar datos Detalles_Pedido
INSERT INTO Detalles_Pedido (id_pedido, id_producto, cantidad, subtotal) VALUES
(1, 1, 1, 5500),
(1, 5, 2, 5000),
(2, 4, 1, 8000),
(3, 7, 1, 7800),
(3, 8, 1, 9500),
(4, 2, 1, 5000),
(4, 10, 2, 4000),
(5, 3, 1, 6000),
(5, 6, 1, 7500);

-- Índices
CREATE INDEX idx_producto_categoria ON Producto(id_categoria);
CREATE INDEX idx_pedido_cliente ON Pedido(id_cliente);
CREATE INDEX idx_detalle_producto ON Detalles_Pedido(id_producto);
CREATE INDEX idx_detalle_pedido ON Detalles_Pedido(id_pedido);

