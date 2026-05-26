CREATE TABLE manager (
    id_manager VARCHAR(5) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE artista (
    nif VARCHAR(10) PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    id_manager VARCHAR(5) NOT NULL, 
    FOREIGN KEY (id_manager) REFERENCES manager(id_manager)
);

CREATE TABLE evento_promocion (
    id_evento VARCHAR(10) PRIMARY KEY,
    fecha DATE NOT NULL,
    num_asistentes INT NOT NULL DEFAULT 0
);

CREATE TABLE artista_evento (
    nif VARCHAR(10) NOT NULL,
    id_evento VARCHAR(10) NOT NULL,
    PRIMARY KEY (nif, id_evento), 
    FOREIGN KEY (nif) REFERENCES artista(nif),
    FOREIGN KEY (id_evento) REFERENCES evento_promocion(id_evento)
);