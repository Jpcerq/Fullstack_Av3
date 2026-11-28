# Observatório de Vulnerabilidade Socioenergética de Salvador

Projeto Integrador da UC **Desenvolvimento Fullstack** (SENAI CIMATEC — AV3).

Aplicação web para coletar, integrar, armazenar, analisar e visualizar dados públicos sobre
vulnerabilidade social e possíveis condições de vulnerabilidade energética em dois territórios
de Salvador/BA:

- **Beiru/Tancredo Neves**
- **Pernambués**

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
├── etl/         # Scripts Python de extração, tratamento e carga
├── supabase/    # Esquema SQL e migrations
└── frontend/    # Aplicação React + Vite
```

## Status

Em desenvolvimento.
