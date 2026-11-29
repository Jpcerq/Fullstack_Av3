-- Migration 3: políticas de acesso (Row Level Security)
-- O dashboard é público e somente leitura. Escrita apenas pelo ETL com a chave service_role,
-- que ignora RLS e nunca é exposta no frontend.

alter table public.territories enable row level security;
alter table public.fontes      enable row level security;
alter table public.indicadores enable row level security;
alter table public.observacoes enable row level security;
alter table public.analyses    enable row level security;

create policy "leitura publica de territories"
  on public.territories for select to anon, authenticated using (true);

create policy "leitura publica de fontes"
  on public.fontes for select to anon, authenticated using (true);

create policy "leitura publica de indicadores"
  on public.indicadores for select to anon, authenticated using (true);

create policy "leitura publica de observacoes"
  on public.observacoes for select to anon, authenticated using (true);

create policy "leitura publica de analyses"
  on public.analyses for select to anon, authenticated using (true);

-- Garante que anon/authenticated não tenham privilégios de escrita.
revoke insert, update, delete on
  public.territories, public.fontes, public.indicadores, public.observacoes, public.analyses
  from anon, authenticated;

grant select on
  public.territories, public.fontes, public.indicadores, public.observacoes, public.analyses,
  public.vw_observacoes
  to anon, authenticated;
