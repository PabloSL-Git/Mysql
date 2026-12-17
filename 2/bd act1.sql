CREATE DATABASE bdempresa;

USE bdempresa;

CREATE TABLE centros (
    numcentro INT NOT NULL,
    nomcentro VARCHAR(60) NOT NULL,
    direccion VARCHAR(150),

    CONSTRAINT pk_centros
        PRIMARY KEY (numcentro)
);

CREATE TABLE deptos (
    numdepto INT NOT NULL,
    numcentro INT NOT NULL,
    presupuesto DECIMAL(12,2),
    nomdepto VARCHAR(60) NOT NULL,
    numdeptosup INT NULL,
    numcentrosup INT NULL,

    CONSTRAINT pk_deptos
        PRIMARY KEY (numdepto, numcentro),

    CONSTRAINT fk_deptos_centros
        FOREIGN KEY (numcentro)
        REFERENCES centros(numcentro)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    CONSTRAINT fk_deptos_deptos
        FOREIGN KEY (numdeptosup, numcentrosup)
        REFERENCES deptos(numdepto, numcentro)
        ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE TABLE empleados (
    numempleado INT NOT NULL,
    extelefon VARCHAR(5),
    fecnacim DATE,
    fecingreso DATE,
    salario DECIMAL(10,2),
    comision DECIMAL(10,2),
    numhijos INT UNSIGNED DEFAULT 0,
    nomemp VARCHAR(60) NOT NULL,
    numdepto INT NOT NULL,
    numcentro INT NOT NULL,

    CONSTRAINT pk_empleados
        PRIMARY KEY (numempleado),

    CONSTRAINT fk_empleados_deptos
        FOREIGN KEY (numdepto, numcentro)
        REFERENCES deptos(numdepto, numcentro)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE dir (
    numempleado INT NOT NULL,
    numdepto INT NOT NULL,
    numcentro INT NOT NULL,
    fecinidir DATE NOT NULL,
    fecfindir DATE NULL,

    CONSTRAINT pk_dir
        PRIMARY KEY (numempleado, numdepto,
                     numcentro, fecinidir),

    CONSTRAINT fk_dir_empleados
        FOREIGN KEY (numempleado)
        REFERENCES empleados(numempleado)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    CONSTRAINT fk_dir_deptos
        FOREIGN KEY (numdepto, numcentro)
        REFERENCES deptos(numdepto, numcentro)
        ON DELETE RESTRICT ON UPDATE CASCADE
);