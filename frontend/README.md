# Frontend — Observatório Socioenergético

Dashboard em React + Vite que consulta os dados persistidos no Supabase.

## Rodando localmente

```bash
cd frontend
cp .env.example .env   # preencha com a URL e a chave pública do Supabase
npm install
npm run dev
```

## Variáveis de ambiente

| Variável | Descrição |
|---|---|
| `VITE_SUPABASE_URL` | URL do projeto Supabase |
| `VITE_SUPABASE_PUBLISHABLE_KEY` | Chave pública (publishable/anon). Nunca usar a `service_role`. |

## Deploy na Vercel

- **Root Directory:** `frontend`
- **Framework Preset:** Vite
- **Build Command:** `npm run build`
- **Output Directory:** `dist`
- Cadastrar as duas variáveis de ambiente acima no projeto da Vercel.

O arquivo `vercel.json` redireciona todas as rotas para o `index.html`, permitindo a navegação
entre as telas do React Router.

## Telas

| Rota | Tela |
|---|---|
| `/` | Visão geral |
| `/comparativo` | Comparativo territorial |
| `/mapa` | Mapa de vulnerabilidade |
| `/energia` | Análise energética |
| `/metodologia` | Metodologia e fontes |
