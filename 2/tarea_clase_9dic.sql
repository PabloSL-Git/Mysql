-- restauraciones cambiar codobra por numobra

alter table restauraciones
	drop primary key,
    drop foreign key fk_restauraciones_obra,
    change codobra numobra int;
		