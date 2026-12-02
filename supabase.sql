-- JTCC-GOLEADORES: ejecutar en Supabase > SQL Editor.
-- IMPORTANTE: reemplazá admin@tudominio.com por el correo exacto de tu cuenta admin.

create table if not exists public.goleadores (
  id uuid primary key default gen_random_uuid(),
  nombre text not null unique check (char_length(trim(nombre)) between 1 and 40),
  goles integer not null default 0 check (goles >= 0),
  created_at timestamptz not null default now()
);

alter table public.goleadores enable row level security;

-- Cualquiera puede consultar el ranking.
drop policy if exists "Ranking visible para todos" on public.goleadores;
create policy "Ranking visible para todos"
on public.goleadores for select
to anon, authenticated
using (true);

-- Solo la cuenta administradora puede agregar, modificar o borrar.
drop policy if exists "Admin puede insertar" on public.goleadores;
create policy "Admin puede insertar"
on public.goleadores for insert
to authenticated
with check ((auth.jwt() ->> 'email') = 'admin@tudominio.com');

drop policy if exists "Admin puede actualizar" on public.goleadores;
create policy "Admin puede actualizar"
on public.goleadores for update
to authenticated
using ((auth.jwt() ->> 'email') = 'admin@tudominio.com')
with check ((auth.jwt() ->> 'email') = 'admin@tudominio.com');

drop policy if exists "Admin puede borrar" on public.goleadores;
create policy "Admin puede borrar"
on public.goleadores for delete
to authenticated
using ((auth.jwt() ->> 'email') = 'admin@tudominio.com');
