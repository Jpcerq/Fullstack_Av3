# ETL — dados oficiais → Supabase

Pipeline reproduzível em Python que baixa as bases oficiais, calcula os indicadores e gera o
SQL de carga do Supabase.

```
IBGE / EPE / IPEA ──01_download──▶ data/raw/ ──02_transformar──▶ data/processed/ ──03_gerar_seed──▶ supabase/seed.sql
```

| Script | O que faz | Saída |
|---|---|---|
| `01_download.py` | Baixa os 26 arquivos oficiais (Censo 2022 por bairro, município e setor; malhas; EPE) e consulta a API do Atlas IVS | `data/raw/` (fora do Git, ~270 MB) |
| `02_transformar.py` | Lê os CSV/XLSX/GPKG, padroniza variáveis, trata sigilo (`X`) e ausências, valida códigos IBGE e somas, calcula os indicadores e o IEVS | `data/processed/*.csv`, `geometrias.geojson`, `docs/relatorio-qualidade.md` |
| `03_gerar_seed.py` | Gera o SQL idempotente de carga (fontes, indicadores, territórios, geometrias, observações e análises) | `supabase/seed.sql` |

Arquivos de apoio: `config.py` (URLs, códigos dos territórios, data de acesso), `indicadores.py`
(dicionário com fórmula, classificação e limitações) e `analises.py` (respostas do desafio analítico).

## Como rodar

```bash
cd etl
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
python 01_download.py
python 02_transformar.py   # ~3 min (lê os arquivos por setor do Brasil inteiro)
python 03_gerar_seed.py
```

## Saídas processadas (versionadas)

| Arquivo | Conteúdo |
|---|---|
| `territorios.csv` | Bahia, Salvador, 2 bairros, 172 setores censitários e 8 UDHs do IPEA |
| `fontes.csv` | 10 fontes com URL, arquivo e data de acesso |
| `indicadores.csv` | 42 indicadores (observado / derivado / proxy) |
| `observacoes.csv` | 1.765 observações (território × indicador × fonte × ano) |
| `ievs_bairros_salvador.csv` | IEVS exploratório dos 167 bairros de Salvador usados na normalização |
| `ievs_sensibilidade.csv` | Testes de sensibilidade do IEVS (5 cenários de peso + normalização por percentil) |
| `geometrias.geojson` | Polígonos simplificados dos 2 bairros e dos 172 setores |

## Decisões metodológicas

- **Beiru × Tancredo Neves:** no Censo 2022 o bairro oficial é um só, `Beiru / Tancredo Neves`
  (código 2927408018). Confirmado nos agregados e na malha de bairros.
- **Dados estaduais (EPE)** ficam apenas no território Bahia, nunca nos bairros.
- **IVS (IPEA)** só existe por município e UDH (base 2010); as UDHs foram ligadas aos bairros pelo
  nome, como contexto.
- **Energia elétrica no domicílio:** os agregados do Censo 2022 não trazem essa variável; a
  vulnerabilidade energética local é discutida por proxies (renda, ocupação em favela/comunidade
  urbana, entorno).
- **Renda:** os agregados só publicam média e mediana do responsável; a mediana é exatamente
  1 salário mínimo em muitos bairros, por isso o IEVS usa a renda média (em log).
