-- Cambia TU_CORREO por el correo con el que entras al panel.
alter table contenido drop constraint if exists contenido_seccion_check;
alter table contenido add constraint contenido_seccion_check
  check (seccion in ('estaciones','eventos','productos','alianzas','portadas'));

insert into storage.buckets (id, name, public) values ('imagenes','imagenes', true)
on conflict (id) do nothing;

drop policy if exists "admin sube imagenes" on storage.objects;
create policy "admin sube imagenes" on storage.objects for insert to authenticated
  with check (bucket_id = 'imagenes' and lower(auth.jwt()->>'email') = lower('TU_CORREO'));
