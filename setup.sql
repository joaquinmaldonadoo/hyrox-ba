-- Pegar en Supabase > SQL Editor > Run
create table if not exists public.logs (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.logs enable row level security;
create policy "leer mis registros" on public.logs for select using (auth.uid() = user_id);
create policy "crear mis registros" on public.logs for insert with check (auth.uid() = user_id);
create policy "editar mis registros" on public.logs for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Si la app muestra "permission denied" (42501), correr también esto:
grant select, insert, update on public.logs to authenticated;
