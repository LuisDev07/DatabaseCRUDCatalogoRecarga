create database CatalogoRecargas



Use CatalogoRecargas


CREATE TABLE Recargas (
    ID_Recarga INT PRIMARY KEY IDENTITY(1,1),
    Descripcion VARCHAR(100) NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    estadoRecarga VARCHAR(10) NOT NULL DEFAULT 'Activo'
);

CREATE PROCEDURE InsertarRecarga
    @Descripcion VARCHAR(100),
    @Monto DECIMAL(10,2),
    @EstadoRecarga VARCHAR(10) = 'Activo'  -- valor por defecto
AS
BEGIN
    INSERT INTO Recargas (Descripcion, monto, estadoRecarga)
    VALUES (@Descripcion, @Monto, @EstadoRecarga);
END;

EXEC InsertarRecarga 
    @Descripcion = 'Recarga mensual',
    @Monto = 50.00;


INSERT INTO Recargas (Descripcion,monto)   values('Recarga de 10gb',59.10)

select  * from Recargas


