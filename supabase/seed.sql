-- Base simulada: 200 votos por estado, na proporção dos votos válidos de Lula
-- no 2º turno da eleição presidencial de 2026 (totalização do TSE).
-- "Brasil" = percentual de Lula no estado; "Portugal" = o restante.
-- Pode rodar mais de uma vez: apaga a base simulada anterior antes de recriar.
-- Votos reais dos visitantes não são tocados.

alter table public.votos add column if not exists simulado boolean not null default false;

delete from public.votos where simulado;

with resultado (uf, pct_lula) as (
  values
    ('AC', 33.43),
    ('AL', 60.77),
    ('AP', 52.88),
    ('AM', 54.02),
    ('BA', 71.31),
    ('CE', 68.93),
    ('DF', 45.72),
    ('ES', 43.63),
    ('GO', 40.34),
    ('MA', 69.54),
    ('MT', 33.94),
    ('MS', 40.40),
    ('MG', 50.43),
    ('PA', 55.02),
    ('PB', 67.46),
    ('PR', 37.42),
    ('PE', 69.20),
    ('PI', 75.88),
    ('RJ', 46.90),
    ('RN', 65.72),
    ('RS', 42.16),
    ('RO', 30.39),
    ('RR', 27.54),
    ('SC', 30.58),
    ('SP', 46.15),
    ('SE', 69.53),
    ('TO', 48.63)
),
cotas as (
  select uf, round(200 * pct_lula / 100)::int as brasil from resultado
)
insert into public.votos (nome, uf, opcao, simulado)
select 'Voto simulado', c.uf,
       case when n <= c.brasil then 'BR' else 'PT' end,
       true
from cotas c cross join generate_series(1, 200) as n;

-- Conferência: deve listar 27 linhas, cada uma somando 200.
select uf,
       count(*) filter (where opcao = 'BR') as brasil,
       count(*) filter (where opcao = 'PT') as portugal
from public.votos where simulado group by uf order by uf;

-- Para remover a base simulada depois:  delete from public.votos where simulado;
