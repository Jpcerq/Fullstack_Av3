# Modelo de dados

Banco PostgreSQL no Supabase. Migrations em [`supabase/migrations/`](../supabase/migrations/).

```
territories ──┐
  (hierarquia │ territorio_pai_id)
              │
fontes ───────┼──< observacoes >── indicadores
              │
analyses (independente)
```

## Tabelas

### `territories`
| Campo | Tipo | Descrição |
|---|---|---|
| id | bigint | Identificador |
| nome | text | Nome oficial |
| codigo_ibge | text | Código IBGE (bairro, setor, município ou UF) |
| tipo | text | `estado`, `municipio`, `bairro`, `setor_censitario`, `udh` |
| territorio_pai_id | bigint | Território que contém este |
| nome_alternativo | text | Nome popular (ex.: Beiru) |

### `fontes`
| Campo | Tipo | Descrição |
|---|---|---|
| id | bigint | Identificador |
| instituicao | text | `IBGE`, `IPEA` ou `EPE` |
| titulo | text | Nome da publicação/base |
| url | text | Endereço de acesso |
| arquivo | text | Arquivo utilizado |
| data_acesso | date | Data em que o dado foi obtido |

### `indicadores`
| Campo | Tipo | Descrição |
|---|---|---|
| id | bigint | Identificador |
| nome | text | Nome do indicador |
| descricao | text | Descrição |
| unidade | text | Unidade de medida |
| metodologia | text | Como foi obtido |
| dimensao | text | Demográfica, econômica, social, habitacional, urbana, energética, socioenergética |
| classificacao | text | `observado`, `derivado` ou `proxy` |
| formula | text | Fórmula (indicadores derivados) |
| limitacoes | text | Limitações conhecidas |

### `observacoes`
| Campo | Tipo | Descrição |
|---|---|---|
| id | bigint | Identificador |
| territorio_id | bigint | FK → territories |
| indicador_id | bigint | FK → indicadores |
| fonte_id | bigint | FK → fontes |
| ano | smallint | Ano de referência |
| valor | numeric | Valor (nulo se suprimido) |
| observacao | text | Notas sobre o valor |

Restrição única: `(territorio_id, indicador_id, fonte_id, ano)`.

### `analyses`
| Campo | Tipo | Descrição |
|---|---|---|
| id | bigint | Identificador |
| titulo | text | Título |
| descricao | text | Texto da análise |
| data_criacao | timestamptz | Data de criação |

## View `vw_observacoes`

Junta observações com território, indicador e fonte, permitindo filtrar por **bairro, ano,
fonte e dimensão**:

```sql
select territorio, indicador, valor, unidade, instituicao, ano
from vw_observacoes
where territorio_tipo = 'bairro'
  and dimensao = 'habitacional'
  and ano = 2022;
```

## Regras

- Dados da EPE são gravados no território **Bahia** (`tipo = 'estado'`), nunca replicados nos
  bairros.
- Leitura pública via RLS; escrita apenas pelo ETL com a chave `service_role`.
- O IVS do IPEA é gravado no município e nas UDHs (`tipo = 'udh'`, filhas do bairro a que o nome
  se refere), nunca como valor de bairro.

## Migration 4 — códigos e geometrias

`20261204000004_codigos_geometrias.sql` acrescenta:

| Tabela | Coluna | Uso |
|---|---|---|
| `indicadores` | `codigo` (único) | Chave estável usada pelo ETL e pelo frontend (ex.: `pct_esgoto_adequado`) |
| `fontes` | `codigo` (único) | Chave estável da fonte (ex.: `ibge_renda`) |
| `territories` | `geometria` (jsonb) | Polígono GeoJSON simplificado dos bairros e setores, lido pelo mapa |
| `analyses` | `ordem`, `pergunta` | Ordem e pergunta do desafio analítico |

A view `vw_observacoes` passa a expor `indicador_codigo`, `fonte_codigo` e `territorio_pai_id`.
A carga é feita por `supabase/seed.sql`, gerado por `etl/03_gerar_seed.py`.
