# Catálogo de fontes oficiais

Levantamento inicial das bases públicas utilizadas no observatório.
Data da verificação: **28/11/2026**.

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

> **Atenção:** não foram encontrados arquivos de **rendimento** nem de **características do
> entorno** (iluminação pública, pavimentação, arborização) na pasta de agregados por bairro.
> Esses temas precisam ser procurados em outras publicações do Censo 2022 antes do ETL.

## 2. IPEA — Atlas da Vulnerabilidade Social

<http://ivs.ipea.gov.br/>

- Índice de Vulnerabilidade Social (IVS) e subíndices: Infraestrutura Urbana, Capital Humano,
  Renda e Trabalho.
- **A confirmar:** a escala publicada para Salvador (município ou Unidade de Desenvolvimento
  Humano — UDH) e o ano de referência. O IVS não é publicado por bairro do IBGE; qualquer
  associação com Beiru/Tancredo Neves e Pernambués precisa ser justificada.

## 3. EPE — Anuário Estatístico de Energia Elétrica

<https://www.epe.gov.br/pt/publicacoes-dados-abertos/dados-abertos/dados-do-anuario-estatistico-de-energia-eletrica>

- Arquivo localizado na página: `Dados brutos.xlsx`.
- Dados de consumo e número de consumidores por classe (incluindo residencial).
- Escala: **estadual** (Bahia). Não existe recorte por bairro — os valores servem apenas como
  contexto e **não** devem ser atribuídos aos bairros.
