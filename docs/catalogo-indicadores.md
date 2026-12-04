# Catálogo de indicadores candidatos

Classificação obrigatória:

- **Observado** — valor publicado diretamente pela fonte oficial para o território e período.
- **Derivado** — cálculo sobre variáveis oficiais, com fórmula documentada.
- **Proxy** — aproximação de um fenômeno não medido diretamente; exige justificativa e limitações.

Status de disponibilidade (verificação em 28/11/2026):

- ✅ **Arquivo localizado** — o arquivo da fonte foi encontrado; os códigos exatos das variáveis
  serão confirmados no dicionário de dados durante o ETL.
- ⚠️ **A investigar** — o tema não foi encontrado no local esperado; precisa de nova busca.

| # | Dimensão | Indicador | Fonte / arquivo | Escala | Ano | Classificação | Fórmula / observação | Status |
|---|---|---|---|---|---|---|---|---|
| 1 | Demográfica | População residente | IBGE — `basico` | Bairro | 2022 | Observado | — | ✅ |
| 2 | Demográfica | Domicílios particulares permanentes ocupados | IBGE — `basico` | Bairro | 2022 | Observado | — | ✅ |
| 3 | Demográfica | Média de moradores por domicílio | IBGE — `basico` | Bairro | 2022 | Derivado | população em domicílios ÷ domicílios ocupados | ✅ |
| 4 | Demográfica | Densidade demográfica (hab/km²) | IBGE — `basico` + malha de bairros | Bairro | 2022 | Derivado | população ÷ área do polígono (km²) | ✅ |
| 5 | Demográfica | Composição etária (% 0–14, 15–64, 65+) | IBGE — `demografia` | Bairro | 2022 | Derivado | pessoas na faixa ÷ população × 100 | ✅ |
| 6 | Demográfica | Razão de dependência | IBGE — `demografia` | Bairro | 2022 | Derivado | (0–14 + 65+) ÷ (15–64) × 100 | ✅ |
| 7 | Social | Taxa de alfabetização (15 anos ou mais) | IBGE — `alfabetizacao` | Bairro | 2022 | Derivado | alfabetizados 15+ ÷ pessoas 15+ × 100 | ✅ |
| 8 | Social | Composição por cor ou raça | IBGE — `cor_ou_raca` | Bairro | 2022 | Derivado | pessoas do grupo ÷ população × 100 | ✅ |
| 9 | Habitacional | % domicílios com água da rede geral | IBGE — `caracteristicas_domicilio` | Bairro | 2022 | Derivado | domicílios com rede geral ÷ domicílios × 100 | ✅ |
| 10 | Habitacional | % domicílios com esgotamento adequado | IBGE — `caracteristicas_domicilio` | Bairro | 2022 | Derivado | (rede geral/pluvial + fossa ligada à rede) ÷ domicílios × 100 | ✅ |
| 11 | Habitacional | % domicílios com lixo coletado | IBGE — `caracteristicas_domicilio` | Bairro | 2022 | Derivado | domicílios com coleta ÷ domicílios × 100 | ✅ |
| 12 | Econômica | Rendimento médio e mediano do responsável pelo domicílio | IBGE — `renda_responsavel` | Bairro/setor | 2022 | Observado | V06004 / V06006 | ✅ |
| 13 | Econômica | Concentração de baixa renda | IBGE — `renda_responsavel` | Bairro/setor | 2022 | Derivado | mediana ÷ salário mínimo de 2022 (sem faixas de renda publicadas) | ✅ |
| 14 | Urbana | Iluminação pública, pavimentação, calçada, bueiro e arborização no entorno | IBGE — `entorno_domicílios` | Bairro/setor | 2022 | Derivado | V050xx ÷ V05000 × 100 | ✅ |
| 15 | Social | IVS e subíndices (infraestrutura, capital humano, renda e trabalho) | IPEA — Atlas IVS | Município/UDH | 2010 | Observado | não publicado por bairro | ✅ |
| 16 | Energética | Existência de energia elétrica no domicílio | IBGE — Censo 2022 | Bairro | 2022 | Observado | não consta nos agregados de 2022 | ❌ |
| 17 | Energética | Consumo residencial de energia elétrica — Bahia (MWh) | EPE — `Dados brutos.xlsx` | Estado | série anual | Observado | contexto estadual | ✅ |
| 18 | Energética | Consumidores residenciais — Bahia | EPE — `Dados brutos.xlsx` | Estado | série anual | Observado | contexto estadual | ✅ |
| 19 | Energética | Consumo médio residencial por consumidor — Bahia (kWh/mês) | EPE — `Dados brutos.xlsx` | Estado | série anual | Derivado | consumo (kWh) ÷ consumidores ÷ 12 | ✅ |
| 20 | Socioenergética | IEVS exploratório (renda, habitação, entorno) | Indicadores 9–14 | Bairro | 2022 | Proxy | min–máx entre os bairros de Salvador; não comprova pobreza energética | ✅ |

**Total:** 20 indicadores candidatos, 19 com disponibilidade verificada (o nº 16 não existe nos agregados de 2022).
A versão implementada tem **42 indicadores** — o dicionário completo está em `etl/indicadores.py` e na tela *Metodologia e fontes*.

## Limitações já identificadas

- Baixa renda **não** comprova pobreza energética de uma família.
- Iluminação pública **não** mede a continuidade ou a qualidade do fornecimento residencial.
- Dados da EPE são estaduais e **não** podem ser replicados como observações de bairro.
- O IVS (IPEA) não está na escala de bairro do IBGE.
