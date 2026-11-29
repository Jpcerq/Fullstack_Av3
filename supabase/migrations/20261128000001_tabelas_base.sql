-- Observatório de Vulnerabilidade Socioenergética de Salvador
-- Migration 1: tabelas de referência (territórios, fontes e indicadores)

-- Territórios: estado, município, bairro e setor censitário.
-- territorio_pai_id permite a hierarquia (ex.: setor -> bairro -> município -> estado).
create table if not exists public.territories (
  id                bigint generated always as identity primary key,
  nome              text not null,
  codigo_ibge       text unique,
  tipo              text not null
                    check (tipo in ('estado', 'municipio', 'bairro', 'setor_censitario', 'udh')),
  territorio_pai_id bigint references public.territories (id) on delete restrict,
  nome_alternativo  text,  -- ex.: "Beiru" para Tancredo Neves
  created_at        timestamptz not null default now()
);

comment on table public.territories is 'Territórios analisados e suas escalas geográficas.';
comment on column public.territories.nome_alternativo is 'Nome popular ou alternativo do território.';

-- Fontes oficiais de dados.
create table if not exists public.fontes (
  id          bigint generated always as identity primary key,
  instituicao text not null check (instituicao in ('IBGE', 'IPEA', 'EPE')),
  titulo      text not null,
  url         text not null,
  arquivo     text,  -- nome do arquivo baixado
  data_acesso date not null,
  created_at  timestamptz not null default now()
);

comment on table public.fontes is 'Fontes oficiais com URL, arquivo e data de acesso.';

-- Indicadores com dimensão, classificação e metodologia.
create table if not exists public.indicadores (
  id            bigint generated always as identity primary key,
  nome          text not null unique,
  descricao     text,
  unidade       text not null,
  metodologia   text,
  dimensao      text not null
                check (dimensao in ('demografica', 'economica', 'social', 'habitacional',
                                    'urbana', 'energetica', 'socioenergetica')),
  classificacao text not null
                check (classificacao in ('observado', 'derivado', 'proxy')),
  formula       text,
  limitacoes    text,
  created_at    timestamptz not null default now()
);

comment on table public.indicadores is 'Dicionário de indicadores (observado, derivado ou proxy).';
