drop database if exists museo;
create database museo;

use museo;

create table if not exists empleados
(
    codemple int not null,
    nomemple varchar(20),
    ape1emple varchar(20),
    ape2emple varchar(20),
    fecincorp date,
    tlfempleado varchar(15),
    numsegsoc varchar(20),
    constraint pk_empleados primary key(codemple)
    
);

create table if not exists restauradores
(
    codrest int not null,
    codemple int,
    especialidad varchar(30),
    constraint pk_restauradores primary key(codrest),
    constraint fk_empleados_restauradores foreign key (codemple)
    references empleados(codemple) on delete set null on update cascade
);

create table if not exists seguridad
(
    codsegur int not null,
    codemple int,
    turno varchar(20),
    codsala int,
    constraint pk_seguridad primary key(codsegur),
    constraint fk_empleados_seguridad foreign key (codemple)
    references empleados(codemple) on delete no action on update no action
);



