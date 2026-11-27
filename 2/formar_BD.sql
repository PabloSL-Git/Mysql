drop database if exists empresaClase;
create database empresaClase;

use empresaClase;

create table if not exists centros
(
	codce int not null,
    nomce varchar(20) not null,
    dirce varchar(100) null,
    codpostal char(5),
	constraint pk_centros primary key (codce)
    
); 

create table if not exists deptos
(	
	codde int not null,
	codce int not null,
    nomde varchar(20) not null,
    coddeptodepen int,
    codcentodepen int,
	constraint pk_centros primary key (codde, codce),
    constraint fk_deptos_centros foreign key (codde)
		references centros(codce),
    constraint fk_deptos_deptos foreign key (coddeptodepen, codcentodepen)
		references deptos(codde, codce)
); 