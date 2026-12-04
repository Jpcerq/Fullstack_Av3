# Catálogo de fontes oficiais

Levantamento inicial das bases públicas utilizadas no observatório.
Data da verificação: **28/11/2026**; atualizado em **04/12/2026** durante o ETL.

## 1. IBGE — Censo Demográfico 2022

**Agregados por setores censitários**
<https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios/>

Escalas disponíveis na pasta: bairro, distrito, município, setor e subdistrito (CSV e XLSX).

Arquivos localizados em `Agregados_por_Bairro_csv/`:

| Arquivo | Tema |
|---|---|
| `Agregados_por_bairros_basico_BR_20260520.zip` | População, domicílios e variáveis básicas |
| `Agregados_por_bairros_demografia_BR.zip` | Sexo e idade |
| `Agregados_por_bairros_alfabetizacao_BR.zip` | Alfabetização |
| `Agregados_por_bairros_cor_ou_raca_BR.zip` | Cor ou raça |
| `Agregados_por_bairros_caracteristicas_domicilio1_BR_20261021.zip` | Características dos domicílios (parte 1) |
| `Agregados_por_bairros_caracteristicas_domicilio2_BR_20250417.zip` | Características dos domicílios (parte 2) |
| `Agregados_por_bairros_caracteristicas_domicilio3_BR_20250417.zip` | Características dos domicílios (parte 3) |
| `Agregados_por_bairros_parentesco_BR.zip` | Relação de parentesco |
| `Agregados_por_bairros_obitos_BR.zip` | Óbitos |

Arquivos de apoio:

| Arquivo | Uso |
|---|---|
| `dicionario_de_dados_agregados_por_setores_censitarios_20261113.xlsx` | Dicionário das variáveis (códigos `V0001`, ...) |
| `malha_com_atributos/bairros/` (`shp/` e `gpkg/`) | Limites oficiais dos bairros para o mapa |
| `malha_com_atributos/setores/` | Limites dos setores censitários |
| `malha_com_atributos/Dicionario_de_dados_malha_agregados.xlsx` | Dicionário da malha |

Página do Censo 2022: <https://www.ibge.gov.br/estatisticas/sociais/populacao/22827-censo-demografico-2022.html>

**Rendimento e entorno** (localizados em 04/12/2026, em pastas próprias do Censo 2022):

| Pasta | Arquivos usados | Tema |
|---|---|---|
| `Agregados_por_Setores_Censitarios_Rendimento_do_Responsavel/` | `Agregados_por_{bairros,municipios,setores}_renda_responsavel_BR_20260508_csv.zip` | Rendimento médio e mediano do responsável (V06001–V06006) |
| `Agregados_por_Setores_Censitarios_Caracteristicas_urbanisticas_do_entorno_dos_domicilios/` | `Agregados_por_{bairros,municipios,setores}_entorno_domicílios_BR.zip` | Iluminação pública, pavimentação, calçada, bueiro, arborização (V05000–V05034) |

Observações: o rendimento é publicado só como média e mediana (sem faixas). Os agregados do
Censo 2022 **não** trazem variável de existência de energia elétrica no domicílio.

**Equivalência Beiru × Tancredo Neves:** nos agregados e na malha do Censo 2022 o bairro
oficial é um só, `Beiru / Tancredo Neves`, código **2927408018** (Pernambués: **2927408117**).

## 2. IPEA — Atlas da Vulnerabilidade Social

<http://ivs.ipea.gov.br/>

- Índice de Vulnerabilidade Social (IVS) e subíndices: Infraestrutura Urbana, Capital Humano,
  Renda e Trabalho.
- **Escala confirmada:** município e UDH (Unidade de Desenvolvimento Humano), base Censo
  2010 (também há 2000). Não há IVS por bairro do IBGE.
- Coleta: API pública usada pela tela *Consulta → Tabela* do site
  (`POST https://ivs.ipea.gov.br/api/api/getgrid`), automatizada em `etl/01_download.py`.
- UDHs ligadas aos bairros pelo nome: 3 de Beiru/Tancredo Neves e 5 de Pernambués
  (lista em `etl/config.py`). A correspondência é aproximada e serve só como contexto.

## 3. EPE — Anuário Estatístico de Energia Elétrica

<https://www.epe.gov.br/pt/publicacoes-dados-abertos/dados-abertos/dados-do-anuario-estatistico-de-energia-eletrica>

- Arquivo localizado na página: `Dados brutos.xlsx` (mensal, 2011–2025, por UF, classe, subclasse
  Baixa Renda e faixa de consumo).
- Dados de consumo e número de consumidores por classe (incluindo residencial).
- Escala: **estadual** (Bahia). Não existe recorte por bairro — os valores servem apenas como
  contexto e **não** devem ser atribuídos aos bairros.
