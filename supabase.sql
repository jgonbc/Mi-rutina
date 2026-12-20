-- Pega esto en Supabase > SQL Editor y dale Run.
create table if not exists public.rutinas (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz default now()
);
alter table public.rutinas enable row level security;
create policy "leer" on public.rutinas for select to anon using (true);
create policy "crear" on public.rutinas for insert to anon with check (true);
create policy "cambiar" on public.rutinas for update to anon using (true) with check (true);
