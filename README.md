# Observatório de Vulnerabilidade Socioenergética de Salvador

Projeto Integrador da UC **Desenvolvimento Fullstack** (SENAI CIMATEC — AV3).

Aplicação web para coletar, integrar, armazenar, analisar e visualizar dados públicos sobre
vulnerabilidade social e possíveis condições de vulnerabilidade energética em dois territórios
de Salvador/BA:

- **Beiru/Tancredo Neves**
- **Pernambués**

## Equipe

- Andrei Boulhosa de Sant'Anna
- João Pedro Guimarães
- Gabriel Riccio Duran
- Victor Marinho

## Questão norteadora

> Como integrar dados públicos do IBGE, IPEA e EPE em uma aplicação web capaz de caracterizar,
> comparar e visualizar indicadores de vulnerabilidade social e possíveis condições de
> vulnerabilidade energética nesses bairros?

## Fontes oficiais

| Instituição | Base | Uso |
|---|---|---|
| IBGE | Censo Demográfico 2022 — Agregados por bairro e por setor censitário | Eixo principal da comparação entre os bairros |
| IPEA | Atlas da Vulnerabilidade Social (IVS) | Contextualização social na escala efetivamente publicada |
| EPE | Anuário Estatístico de Energia Elétrica | Contextualização energética da Bahia (escala estadual) |

## Arquitetura

```
IBGE / IPEA / EPE → ETL (Python) → Supabase (PostgreSQL + API) → Dashboard React → Vercel
```

| Camada | Tecnologia |
|---|---|
| Versionamento | Git + GitHub |
| Ingestão e tratamento | Python |
| Persistência | Supabase / PostgreSQL |
| Frontend | React + Vite |
| Visualização | Recharts e Leaflet |
| Hospedagem | Vercel |

## Estrutura do repositório

```
.
├── docs/        # Backlog, catálogo de fontes e indicadores, metodologia
├── etl/         # Scripts Python de extração, tratamento e geração do seed SQL
├── supabase/    # Esquema SQL e migrations
└── frontend/    # Aplicação React + Vite
```

## Links

- **Aplicação (Vercel):** https://fullstack-av3.vercel.app/
- **Banco:** Supabase, projeto `jntrggdltcmydgkgupzs`
- **Como publicar banco e frontend:** [`docs/publicacao.md`](docs/publicacao.md)

## Telas

| Tela | Conteúdo |
|---|---|
| Visão geral | Cartões de população, domicílios, renda, saneamento e entorno por bairro (com Salvador como referência) e composição etária |
| Comparativo | Barras e tabela com diferenças absolutas (p.p.) e percentuais por dimensão; IEVS; IVS do IPEA por UDH |
| Mapa | Leaflet com limites oficiais e 7 camadas temáticas por setor censitário; destaque de favelas e comunidades urbanas |
| Análise energética | Série 2011–2025 da EPE para a Bahia (consumo médio, Tarifa Social, consumidores), sinalizada como dado estadual |
| Análise territorial | Respostas às 8 perguntas do desafio analítico |
| Metodologia e fontes | Dicionário dos 42 indicadores (fórmula, classificação, limitações) e catálogo de fontes |

## Dados

- ETL reproduzível em [`etl/`](etl/README.md) → `supabase/seed.sql`
- Relatório de qualidade: [`docs/relatorio-qualidade.md`](docs/relatorio-qualidade.md)
- **Relatório comparativo dos bairros:** [`docs/relatorio-comparativo.md`](docs/relatorio-comparativo.md)
- 42 indicadores, 1.765 observações, 2 bairros + 172 setores censitários + 8 UDHs

## Rodar localmente

```bash
cd frontend
cp .env.example .env   # preencha a chave publishable
npm install
npm run dev
```

## Status

Etapas 1 a 7 concluídas: banco populado no Supabase e aplicação publicada na Vercel.
Etapa 8: desafio analítico, IEVS e [relatório comparativo](docs/relatorio-comparativo.md) concluídos;
falta a apresentação.
