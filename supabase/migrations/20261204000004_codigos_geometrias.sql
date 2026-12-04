-- Migration 4: códigos estáveis, geometrias para o mapa e ordem das análises
-- Permite que o ETL faça a carga de forma idempotente (por código) e que o frontend
-- leia os limites oficiais dos bairros e setores direto do Supabase.

alter table public.indicadores add column if not exists codigo text unique;
alter table public.fontes      add column if not exists codigo text unique;

-- Polígono oficial (GeoJSON, EPSG:4674) do território: bairros e setores censitários.
alter table public.territories add column if not exists geometria jsonb;
comment on column public.territories.geometria is
  'Geometria GeoJSON simplificada (~3 m) da malha do Censo 2022. Nula para estado, município e UDH.';

-- Análises exibidas no dashboard (desafio analítico).
alter table public.analyses add column if not exists ordem smallint;
alter table public.analyses add column if not exists pergunta text;

-- Recria a view incluindo os códigos (necessário drop: a ordem das colunas muda).
drop view if exists public.vw_observacoes;
create view public.vw_observacoes
with (security_invoker = true) as
select
  o.id,
  t.id                as territorio_id,
  t.nome              as territorio,
  t.tipo              as territorio_tipo,
  t.codigo_ibge,
  t.territorio_pai_id,
  i.id                as indicador_id,
  i.codigo            as indicador_codigo,
  i.nome              as indicador,
  i.unidade,
  i.dimensao,
  i.classificacao,
  f.id                as fonte_id,
  f.codigo            as fonte_codigo,
  f.instituicao,
  f.titulo            as fonte,
  o.ano,
  o.valor,
  o.observacao
from public.observacoes o
join public.territories t on t.id = o.territorio_id
join public.indicadores i on i.id = o.indicador_id
join public.fontes f      on f.id = o.fonte_id;

grant select on public.vw_observacoes to anon, authenticated;
