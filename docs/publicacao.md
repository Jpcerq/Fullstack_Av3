# Como publicar (Supabase + Vercel)

Tudo já está pronto no repositório; os passos abaixo colocam o observatório no ar.

## 1. Banco no Supabase (projeto `jntrggdltcmydgkgupzs`)

No painel do Supabase → **SQL Editor**, rode **nesta ordem** (cole o conteúdo e clique em *Run*):

1. `supabase/migrations/20261128000001_tabelas_base.sql`
2. `supabase/migrations/20261128000002_observacoes_analyses.sql`
3. `supabase/migrations/20261128000003_politicas_acesso.sql`
4. `supabase/migrations/20261204000004_codigos_geometrias.sql`
5. `supabase/seed.sql` (≈ 320 KB; apaga e recarrega os dados, pode ser rodado de novo)

Alternativa pela linha de comando (com a connection string do projeto em *Project Settings → Database*):

```bash
for f in supabase/migrations/*.sql supabase/seed.sql; do psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f "$f"; done
```

Conferência rápida (SQL Editor): `select count(*) from observacoes;` deve retornar **1765**.
O arquivo `supabase/consultas.sql` tem consultas de exemplo por bairro, ano, fonte e dimensão.

## 2. Variáveis do frontend

Em *Project Settings → API Keys* copie a chave **publishable** (ou `anon`). **Nunca** use a
`service_role` no frontend.

- Local: copie `frontend/.env.example` para `frontend/.env` e preencha.
- Vercel: *Project → Settings → Environment Variables*, crie
  `VITE_SUPABASE_URL = https://jntrggdltcmydgkgupzs.supabase.co` e
  `VITE_SUPABASE_PUBLISHABLE_KEY = <chave publishable>`.

## 3. Deploy na Vercel (https://fullstack-av3.vercel.app/)

Em *Project → Settings → Build and Deployment* confira **Root Directory = `frontend`**
(framework Vite, build `npm run build`, saída `dist`). Faça o push/merge para a branch de
produção; a Vercel publica a cada commit. Depois de criar as variáveis de ambiente, faça um
*Redeploy* para que elas entrem no build.

## 4. Atualizar os dados

```bash
cd etl && python 01_download.py && python 02_transformar.py && python 03_gerar_seed.py
```

e rode de novo o `supabase/seed.sql`.
