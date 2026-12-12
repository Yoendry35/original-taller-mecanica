CREATE DATABASE TallerMecanicoDB;
GO
USE TallerMecanicoDB;
GO


CREATE TABLE Usuarios (
    IdUsuario INT PRIMARY KEY IDENTITY(1,1),
    Usuario VARCHAR(50) NOT NULL UNIQUE,
    Clave VARCHAR(100) NOT NULL,
    Rol VARCHAR(30) NOT NULL
);

CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100) NOT NULL,
    Telefono VARCHAR(20) NOT NULL,
    Documento VARCHAR(25) NOT NULL
);

-- 3. Tabla de Vehículos (Unifica Autos y Golf Karts mediante discriminador)
CREATE TABLE Vehiculos (
    IdVehiculo INT PRIMARY KEY IDENTITY(1,1),
    IdCliente INT NOT NULL,
    Categoria VARCHAR(30) NOT NULL, -- 
    Marca VARCHAR(50) NOT NULL,
    Modelo VARCHAR(50) NOT NULL,
    PlacaOSerie VARCHAR(30) NOT NULL,
  
    TipoCombustible VARCHAR(20) NULL, -- 
    VoltajeBateria INT NULL,          
    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente)
);


CREATE TABLE Servicios (
    IdServicio INT PRIMARY KEY IDENTITY(1,1),
    NombreServicio VARCHAR(100) NOT NULL,
    CostoBase DECIMAL(10,2) NOT NULL
);


CREATE TABLE OrdenesTrabajo (
    IdOrden INT PRIMARY KEY IDENTITY(1,1),
    IdVehiculo INT NOT NULL,
    IdServicio INT NOT NULL,
    FechaIngreso DATE NOT NULL DEFAULT GETDATE(),
    Diagnostico VARCHAR(250) NOT NULL,
    CostoTotal DECIMAL(10,2) NOT NULL,
    Estado VARCHAR(30) NOT NULL, -- 'En Proceso', 'Completado'
    FOREIGN KEY (IdVehiculo) REFERENCES Vehiculos(IdVehiculo),
    FOREIGN KEY (IdServicio) REFERENCES Servicios(IdServicio)
);


INSERT INTO Usuarios (Usuario, Clave, Rol) VALUES ('admin', '1234', 'Administrador');

SELECT * FROM Clientes;

