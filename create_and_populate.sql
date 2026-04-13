USE db_asistencias_spring;

-- Crear tabla AULA
IF NOT EXISTS (SELECT * FROM sysobjects WHERE id = object_id(N'[dbo].[aula]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
BEGIN
    CREATE TABLE aula (
        id BIGINT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(255) NOT NULL
    )
END

-- Crear tabla ESTUDIANTE
IF NOT EXISTS (SELECT * FROM sysobjects WHERE id = object_id(N'[dbo].[estudiante]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
BEGIN
    CREATE TABLE estudiante (
        id BIGINT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(255),
        apellidos VARCHAR(255),
        codigo VARCHAR(255),
        aula_id BIGINT FOREIGN KEY REFERENCES aula(id)
    )
END

-- Crear tabla ASISTENCIA
IF NOT EXISTS (SELECT * FROM sysobjects WHERE id = object_id(N'[dbo].[asistencia]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
BEGIN
    CREATE TABLE asistencia (
        id BIGINT PRIMARY KEY IDENTITY(1,1),
        fecha_ingreso DATE,
        ingreso_confirmado BIT,
        salida_confirmado BIT,
        estudiante_id BIGINT FOREIGN KEY REFERENCES estudiante(id)
    )
END

-- Insertar datos
INSERT INTO aula(nombre) VALUES('1ERO B');

INSERT INTO estudiante(nombre, apellidos, codigo, aula_id) VALUES('Anderson', 'Bengolea Sánchez','70267159',1);
INSERT INTO estudiante(nombre, apellidos, codigo, aula_id) VALUES('Hely', 'Arotinco Velasquez','70134894',1);
INSERT INTO estudiante(nombre, apellidos, codigo, aula_id) VALUES('Rosa', 'Rosales Rojas','12312312',1);
INSERT INTO estudiante(nombre, apellidos, codigo, aula_id) VALUES('Carol', 'Rondalo Reol', '77711111',1);
INSERT INTO estudiante(nombre, apellidos, codigo, aula_id) VALUES('Pedro', 'Kimare Sánchez', '22222222',1);
INSERT INTO estudiante(nombre, apellidos, codigo, aula_id) VALUES('Karol', 'Omas Rever', '22313222',1);
INSERT INTO estudiante(nombre, apellidos, codigo, aula_id) VALUES('Kiara', 'Rosales Sánchez', '55552222',1);
