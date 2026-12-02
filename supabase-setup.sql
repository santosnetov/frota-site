-- Cole tudo isto no Supabase: menu SQL Editor > New query > Run
create table if not exists registros (
  id uuid primary key default gen_random_uuid(),
  colecao text not null,
  dados jsonb not null default '{}'::jsonb,
  atualizado timestamptz not null default now()
);
create index if not exists registros_colecao on registros (colecao);
alter table registros enable row level security;
-- Só quem fez login (usuário e senha criados por você) pode ver e lançar dados
create policy "logados leem"   on registros for select to authenticated using (true);
create policy "logados criam"  on registros for insert to authenticated with check (true);
create policy "logados editam" on registros for update to authenticated using (true) with check (true);
create policy "logados apagam" on registros for delete to authenticated using (true);
