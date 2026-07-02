CREATE DATABASE SistemaEquiposDB;
USE SistemaEquiposDB;


CREATE TABLE Departamentos (
    IdDepartamento INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Ubicacion VARCHAR(100) NOT NULL
);

CREATE TABLE Equipos (
    IdEquipo INT AUTO_INCREMENT PRIMARY KEY,
    NombreEquipo VARCHAR(100) NOT NULL,
    Marca VARCHAR(50) NOT NULL,
    Modelo VARCHAR(50) NOT NULL,
    Serie VARCHAR(100) NOT NULL UNIQUE,
    Estado ENUM('Disponible','En Uso','Mantenimiento','Dañado') NOT NULL,
    IdDepartamento INT NOT NULL,
    CONSTRAINT FK_Equipos_Departamentos
        FOREIGN KEY (IdDepartamento)
        REFERENCES Departamentos(IdDepartamento)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE Mantenimientos (
    IdMantenimiento INT AUTO_INCREMENT PRIMARY KEY,
    IdEquipo INT NOT NULL,
    Fecha DATE NOT NULL,
    Tipo VARCHAR(50) NOT NULL,
    Descripcion VARCHAR(250),
    Tecnico VARCHAR(100) NOT NULL,
    CONSTRAINT FK_Mantenimientos_Equipos
        FOREIGN KEY (IdEquipo)
        REFERENCES Equipos(IdEquipo)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

INSERT INTO Departamentos (Nombre, Ubicacion) VALUES
('Administración','Piso 1'),
('Contabilidad','Piso 2'),
('Recursos Humanos','Piso 3'),
('Sistemas','Piso 4'),
('Gerencia','Piso 5');

INSERT INTO Equipos
(NombreEquipo, Marca, Modelo, Serie, Estado, IdDepartamento)
VALUES
('PC-ADM-01','Dell','OptiPlex 7090','DL10001','Disponible',1),
('PC-ADM-02','HP','EliteDesk 800','HP10002','En Uso',1),
('PC-CON-01','Lenovo','ThinkCentre M70','LN10003','Disponible',2),
('Laptop-CON-01','Acer','Aspire 5','AC10004','Mantenimiento',2),
('Laptop-RRHH-01','Lenovo','ThinkPad E15','LN10005','En Uso',3),
('PC-RRHH-02','Dell','OptiPlex 5080','DL10006','Disponible',3),
('Servidor-01','Dell','PowerEdge T40','SV10007','En Uso',4),
('Laptop-SIS-01','HP','ProBook 450','HP10008','Disponible',4),
('PC-GER-01','Asus','ExpertCenter','AS10009','Disponible',5),
('Laptop-GER-02','Lenovo','IdeaPad 5','LN10010','Dañado',5);

INSERT INTO Mantenimientos
(IdEquipo, Fecha, Tipo, Descripcion, Tecnico)
VALUES
(1,'2026-06-10','Preventivo','Limpieza interna del equipo','Juan Pérez'),
(2,'2026-06-12','Correctivo','Cambio de fuente de poder','Carlos López'),
(4,'2026-06-15','Preventivo','Actualización de software','Ana Torres'),
(5,'2026-06-18','Correctivo','Cambio de teclado','Luis Ramírez'),
(7,'2026-06-20','Preventivo','Respaldo y limpieza del servidor','Miguel Herrera'),
(8,'2026-06-22','Correctivo','Cambio de memoria RAM','Sofía Castillo'),
(10,'2026-06-25','Correctivo','Reemplazo de pantalla','Pedro Gómez');

SELECT
    e.IdEquipo,
    e.NombreEquipo,
    e.Marca,
    e.Modelo,
    e.Serie,
    e.Estado,
    d.Nombre AS Departamento,
    d.Ubicacion
FROM Equipos e
INNER JOIN Departamentos d
ON e.IdDepartamento = d.IdDepartamento
ORDER BY d.Nombre, e.NombreEquipo;