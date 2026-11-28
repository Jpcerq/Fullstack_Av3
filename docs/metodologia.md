# Cuidados metodológicos

## Eixo da comparação

O **Censo 2022 (IBGE)** é o eixo principal da comparação entre os bairros. IPEA e EPE entram
apenas como complemento, nas escalas em que são efetivamente publicados, evitando inferências
geográficas indevidas.

## Escala geográfica

| Fonte | Escala publicada | Como usar |
|---|---|---|
| IBGE — Censo 2022 | Bairro e setor censitário | Comparação direta entre os bairros |
| IPEA — IVS | Município / UDH (a confirmar) | Contexto social; não converter em valor de bairro |
| EPE — Anuário | Estado (Bahia) | Contexto energético; nunca atribuir aos bairros |

## Beiru × Tancredo Neves

O nome popular **Beiru** e o nome oficial **Tancredo Neves** se referem ao mesmo território, mas
isso precisa ser confirmado nas bases e malhas oficiais antes do ETL:

- [ ] Localizar o(s) código(s) do bairro na malha de bairros do IBGE (Salvador — 2927408)
- [ ] Verificar se o nome na malha é "Tancredo Neves", "Beiru" ou ambos
- [ ] Conferir se os limites oficiais coincidem com o território estudado
- [ ] Fazer a mesma verificação para Pernambués

## Registro de cada dado

Cada valor armazenado deve preservar:

- território (com código IBGE quando existir);
- indicador e unidade;
- fonte (instituição, arquivo, URL e data de acesso);
- ano de referência;
- classificação (observado, derivado ou proxy).

## Tratamento previsto

- Valores suprimidos por sigilo (ex.: `X`) serão tratados como ausentes, nunca como zero.
- Percentuais serão calculados apenas quando numerador e denominador vierem do mesmo arquivo e
  ano.
- Toda fórmula de indicador derivado será registrada na tabela de indicadores.
