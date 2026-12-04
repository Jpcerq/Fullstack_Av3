-- Consultas de exemplo (Etapa 4): filtros por bairro, ano, fonte e dimensão.
-- Rode no SQL Editor do Supabase depois das migrations e do seed.

-- 1) Todos os indicadores de um bairro em 2022 (filtro por bairro e ano)
select indicador, valor, unidade, classificacao, instituicao
from public.vw_observacoes
where territorio = 'Beiru/Tancredo Neves' and ano = 2022
order by dimensao, indicador;

-- 2) Comparativo dos dois bairros com Salvador, por dimensão (diferença absoluta e percentual)
select
  b.dimensao,
  b.indicador,
  b.unidade,
  max(b.valor) filter (where b.codigo_ibge = '2927408018') as beiru,
  max(b.valor) filter (where b.codigo_ibge = '2927408117') as pernambues,
  max(b.valor) filter (where b.codigo_ibge = '2927408')    as salvador,
  max(b.valor) filter (where b.codigo_ibge = '2927408018')
    - max(b.valor) filter (where b.codigo_ibge = '2927408117') as diferenca_absoluta,
  round(100 * (max(b.valor) filter (where b.codigo_ibge = '2927408018')
    / nullif(max(b.valor) filter (where b.codigo_ibge = '2927408117'), 0) - 1), 1) as diferenca_percentual
from public.vw_observacoes b
where b.codigo_ibge in ('2927408018', '2927408117', '2927408') and b.ano = 2022
group by b.dimensao, b.indicador, b.unidade
order by b.dimensao, b.indicador;

-- 3) Filtro por fonte: série estadual da EPE (somente território Bahia)
select ano, indicador, valor, unidade
from public.vw_observacoes
where instituicao = 'EPE'
order by indicador, ano;

-- 4) Filtro por dimensão: indicadores urbanos dos setores de um bairro
select s.codigo_ibge as setor, o.indicador, o.valor
from public.territories s
join public.territories b on b.id = s.territorio_pai_id
join public.vw_observacoes o on o.territorio_id = s.id
where b.codigo_ibge = '2927408117' and s.tipo = 'setor_censitario' and o.dimensao = 'urbana'
order by o.indicador, o.valor;

-- 5) Garantia metodológica: nenhum dado estadual gravado em bairro
select count(*) as violacoes
from public.vw_observacoes
where instituicao = 'EPE' and territorio_tipo <> 'estado';

-- 6) Dicionário de indicadores por classificação
select classificacao, count(*) as total, string_agg(nome, '; ' order by nome) as indicadores
from public.indicadores
group by classificacao;
