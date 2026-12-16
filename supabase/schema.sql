-- Urna do plebiscito satírico. Rode este arquivo inteiro no SQL Editor do Supabase.

create table if not exists public.votos (
  id         bigint generated always as identity primary key,
  nome       text not null check (char_length(btrim(nome)) between 2 and 60),
  uf         text not null check (uf in ('AC','AL','AP','AM','BA','CE','DF','ES','GO','MA','MT','MS','MG',
                                         'PA','PB','PR','PE','PI','RJ','RN','RS','RO','RR','SC','SP','SE','TO')),
  opcao      text not null check (opcao in ('BR','PT')),
  criado_em  timestamptz not null default now()
);

alter table public.votos enable row level security;

-- O público só pode INSERIR votos. Ninguém de fora lê, altera ou apaga linhas (nomes ficam privados).
revoke all on public.votos from anon, authenticated;
grant insert (nome, uf, opcao) on public.votos to anon;

drop policy if exists "publico deposita voto" on public.votos;
create policy "publico deposita voto" on public.votos
  for insert to anon with check (true);

-- O site lê apenas os totais por estado, por esta função.
create or replace function public.apuracao()
returns table (uf text, brasil bigint, portugal bigint)
language sql stable security definer set search_path = public
as $$
  select v.uf,
         count(*) filter (where v.opcao = 'BR'),
         count(*) filter (where v.opcao = 'PT')
  from public.votos v
  group by v.uf
$$;

revoke all on function public.apuracao() from public;
grant execute on function public.apuracao() to anon;
