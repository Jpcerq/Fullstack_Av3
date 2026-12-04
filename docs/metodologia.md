# Cuidados metodológicos

## Eixo da comparação

O **Censo 2022 (IBGE)** é o eixo principal da comparação entre os bairros. IPEA e EPE entram
apenas como complemento, nas escalas em que são efetivamente publicados, evitando inferências
geográficas indevidas.

## Escala geográfica

| Fonte | Escala publicada | Como usar |
|---|---|---|
| IBGE — Censo 2022 | Bairro e setor censitário | Comparação direta entre os bairros |
| IPEA — IVS | Município / UDH (base Censo 2010) | Contexto social; não converter em valor de bairro |
| EPE — Anuário | Estado (Bahia) | Contexto energético; nunca atribuir aos bairros |

## Beiru × Tancredo Neves

O nome popular **Beiru** e o nome oficial **Tancredo Neves** se referem ao mesmo território.
Verificação feita em 04/12/2026:

- [x] Código na malha e nos agregados do Censo 2022: **2927408018**
- [x] Nome oficial no IBGE: **"Beiru / Tancredo Neves"** (um único bairro, com os dois nomes)
- [x] Limites oficiais: 1,64 km², 72 setores censitários
- [x] Pernambués: código **2927408117**, 3,21 km², 100 setores censitários
- No IPEA (UDHs de 2010) o nome aparece como "Beiru-Tancredo Neves" em 3 UDHs.

## Registro de cada dado

Cada valor armazenado deve preservar:

- território (com código IBGE quando existir);
- indicador e unidade;
- fonte (instituição, arquivo, URL e data de acesso);
- ano de referência;
- classificação (observado, derivado ou proxy).

## Tratamento aplicado

- Valores suprimidos por sigilo (ex.: `X`) serão tratados como ausentes, nunca como zero.
- Percentuais são calculados apenas quando numerador e denominador vêm do mesmo tema e ano.
- O IBGE aplica controle de divulgação: somas de categorias diferem levemente dos totais (até ~0,2%
  nos bairros estudados). Nos setores, percentuais acima de 100% por esse motivo são limitados a 100%.
  Detalhes em `relatorio-qualidade.md`.
- Toda fórmula de indicador derivado será registrada na tabela de indicadores.

## IEVS exploratório

Índice Exploratório de Vulnerabilidade Socioenergética — **não é oficial nem validado** como medida
de pobreza energética.

- **Universo de normalização:** os 167 bairros de Salvador com população ≥ 500 e sem dados ausentes.
- **Variáveis** (todas orientadas para "maior = mais vulnerável"), normalizadas min–máx:
  - Renda: 1 − log da renda média do responsável (a mediana vale 1 salário mínimo em boa parte
    dos bairros e não diferencia);
  - Habitação: % sem esgotamento adequado, % sem banheiro exclusivo, média de moradores;
  - Entorno urbano: % sem iluminação pública, % sem via pavimentada, % sem arborização.
- **Pesos:** média simples das variáveis de cada dimensão; IEVS = média das 3 dimensões.
- **Sensibilidade** (`etl/data/processed/ievs_sensibilidade.csv`):

| Cenário | Beiru/Tancredo Neves | Pernambués |
|---|---|---|
| Base (1/3 cada) | 85º | 121º |
| Renda 50% | 96º | 117º |
| Habitação 50% | 90º | 123º |
| Entorno 50% | 72º | 123º |
| Sem entorno | 102º | 116º |
| Normalização por percentil | 78º | 120º |

Posição entre 167 bairros (1º = mais vulnerável). Em todos os cenários Beiru/Tancredo Neves é mais
vulnerável que Pernambués; os dois ficam na metade menos vulnerável ou no meio da distribuição de
Salvador, porque os serviços básicos são quase universais nos dois bairros.
