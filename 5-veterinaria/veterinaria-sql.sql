CREATE TABLE propietario (
    cedula VARCHAR(10) PRIMARY KEY,
    nombres VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    direccion VARCHAR(100) NOT NULL
);

CREATE TABLE propietario_telefonos (
    cedula VARCHAR(10) NOT NULL,
    telefono VARCHAR(10) NOT NULL,
    PRIMARY KEY (cedula, telefono),
    FOREIGN KEY (cedula) REFERENCES propietario(cedula)
);

CREATE TABLE familiar (
    cedula VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(10) NOT NULL,
    cedula_propietario VARCHAR(10) NOT NULL,
    FOREIGN KEY (cedula_propietario) REFERENCES propietario(cedula)
);

CREATE TABLE mascota (
    identificador VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    tipo ENUM('Perro', 'Gato', 'Conejo', 'Hámster', 'Loro', 'Otro') NOT NULL,
    cedula_propietario VARCHAR(10) NOT NULL,
    FOREIGN KEY (cedula_propietario) REFERENCES propietario(cedula)
);

CREATE TABLE personal (
    codigo VARCHAR(10) PRIMARY KEY,
    cedula VARCHAR(10) NOT NULL,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE veterinario (
    codigo VARCHAR(10) PRIMARY KEY,
    fecha_alta DATE NOT NULL,
    specialidad VARCHAR(50) NOT NULL,
    FOREIGN KEY (codigo) REFERENCES personal(codigo)
);

CREATE TABLE auxiliar (
    codigo VARCHAR(10) PRIMARY KEY,
    base_cotizacion DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (codigo) REFERENCES personal(codigo)
);

CREATE TABLE consulta (
    identificador_mascota VARCHAR(10) NOT NULL,
    codigo_veterinario VARCHAR(10) NOT NULL,
    fecha DATE NOT NULL,
    diagnostico VARCHAR(200) NOT NULL,
    PRIMARY KEY (identificador_mascota, codigo_veterinario, fecha),
    FOREIGN KEY (identificador_mascota) REFERENCES mascota(identificador),
    FOREIGN KEY (codigo_veterinario) REFERENCES veterinario(codigo)
);