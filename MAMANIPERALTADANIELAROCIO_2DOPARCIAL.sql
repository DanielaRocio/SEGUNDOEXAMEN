-- CREAR BASE DE DATOS

CREATE DATABASE UniversidadDB;
GO

USE UniversidadDB;
GO

-- TABLA USUARIO

CREATE TABLE usuario
(
    id_usuario INT IDENTITY(1,1) PRIMARY KEY,
    usuario VARCHAR(30) NOT NULL,
    password VARCHAR(30) NOT NULL
);
GO

-- TABLA CARRERA

CREATE TABLE carrera
(
    id_carrera INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);
GO

-- TABLA CURSO

CREATE TABLE curso
(
    id_curso INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL,
    capacidad_estudiantes INT NOT NULL,
    id_carrera INT NOT NULL,
    CONSTRAINT FK_CURSO_CARRERA
    FOREIGN KEY (id_carrera)
    REFERENCES carrera(id_carrera)
);
GO

--    DATOS INICIALES

-- Usuario Login

INSERT INTO usuario(usuario,password) VALUES('admin','123');
GO

-- Carreras

INSERT INTO carrera(nombre)
VALUES
('Sistemas Informaticos'),
('Electronica'),
('Contaduria General'),
('Secretariado Ejecutivo'),
('Mecanica Automotriz');
GO

--    STORED PROCEDURES

-- LOGIN

CREATE PROCEDURE sp_login_usuario
(
    @usuario VARCHAR(30),
    @password VARCHAR(30)
)
AS
BEGIN

    SELECT *
    FROM usuario
    WHERE usuario = @usuario
    AND password = @password;

END
GO

-- LISTAR CURSOS

CREATE PROCEDURE sp_listar_cursos
AS
BEGIN

    SELECT
        c.id_curso,
        c.nombre,
        c.carga_horaria,
        c.capacidad_estudiantes,
        c.id_carrera,
        ca.nombre AS carrera
    FROM curso c
    INNER JOIN carrera ca
        ON c.id_carrera = ca.id_carrera
    ORDER BY c.id_curso;

END
GO

-- INSERTAR CURSO

CREATE PROCEDURE sp_insertar_curso
(
    @nombre VARCHAR(100),
    @carga_horaria INT,
    @capacidad_estudiantes INT,
    @id_carrera INT
)
AS
BEGIN

    INSERT INTO curso
    (
        nombre,
        carga_horaria,
        capacidad_estudiantes,
        id_carrera
    )
    VALUES
    (
        @nombre,
        @carga_horaria,
        @capacidad_estudiantes,
        @id_carrera
    );

END
GO

-- EDITAR CURSO

CREATE PROCEDURE sp_editar_curso
(
    @id_curso INT,
    @nombre VARCHAR(100),
    @carga_horaria INT,
    @capacidad_estudiantes INT,
    @id_carrera INT
)
AS
BEGIN

    UPDATE curso
    SET
        nombre = @nombre,
        carga_horaria = @carga_horaria,
        capacidad_estudiantes = @capacidad_estudiantes,
        id_carrera = @id_carrera
    WHERE id_curso = @id_curso;

END
GO

-- ELIMINAR CURSO

CREATE PROCEDURE sp_eliminar_curso
(
    @id_curso INT
)
AS
BEGIN

    DELETE FROM curso
    WHERE id_curso = @id_curso;

END
GO

-- BUSCAR CURSO

CREATE PROCEDURE sp_buscar_curso
(
    @texto VARCHAR(100)
)
AS
BEGIN

    SELECT
        c.id_curso,
        c.nombre,
        c.carga_horaria,
        c.capacidad_estudiantes,
        c.id_carrera,
        ca.nombre AS carrera
    FROM curso c
    INNER JOIN carrera ca
        ON c.id_carrera = ca.id_carrera
    WHERE c.nombre LIKE '%' + @texto + '%'
    ORDER BY c.nombre;

END
GO

-- LISTAR CARRERAS

CREATE PROCEDURE sp_listar_carreras
AS
BEGIN

    SELECT
        id_carrera,
        nombre
    FROM carrera
    ORDER BY nombre;

END
GO


SELECT * FROM curso;