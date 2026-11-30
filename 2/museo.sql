drop database if exists museo;
create database museo;

use museo;

create table if not exists tipoobras
(
    codtipo int not null,
    nomtipo varchar(30) not null,
    constraint pk_tipoobras primary key (codtipo)
);

create table if not exists artistas
(
    codartista int not null,
    nomartista varchar(50) not null,
    constraint pk_artistas primary key (codartista)
);

create table if not exists estilos
(
    codestilo int not null,
    nomestilo varchar(30) not null,
    constraint pk_estilos primary key (codestilo)
);

create table if not exists salas
(
    codsala int not null,
    nomsala varchar(30) not null,
    constraint pk_salas primary key (codsala)
);

create table if not exists obras
(
    codobra int not null,
    nomobra varchar(50) not null,
    codtipo int not null,       -- es (1:N)
    codartista int not null,    -- son de (1:N)
    codestilo int not null,     -- ∈ (1:N)
    codsala int not null,       -- están (1:N)
    constraint pk_obras primary key (codobra),
    constraint fk_obras_tipoobras foreign key (codtipo)
        references tipoobras(codtipo),
    constraint fk_obras_artistas foreign key (codartista)
        references artistas(codartista),
    constraint fk_obras_estilos foreign key (codestilo)
        references estilos(codestilo),
    constraint fk_obras_salas foreign key (codsala)
        references salas(codsala)
);

-- Superclase de la especialización
create table if not exists empleados
(
    codemp int not null,
    nomemp varchar(50) not null,
    constraint pk_empleados primary key (codemp)
);

-- Subclases (la PK es también FK hacia empleados)
create table if not exists restauradores
(
    codemp int not null,
    constraint pk_restauradores primary key (codemp),
    constraint fk_restauradores_empleados foreign key (codemp)
        references empleados(codemp)
);

create table if not exists seguridad
(
    codemp int not null,
    codsala int not null,       -- vigilan (1:N)
    constraint pk_seguridad primary key (codemp),
    constraint fk_seguridad_empleados foreign key (codemp)
        references empleados(codemp),
    constraint fk_seguridad_salas foreign key (codsala)
        references salas(codsala)
);

-- Relación N:M con atributos
create table if not exists restauraciones
(
    codobra int not null,
    codemp int not null,
    fecinirest date not null,
    fecfinrest date null,
    observaciones varchar(255) null,
    constraint pk_restauraciones primary key (codobra, codemp, fecinirest),
    constraint fk_restauraciones_obras foreign key (codobra)
        references obras(codobra),
    constraint fk_restauraciones_restauradores foreign key (codemp)
        references restauradores(codemp)
);