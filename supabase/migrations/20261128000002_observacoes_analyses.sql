-- Migration 2: observações e análises

-- Cada observação preserva território, indicador, fonte e período.
create table if not exists public.observacoes (
  id            bigint generated always as identity primary key,
  territorio_id bigint not null references public.territories (id) on delete cascade,
  indicador_id  bigint not null references public.indicadores (id) on delete cascade,
  fonte_id      bigint not null references public.fontes (id) on delete restrict,
  ano           smallint not null check (ano between 1990 and 2100),
  valor         numeric,  -- nulo quando o dado é suprimido/indisponível
  observacao    text,     -- ex.: "valor suprimido por sigilo"
  created_at    timestamptz not null default now(),
  unique (territorio_id, indicador_id, fonte_id, ano)
);

comment on table public.observacoes is
  'Valores dos indicadores por território, fonte e ano. Dados estaduais ficam no território do estado, nunca replicados nos bairros.';

create index if not exists observacoes_territorio_idx on public.observacoes (territorio_id);
create index if not exists observacoes_indicador_idx on public.observacoes (indicador_id);
create index if not exists observacoes_fonte_idx on public.observacoes (fonte_id);
create index if not exists observacoes_ano_idx on public.observacoes (ano);

-- Análises textuais produzidas pela equipe.
create table if not exists public.analyses (
  id           bigint generated always as identity primary key,
  titulo       text not null,
  descricao    text not null,
  data_criacao timestamptz not null default now()
);

comment on table public.analyses is 'Análises e interpretações exibidas no dashboard.';

-- View para consultas filtradas por bairro, ano, fonte e dimensão.
create or replace view public.vw_observacoes
with (security_invoker = true) as
select
  o.id,
  t.id            as territorio_id,
  t.nome          as territorio,
  t.tipo          as territorio_tipo,
  t.codigo_ibge,
  i.id            as indicador_id,
  i.nome          as indicador,
  i.unidade,
  i.dimensao,
  i.classificacao,
  f.id            as fonte_id,
  f.instituicao,
  f.titulo        as fonte,
  o.ano,
  o.valor,
  o.observacao
from public.observacoes o
join public.territories t on t.id = o.territorio_id
join public.indicadores i on i.id = o.indicador_id
join public.fontes f      on f.id = o.fonte_id;
