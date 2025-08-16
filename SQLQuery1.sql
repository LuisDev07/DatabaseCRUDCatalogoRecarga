

-- Crear la base de datos
CREATE DATABASE CRUDcatalogoRecargas;
USE CRUDcatalogoRecargas;

-- Crear la tabla Recargas
CREATE TABLE Recargas (
    ID_Recarga INT PRIMARY KEY IDENTITY(1,1),
    Descripcion VARCHAR(100) NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    estadoRecarga VARCHAR(10) NOT NULL DEFAULT 'Activo'
);

-- Insertar recargas de ejemplo directamente
INSERT INTO Recargas (Descripcion, monto) VALUES
('Recarga de 10GB', 59.10),
('Recarga de 20GB', 99.50),
('Recarga de 5GB', 30.00),
('Recarga mensual', 50.00),
('Recarga semanal', 15.00);

-- Crear procedimiento almacenado para insertar recargas
CREATE PROCEDURE InsertarRecarga
    @Descripcion VARCHAR(100),
    @Monto DECIMAL(10,2),
    @EstadoRecarga VARCHAR(10) = 'Activo'  -- valor por defecto
AS
BEGIN
    INSERT INTO Recargas (Descripcion, monto, estadoRecarga)
    VALUES (@Descripcion, @Monto, @EstadoRecarga);
END;

-- Ejecutar procedimiento para agregar otra recarga
EXEC InsertarRecarga
    @Descripcion = 'Recarga especial 50Q',
    @Monto = 50.00;

-- Mostrar todas las recargas
SELECT * FROM Recargas;
















INSERT INTO Recargas (Descripcion, monto, estadoRecarga) VALUES
('Recarga Básica 10Q', 10.00, 'Activo'),
('Recarga Básica 20Q', 20.00, 'Activo'),
('Recarga Básica 30Q', 30.00, 'Activo'),
('Recarga Extra 15Q', 15.00, 'Activo'),
('Recarga Extra 25Q', 25.00, 'Activo'),
('Recarga Extra 35Q', 35.00, 'Activo'),
('Recarga Premium 50Q', 50.00, 'Activo'),
('Recarga Premium 75Q', 75.00, 'Activo'),
('Recarga Premium 100Q', 100.00, 'Activo'),
('Recarga Especial 12Q', 12.00, 'Activo'),
('Recarga Especial 22Q', 22.00, 'Activo'),
('Recarga Especial 32Q', 32.00, 'Activo'),
('Recarga Flash 5Q', 5.00, 'Activo'),
('Recarga Flash 10Q', 10.00, 'Activo'),
('Recarga Flash 20Q', 20.00, 'Activo'),
('Recarga Mega 60Q', 60.00, 'Activo'),
('Recarga Mega 80Q', 80.00, 'Activo'),
('Recarga Mega 120Q', 120.00, 'Activo'),
('Recarga Ultra 150Q', 150.00, 'Activo'),
('Recarga Ultra 200Q', 200.00, 'Activo');
