CREATE TABLE cliente (
    codigo_cliente VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    telefono VARCHAR(10) NOT NULL
);

CREATE TABLE proveedor (
    codigo_proveedor VARCHAR(10) PRIMARY KEY,
    nombres VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    provincia VARCHAR(50) NOT NULL,
    telefono VARCHAR(10) NOT NULL
);

CREATE TABLE producto (
    codigo_producto VARCHAR(10) PRIMARY KEY,
    descripcion VARCHAR(150) NOT NULL,
    precio DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    num_existencias INT NOT NULL DEFAULT 0
);

CREATE TABLE compra (
    codigo_cliente VARCHAR(10) NOT NULL,
    codigo_producto VARCHAR(10) NOT NULL,
    fecha DATE NOT NULL,
    PRIMARY KEY (codigo_cliente, codigo_producto, fecha),
    FOREIGN KEY (codigo_cliente) REFERENCES cliente(codigo_cliente),
    FOREIGN KEY (codigo_producto) REFERENCES producto(codigo_producto)
);

CREATE TABLE suministra (
    codigo_proveedor VARCHAR(10) NOT NULL,
    codigo_producto VARCHAR(10) NOT NULL,
    PRIMARY KEY (codigo_proveedor, codigo_producto),
    FOREIGN KEY (codigo_proveedor) REFERENCES proveedor(codigo_proveedor),
    FOREIGN KEY (codigo_producto) REFERENCES producto(codigo_producto)
);