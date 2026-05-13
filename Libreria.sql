CREATE DATABASE libreria;
USE libreria;


-- Tabla cliente
CREATE TABLE Cliente (
    id_Cliente INT PRIMARY KEY AUTO_INCREMENT,
    Primer_nombre VARCHAR(50) NOT NULL,
    Segundo_nombre VARCHAR(50) NULL,
    Apellido_paterno VARCHAR(50) NOT NULL,
    Apellido_materno VARCHAR(50) NOT NULL,
    Correo_electronico VARCHAR(50) NOT NULL UNIQUE);

-- Tabla telefonos
CREATE TABLE Telefonos (
    id_Telefonos INT PRIMARY KEY AUTO_INCREMENT,
    id_Cliente INT NOT NULL,
    Tipo_telefono VARCHAR(30) NOT NULL,
    Numero VARCHAR(25) NOT NULL,

    CONSTRAINT fk_telefonos_cliente
        FOREIGN KEY (id_Cliente)
        REFERENCES Cliente(id_Cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE);

-- Tabla autor
CREATE TABLE Autor (
    id_Autor INT PRIMARY KEY AUTO_INCREMENT,
    Primer_nombre VARCHAR(50) NOT NULL,
    Segundo_nombre VARCHAR(50) NULL,
    Apellido_paterno VARCHAR(50) NOT NULL,
    Apellido_materno VARCHAR(50) NOT NULL,
    Nacionalidad VARCHAR(50) NOT NULL);

-- Tabla categoria
CREATE TABLE Categoria (
    id_Categoria INT PRIMARY KEY AUTO_INCREMENT,
    Nombre_categoria VARCHAR(50) NOT NULL,
    Descripcion TEXT);

-- Tabla libros
CREATE TABLE Libros (
    ISBN VARCHAR(50) PRIMARY KEY,
    id_Autor INT NOT NULL,
    id_Categoria INT NOT NULL,
    Titulo VARCHAR(70) NOT NULL,
    Existencia_disponible INT NOT NULL,
    Precio_venta DECIMAL(10,2) NOT NULL,
    Anio_publicacion INT NOT NULL,

    CONSTRAINT fk_libros_autor
        FOREIGN KEY (id_Autor)
        REFERENCES Autor(id_Autor)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_libros_categoria
        FOREIGN KEY (id_Categoria)
        REFERENCES Categoria(id_Categoria)
        ON DELETE CASCADE
        ON UPDATE CASCADE);

-- Tabla ventas
CREATE TABLE Ventas (
    Folio_venta INT PRIMARY KEY AUTO_INCREMENT,
    id_Cliente INT NOT NULL,
    Fecha DATE NOT NULL,

    CONSTRAINT fk_ventas_cliente
        FOREIGN KEY (id_Cliente)
        REFERENCES Cliente(id_Cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE);

-- Tabla Detalles_ventas
CREATE TABLE Detalles_ventas (
    id_Detalles_ventas INT PRIMARY KEY AUTO_INCREMENT,
    Folio_venta INT NOT NULL,
    ISBN VARCHAR(50) NOT NULL,
    Cantidad_comprada INT NOT NULL,
    Precio_aplicado DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_detalles_ventas
        FOREIGN KEY (Folio_venta)
        REFERENCES Ventas(Folio_venta)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_detalles_libros
        FOREIGN KEY (ISBN)
        REFERENCES Libros(ISBN)
        ON DELETE CASCADE
        ON UPDATE CASCADE);


-- Datos en cliente
INSERT INTO Cliente (Primer_nombre, Segundo_nombre, Apellido_paterno, Apellido_materno, Correo_electronico)
VALUES
('Juan', NULL, 'Perez', 'Lopez', 'juan.perez@gmail.com'),
('Maria', 'Fernanda', 'Gomez', 'Ruiz', 'mariafernanda@gmail.com'),
('Luis', NULL, 'Martinez', 'Sanchez', 'luismartinez@gmail.com'),
('Ana', 'Sofia', 'Torres', 'Hernandez', 'anasofia@gmail.com'),
('Carlos', NULL, 'Ramirez', 'Diaz', 'carlosramirez@gmail.com'),
('Daniela', 'Guadalupe', 'Mendoza', 'Castro', 'daniela@gmail.com'),
('Pedro', NULL, 'Vazquez', 'Morales', 'pedrov@gmail.com'),
('Fernanda', NULL, 'Jimenez', 'Ortiz', 'fernanda@gmail.com'),
('Miguel', 'Angel', 'Silva', 'Flores', 'miguelangel@gmail.com'),
('Laura', NULL, 'Navarro', 'Rojas', 'laura@gmail.com'),
('Ricardo', NULL, 'Herrera', 'Cruz', 'ricardo@gmail.com'),
('Patricia', 'Elena', 'Aguilar', 'Reyes', 'patricia@gmail.com'),
('Jose', NULL, 'Moreno', 'Gutierrez', 'jose@gmail.com'),
('Valeria', NULL, 'Salazar', 'Nunez', 'valeria@gmail.com'),
('Diego', 'Alejandro', 'Campos', 'Vega', 'diego@gmail.com');

-- Datos en telefonos 
INSERT INTO Telefonos (id_Cliente, Tipo_telefono, Numero)
VALUES
(1, 'Celular', '5511111111'),
(1, 'Casa', '5550001111'),
(2, 'Celular', '5522222222'),
(3, 'Trabajo', '5533333333'),
(3, 'Celular', '5533330000'),
(4, 'Celular', '5544444444'),
(5, 'Casa', '5555555555'),
(6, 'Celular', '5566666666'),
(6, 'Trabajo', '5566660000'),
(7, 'Celular', '5577777777'),
(8, 'Casa', '5588888888'),
(9, 'Celular', '5599999999'),
(10, 'Trabajo', '5510101010'),
(11, 'Celular', '5520202020'),
(12, 'Casa', '5530303030'),
(12, 'Celular', '5530300000'),
(13, 'Celular', '5540404040'),
(14, 'Trabajo', '5550505050'),
(15, 'Celular', '5560606060');

-- Datos en autor
INSERT INTO Autor (Primer_nombre, Segundo_nombre, Apellido_paterno, Apellido_materno, Nacionalidad)
VALUES
('Gabriel', NULL, 'Garcia', 'Marquez', 'Colombiana'),
('Julio', NULL, 'Verne', 'Lopez', 'Francesa'),
('Stephen', NULL, 'King', 'Walker', 'Estadounidense'),
('Isabel', NULL, 'Allende', 'Llona', 'Chilena'),
('Jorge', 'Luis', 'Borges', 'Acevedo', 'Argentina');

-- Datos en categoria
INSERT INTO Categoria (Nombre_categoria, Descripcion)
VALUES
('Novela', 'Libros narrativos de ficcion'),
('Ciencia', 'Libros relacionados con la ciencia'),
('Tecnologia', 'Libros sobre tecnologia e informatica'),
('Historia', 'Libros historicos'),
('Infantil', 'Libros para ninos');

-- Datos en libros
INSERT INTO Libros (ISBN, id_Autor, id_Categoria, Titulo, Existencia_disponible, Precio_venta, Anio_publicacion)
VALUES
('978000000001', 1, 1, 'Cien anos de soledad', 20, 350.00, 1967),
('978000000002', 2, 2, 'Viaje al centro de la tierra', 15, 280.00, 1864),
('978000000003', 3, 1, 'It', 10, 420.00, 1986),
('978000000004', 4, 4, 'La casa de los espiritus', 12, 300.00, 1982),
('978000000005', 5, 1, 'Ficciones', 18, 260.00, 1944);

-- Datos en ventas
INSERT INTO Ventas (id_Cliente, Fecha)
VALUES
(1, '2026-05-01'),
(2, '2026-05-01'),
(1, '2026-05-02'),
(3, '2026-05-03'),
(4, '2026-05-03'),
(5, '2026-05-04'),
(6, '2026-05-04'),
(2, '2026-05-05'),
(7, '2026-05-06'),
(1, '2026-05-07');

-- Datos en detalles_ventas
INSERT INTO Detalles_ventas (Folio_venta, ISBN, Cantidad_comprada, Precio_aplicado)
VALUES
(1, '978000000001', 1, 350.00),
(1, '978000000002', 2, 280.00),
(2, '978000000003', 1, 420.00),
(3, '978000000005', 1, 260.00),
(3, '978000000001', 1, 350.00),
(4, '978000000004', 2, 300.00),
(5, '978000000002', 1, 280.00),
(6, '978000000003', 1, 420.00),
(7, '978000000001', 3, 350.00),
(8, '978000000005', 2, 260.00),
(9, '978000000004', 1, 300.00),
(10, '978000000002', 1, 280.00),
(10, '978000000003', 1, 420.00);