# Relatório de qualidade dos dados (ETL)

Gerado automaticamente por `etl/02_transformar.py` em 2026-12-04.

Tratamentos aplicados:

- CSVs do IBGE lidos com codificação latin-1, separador `;` e vírgula decimal.
- Células com `X` (sigilo estatístico) e `.` convertidas para nulo; observações nulas são
  gravadas com o campo `observacao` explicando a ausência (não são substituídas por zero).
- Chaves de setor padronizadas (`setor`, `CD_setor` → `CD_SETOR`).
- Dados da EPE: apenas anos com 12 meses; consumidores medidos em dezembro.
- Dados estaduais (EPE) gravados somente no território **Bahia**; nunca replicados nos bairros.
- IVS (IPEA) gravado no município e nas UDHs, nunca como valor de bairro.

## Leitura dos arquivos

- `bairro_basico`: 17,576 linhas, 9 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `bairro_demografia`: 17,576 linhas, 36 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `bairro_alfabetizacao`: 17,576 linhas, 362 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `bairro_domicilio1`: 17,576 linhas, 89 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `bairro_domicilio2`: 17,576 linhas, 406 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `bairro_cor_ou_raca`: 17,576 linhas, 95 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `bairro_renda`: 17,378 linhas, 6 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `bairro_entorno`: 17,576 linhas, 35 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `municipio_basico`: 5,570 linhas, 9 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `municipio_demografia`: 5,570 linhas, 36 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `municipio_alfabetizacao`: 5,570 linhas, 362 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `municipio_domicilio1`: 5,570 linhas, 89 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `municipio_domicilio2`: 5,570 linhas, 406 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `municipio_cor_ou_raca`: 5,570 linhas, 95 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `municipio_renda`: 5,570 linhas, 6 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- `municipio_entorno`: 5,570 linhas, 35 variáveis, 0 células sigilosas ('X') em todo o arquivo.

## Validação de códigos e consistência

- Códigos IBGE dos bairros encontrados nos arquivos: 2927408018, 2927408117 ✔
- Bairros de Salvador nos agregados: 170.
- [bairros-alvo] Σ formas de abastecimento de água (V00111–V00118) vs DPPO (V00001): maior diferença relativa 0.19% (mediana 0.18%; 2 de 2 territórios até 1%).
- [bairros-alvo] com + sem banheiro exclusivo (V00494+V00495) vs DPPO: maior diferença relativa 0.12% (mediana 0.11%; 2 de 2 territórios até 1%).
- [bairros-alvo] Σ faixas etárias (V01031–V01041) vs moradores (V01006): maior diferença relativa 0.01% (mediana 0.01%; 2 de 2 territórios até 1%).
- [bairros-alvo] moradores em DPPO (V01006) ≤ população total (V0001): 2 de 2 conferem.
- [bairros-alvo] territórios com alguma variável ausente: 0 de 2.
- [todos os bairros de Salvador] Σ formas de abastecimento de água (V00111–V00118) vs DPPO (V00001): maior diferença relativa 1.71% (mediana 0.22%; 167 de 169 territórios até 1%).
- [todos os bairros de Salvador] com + sem banheiro exclusivo (V00494+V00495) vs DPPO: maior diferença relativa 0.83% (mediana 0.09%; 169 de 169 territórios até 1%).
- [todos os bairros de Salvador] Σ faixas etárias (V01031–V01041) vs moradores (V01006): maior diferença relativa 6.25% (mediana 0.01%; 168 de 169 territórios até 1%).
- [todos os bairros de Salvador] moradores em DPPO (V01006) ≤ população total (V0001): 169 de 169 conferem.
- [todos os bairros de Salvador] territórios com alguma variável ausente: 1 de 170.
- [município de Salvador] Σ formas de abastecimento de água (V00111–V00118) vs DPPO (V00001): maior diferença relativa 0.25% (mediana 0.25%; 1 de 1 territórios até 1%).
- [município de Salvador] com + sem banheiro exclusivo (V00494+V00495) vs DPPO: maior diferença relativa 0.10% (mediana 0.10%; 1 de 1 territórios até 1%).
- [município de Salvador] Σ faixas etárias (V01031–V01041) vs moradores (V01006): maior diferença relativa 0.02% (mediana 0.02%; 1 de 1 territórios até 1%).
- [município de Salvador] moradores em DPPO (V01006) ≤ população total (V0001): 1 de 1 conferem.
- [município de Salvador] territórios com alguma variável ausente: 0 de 1.
- Σ população dos bairros de Salvador = 2,417,678; população do município = 2,417,678 (diferença 0).

## Indicadores calculados

- IEVS calculado para 167 bairros de Salvador (população ≥ 500 e sem dados ausentes).
- `epe_dados_brutos.xlsx`: 423,751 linhas, período 20110101–20251201.
- EPE Bahia residencial: 4,338 linhas; tipos de consumidor: ['Cativo'].
- IPEA IVS: 9 territórios retornados pela API (Salvador + 8 UDHs), ano 2010.
- Malha de setores: 4545 setores em Salvador.
- Setores dos dois bairros: 172 (Pernambués: 100, Beiru/Tancredo Neves: 72).
- `setor_renda`: 458,772 linhas, 6 variáveis, 53,424 células sigilosas ('X') em todo o arquivo.
- `setor_domicilio2`: 458,772 linhas, 406 variáveis, 16,463,491 células sigilosas ('X') em todo o arquivo.
- `setor_entorno`: 340,965 linhas, 35 variáveis, 49,630 células sigilosas ('X') em todo o arquivo.
- Setores: 5 percentuais acima de 100% (controle de divulgação) limitados a 100%.
- Setores — valores ausentes/sigilosos por indicador: populacao: 0, densidade: 0, renda_media_responsavel: 1, renda_mediana_responsavel: 1, pct_esgoto_adequado: 20, pct_sem_banheiro: 33, pct_iluminacao_publica: 3, pct_via_pavimentada: 3, pct_arborizacao: 3.

## Saídas

- Observações geradas: 1,765 (duplicadas: 0); nulas: 64.
- Percentuais fora de 0–100: 0.
- `bairro_basico`: 17,576 linhas, 9 variáveis, 0 células sigilosas ('X') em todo o arquivo.
- Geometrias: 174 polígonos (2 bairros + setores), simplificados com tolerância de ~3 m.
