-- Rode este arquivo uma vez no Supabase: SQL Editor -> New query -> colar -> Run.
-- Cria a tabela de dados do app e garante que cada usuário só vê os próprios dados.

create table if not exists public.itens (
  user_id    uuid    not null default auth.uid() references auth.users(id) on delete cascade,
  id         text    not null,
  tipo       text    not null check (tipo in ('conta','pago')),
  dados      jsonb   not null default '{}'::jsonb,
  atualizado bigint  not null,            -- milissegundos; o mais recente vence
  apagado    boolean not null default false,
  primary key (user_id, id)
);

create index if not exists itens_sync on public.itens (user_id, atualizado);

alter table public.itens enable row level security;

drop policy if exists "dono le"     on public.itens;
drop policy if exists "dono insere" on public.itens;
drop policy if exists "dono altera" on public.itens;
drop policy if exists "dono apaga"  on public.itens;

create policy "dono le"     on public.itens for select using (auth.uid() = user_id);
create policy "dono insere" on public.itens for insert with check (auth.uid() = user_id);
create policy "dono altera" on public.itens for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "dono apaga"  on public.itens for delete using (auth.uid() = user_id);
