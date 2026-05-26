CREATE TABLE cantante (
    id_cantante VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    pais VARCHAR(50) NOT NULL
);

CREATE TABLE genero_musical (
    id_genero VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE disco (
    id_disco VARCHAR(10) PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    id_cantante VARCHAR(10) NOT NULL,
    id_genero VARCHAR(10) NOT NULL,
    FOREIGN KEY (id_cantante) REFERENCES cantante(id_cantante),
    FOREIGN KEY (id_genero) REFERENCES genero_musical(id_genero)
);

CREATE TABLE cancion (
    id_cancion VARCHAR(10) PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL
);

CREATE TABLE disco_cancion (
    id_disco VARCHAR(10) NOT NULL,
    id_cancion VARCHAR(10) NOT NULL,
    posicion INT NOT NULL,
    PRIMARY KEY (id_disco, id_cancion),
    FOREIGN KEY (id_disco) REFERENCES disco(id_disco),
    FOREIGN KEY (id_cancion) REFERENCES cancion(id_cancion)
);