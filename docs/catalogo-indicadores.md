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
| 12 | Econômica | Rendimento médio do responsável pelo domicílio | IBGE — Censo 2022 | Bairro/setor | 2022 | Observado | — | ⚠️ |
| 13 | Econômica | Concentração de baixa renda | IBGE — Censo 2022 | Bairro/setor | 2022 | Derivado | responsáveis até ½ ou 1 salário mínimo ÷ total × 100 (corte a definir) | ⚠️ |
| 14 | Urbana | Iluminação pública, pavimentação e arborização no entorno | IBGE — Censo 2022 (entorno) | Bairro/setor | 2022 | Observado | — | ⚠️ |
| 15 | Social | IVS e subíndices (infraestrutura, capital humano, renda e trabalho) | IPEA — Atlas IVS | Município/UDH | a confirmar | Observado | não publicado por bairro | ⚠️ |
| 16 | Energética | Existência de energia elétrica no domicílio | IBGE — Censo 2022 | Bairro | 2022 | Observado | confirmar se o tema foi investigado em 2022 | ⚠️ |
| 17 | Energética | Consumo residencial de energia elétrica — Bahia (MWh) | EPE — `Dados brutos.xlsx` | Estado | série anual | Observado | contexto estadual | ✅ |
| 18 | Energética | Consumidores residenciais — Bahia | EPE — `Dados brutos.xlsx` | Estado | série anual | Observado | contexto estadual | ✅ |
| 19 | Energética | Consumo médio residencial por consumidor — Bahia (kWh/mês) | EPE — `Dados brutos.xlsx` | Estado | série anual | Derivado | consumo (kWh) ÷ consumidores ÷ 12 | ✅ |
| 20 | Socioenergética | Associação entre baixa renda e condições de moradia | Indicadores 9–13 | Bairro | 2022 | Proxy | depende dos indicadores ⚠️ 12–13; não comprova pobreza energética | ⚠️ |

**Total:** 20 indicadores candidatos, 13 com arquivo localizado.

## Limitações já identificadas

- Baixa renda **não** comprova pobreza energética de uma família.
- Iluminação pública **não** mede a continuidade ou a qualidade do fornecimento residencial.
- Dados da EPE são estaduais e **não** podem ser replicados como observações de bairro.
- O IVS (IPEA) não está na escala de bairro do IBGE.
