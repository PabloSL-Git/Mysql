-- restauraciones cambiar codobra por numobra

alter table restauraciones
	drop primary key,
    drop foreign key fk_restauraciones_obra,
    change codobra numobra int;
 
 
-- añadier descripcion en salas que contendra cadena caracters de 200 max y no valores null	
alter table salas
			drop column descrip,
    drop column descipsala;

alter table salas
    add column descrip varchar(200) not null default '';
    
alter table salas
	change column descrip descipsala varchar(200) null;

-- tabla tipos obra cambio tipo dato codtipo a char 2

alter table obras
    drop foreign key fk_obras_tiposobras,
    change column codtipo codtipo char(2);
    
alter table obrasmasbuscadas
	drop foreign key fk_obrasmasbuscadas_tiposobras,
    change column codtipo codtipo char(2);

alter table tiposobras
    drop primary key,
    change column codtipo codtipo char(2),
    add constraint primary key (codtipo);

alter table obras
    add constraint foreign key fk_obras_tiposobras (codtipo)
        references tiposobras(codtipo);
        
alter table obrasmasbuscadas
	add constraint foreign key fk_obrasmasbuscadas_tiposobras (codtipo)
		references tiposobras(codtipo);
    
-- cambiar de la b a la a de la implementacion en el tipo de jerarquia

create table empleados (
    codemp int,
    tipo char(1),
    nomemp varchar(100),
    ape1emp varchar(100),
    ape2emp varchar(100),
    primary key (codemp, tipo)
);

-- aqui inserts de las tablas a empleados

alter table restaurador
    add column tipo char(1) not null default 'R',
    drop column nomres,
    drop column ape1res,
    drop column ape2res,
    add constraint fk_restaurador_empleados
        foreign key (codres, tipo)
        references empleados(codemp, tipo);

alter table empsegur
    add column tipo char(1) not null default 'S',
    drop column nomsegur,
    drop column ape1segur,
    drop column ape2segur,
    add constraint fk_empsegur_empleados
        foreign key (codsegur, tipo)
        references empleados(codemp, tipo);
