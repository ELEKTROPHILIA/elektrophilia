-- Cambia TU_CORREO por el correo con el que entras al panel.
create table if not exists chat (
  id bigint generated always as identity primary key,
  creado timestamptz not null default now(),
  video bigint not null references contenido(id) on delete cascade,
  nombre text not null check (char_length(btrim(nombre)) between 1 and 30),
  texto text not null check (char_length(btrim(texto)) between 1 and 200)
);
alter table chat enable row level security;
grant select, insert on chat to anon, authenticated;
grant delete on chat to authenticated;
drop policy if exists "leer chat" on chat;
drop policy if exists "escribir chat" on chat;
drop policy if exists "admin chat" on chat;
create policy "leer chat" on chat for select using
  (exists (select 1 from contenido c where c.id = video and c.datos->>'chat' = 'si'));
create policy "escribir chat" on chat for insert to anon, authenticated with check
  (exists (select 1 from contenido c where c.id = video and c.datos->>'chat' = 'si'));
create policy "admin chat" on chat for all to authenticated
  using (lower(auth.jwt()->>'email') = lower('TU_CORREO'));
notify pgrst, 'reload schema';
