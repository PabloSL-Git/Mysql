CREATE DATABASE IF NOT EXISTS bdmuseo;
USE bdmuseo;

CREATE TABLE artistas (
    codartista INT,
    nomartista VARCHAR(60),
    fecnacim DATE,
    fecfallec DATE,
    CONSTRAINT pk_artistas
        PRIMARY KEY (codartista)
);

CREATE TABLE estilos (
    codestilo INT,
    desestilo VARCHAR(60),
    epoca VARCHAR(60),
    CONSTRAINT pk_estilos
        PRIMARY KEY (codestilo)
);

CREATE TABLE tipoObras (
    codtipo INT,
    destipo VARCHAR(60),
    CONSTRAINT pk_tipoObras
        PRIMARY KEY (codtipo)
);

CREATE TABLE salas (
    codsala INT,
    nomsala VARCHAR(60),
    ubicacion VARCHAR(100),
    CONSTRAINT pk_salas
        PRIMARY KEY (codsala)
);

CREATE TABLE empleados (
    codem INT,
    nomem VARCHAR(60),
    ape1em VARCHAR(60),
    ape2em VARCHAR(60) NULL,
    dni CHAR(9),
    CONSTRAINT pk_empleados
        PRIMARY KEY (codem)
);

CREATE TABLE obras (
    codobra INT,
    nomobra VARCHAR(60),
    valoracion DECIMAL(10,2),
    codartista INT,
    codestilo INT,
    codtipo INT,
    codsala INT,

    CONSTRAINT pk_obras
        PRIMARY KEY (codobra),

    CONSTRAINT fk_obras_artistas
        FOREIGN KEY (codartista)
        REFERENCES artistas(codartista)
        ON DELETE NO ACTION ON UPDATE CASCADE,

    CONSTRAINT fk_obras_estilos
        FOREIGN KEY (codestilo)
        REFERENCES estilos(codestilo)
        ON DELETE NO ACTION ON UPDATE CASCADE,

    CONSTRAINT fk_obras_tipoObras
        FOREIGN KEY (codtipo)
        REFERENCES tipoObras(codtipo)
        ON DELETE NO ACTION ON UPDATE CASCADE,

    CONSTRAINT fk_obras_salas
        FOREIGN KEY (codsala)
        REFERENCES salas(codsala)
        ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE restauradores (
    codem INT,
    especialidad VARCHAR(60),

    CONSTRAINT pk_restauradores
        PRIMARY KEY (codem),

    CONSTRAINT fk_restauradores_empleados
        FOREIGN KEY (codem)
        REFERENCES empleados(codem)
        ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE seguridad (
    codem INT,
    turno VARCHAR(20),
    codsala INT,

    CONSTRAINT pk_seguridad
        PRIMARY KEY (codem),

    CONSTRAINT fk_seguridad_empleados
        FOREIGN KEY (codem)
        REFERENCES empleados(codem)
        ON DELETE NO ACTION ON UPDATE CASCADE,

    CONSTRAINT fk_seguridad_salas
        FOREIGN KEY (codsala)
        REFERENCES salas(codsala)
        ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE restauraciones (
    codobra INT,
    codem INT,
    fecinirest DATE,
    fecfinrest DATE NULL,
    observaciones VARCHAR(200),

    CONSTRAINT pk_restauraciones
        PRIMARY KEY (codobra, codem, fecinirest),

    CONSTRAINT fk_restauraciones_obras
        FOREIGN KEY (codobra)
        REFERENCES obras(codobra)
        ON DELETE NO ACTION ON UPDATE CASCADE,

    CONSTRAINT fk_restauraciones_restauradores
        FOREIGN KEY (codem)
        REFERENCES restauradores(codem)
        ON DELETE NO ACTION ON UPDATE CASCADE
);