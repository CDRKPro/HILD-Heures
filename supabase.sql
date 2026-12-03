-- À coller une seule fois dans Supabase > SQL Editor > New query, puis "Run"
create table if not exists public.docs (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.docs enable row level security;
create policy "lecture appli" on public.docs for select using (true);
create policy "ajout appli" on public.docs for insert with check (true);
create policy "modif appli" on public.docs for update using (true) with check (true);
