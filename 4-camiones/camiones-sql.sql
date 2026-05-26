CREATE DATABASE gestion_transporte;
USE gestion_transporte;

CREATE TABLE camionero (
    cedula VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    poblacion VARCHAR(50) NOT NULL
);

CREATE TABLE provincia (
    codigo_provincia VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE paquete (
    codigo_paquete VARCHAR(10) PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL,
    destinatario VARCHAR(50) NOT NULL,
    direccion_destinatario VARCHAR(100) NOT NULL,
    cedula_camionero VARCHAR(15) NOT NULL,
    codigo_provincia VARCHAR(10) NOT NULL,
    FOREIGN KEY (cedula_camionero) REFERENCES camionero(cedula),
    FOREIGN KEY (codigo_provincia) REFERENCES provincia(codigo_provincia)
);

CREATE TABLE camion (
    matricula VARCHAR(15) PRIMARY KEY,
    modelo VARCHAR(50) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    potencia INT NOT NULL
);

CREATE TABLE camionero_camion (
    cedula VARCHAR(15) NOT NULL,
    matricula VARCHAR(15) NOT NULL,
    fecha DATE NOT NULL,
    PRIMARY KEY (cedula, matricula, fecha),
    FOREIGN KEY (cedula) REFERENCES camionero(cedula),
    FOREIGN KEY (matricula) REFERENCES camion(matricula)
);