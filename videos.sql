alter table contenido drop constraint if exists contenido_seccion_check;
alter table contenido add constraint contenido_seccion_check
  check (seccion in ('estaciones','eventos','productos','alianzas','portadas','videos'));
