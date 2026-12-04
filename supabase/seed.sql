-- Carga do Observatório de Vulnerabilidade Socioenergética de Salvador
-- Gerado por etl/03_gerar_seed.py — NÃO editar à mão. Rode depois das migrations.
begin;

delete from public.observacoes;
delete from public.analyses;
delete from public.territories;
delete from public.indicadores;
delete from public.fontes;

-- Fontes
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ibge_basico', 'IBGE', 'Censo 2022 — Agregados por bairro/setor: Básico', 'https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios/Agregados_por_Bairro_csv/Agregados_por_bairros_basico_BR_20260520.zip', 'Agregados_por_bairros_basico_BR_20260520.zip; malha_com_atributos (AREA_KM2)', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ibge_demografia', 'IBGE', 'Censo 2022 — Agregados: Demografia (sexo e idade)', 'https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios/Agregados_por_Bairro_csv/Agregados_por_bairros_demografia_BR.zip', 'Agregados_por_bairros_demografia_BR.zip', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ibge_alfabetizacao', 'IBGE', 'Censo 2022 — Agregados: Alfabetização', 'https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios/Agregados_por_Bairro_csv/Agregados_por_bairros_alfabetizacao_BR.zip', 'Agregados_por_bairros_alfabetizacao_BR.zip', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ibge_cor_raca', 'IBGE', 'Censo 2022 — Agregados: Cor ou raça', 'https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios/Agregados_por_Bairro_csv/Agregados_por_bairros_cor_ou_raca_BR.zip', 'Agregados_por_bairros_cor_ou_raca_BR.zip', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ibge_domicilio', 'IBGE', 'Censo 2022 — Agregados: Características dos domicílios (partes 1 e 2)', 'https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios/Agregados_por_Bairro_csv/Agregados_por_bairros_caracteristicas_domicilio2_BR_20250417.zip', 'Agregados_por_*_caracteristicas_domicilio1/2_BR.zip', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ibge_renda', 'IBGE', 'Censo 2022 — Agregados: Rendimento do responsável', 'https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios_Rendimento_do_Responsavel/Agregados_por_bairros_renda_responsavel_BR_20260508_csv.zip', 'Agregados_por_*_renda_responsavel_BR_20260508_csv.zip', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ibge_entorno', 'IBGE', 'Censo 2022 — Agregados: Características urbanísticas do entorno dos domicílios', 'https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios_Caracteristicas_urbanisticas_do_entorno_dos_domicilios/Agregados_por_Bairro_csv/Agregados_por_bairros_entorno_domic%c3%adlios_BR.zip', 'Agregados_por_*_entorno_domicílios_BR.zip', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ibge_malha', 'IBGE', 'Censo 2022 — Malha de setores censitários (favelas e comunidades urbanas)', 'https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022/Agregados_por_Setores_Censitarios/malha_com_atributos/setores/gpkg/UF/BA/BA_setores_CD2022.gpkg', 'BA_setores_CD2022.gpkg', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('epe_anuario', 'EPE', 'Anuário Estatístico de Energia Elétrica — Dados brutos (consumo e consumidores por UF e classe)', 'https://www.epe.gov.br/sites-pt/publicacoes-dados-abertos/dados-abertos/Documents/Dados%20brutos.xlsx', 'Dados brutos.xlsx', '2026-12-04');
insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values ('ipea_ivs', 'IPEA', 'Atlas da Vulnerabilidade Social — IVS por município e UDH (Censo 2010)', 'https://ivs.ipea.gov.br/#/consulta-tabela', 'API getgrid (ipea_ivs.json)', '2026-12-04');

-- Indicadores
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('populacao', 'População residente', 'Total de pessoas residentes.', 'pessoas', 'Total de pessoas residentes.', 'demografica', 'observado', 'V0001', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('domicilios_ocupados', 'Domicílios particulares ocupados', 'Domicílios particulares permanentes e improvisados ocupados.', 'domicílios', 'Domicílios particulares permanentes e improvisados ocupados.', 'demografica', 'observado', 'V0007 (DPPO + DPIO)', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('media_moradores', 'Média de moradores por domicílio', 'Média de moradores em domicílios particulares ocupados.', 'pessoas/domicílio', 'Média de moradores em domicílios particulares ocupados.', 'demografica', 'observado', 'V0005', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('area_km2', 'Área do território', 'Área do polígono oficial.', 'km²', 'Área do polígono oficial.', 'demografica', 'observado', 'AREA_KM2 (malha do Censo 2022)', 'Área total do polígono, incluindo áreas não residenciais.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('densidade', 'Densidade demográfica', 'Pessoas por km² de área do território.', 'hab/km²', 'Pessoas por km² de área do território.', 'demografica', 'derivado', 'V0001 ÷ AREA_KM2', 'Usa a área total; áreas verdes e não residenciais reduzem a densidade aparente.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_0_14', 'População de 0 a 14 anos', 'Participação de crianças e adolescentes na população.', '%', 'Participação de crianças e adolescentes na população.', 'demografica', 'derivado', '(V01031+V01032+V01033) ÷ V01006 × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_15_59', 'População de 15 a 59 anos', 'Participação da população em idade ativa.', '%', 'Participação da população em idade ativa.', 'demografica', 'derivado', '(V01034 a V01039) ÷ V01006 × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_60_mais', 'População de 60 anos ou mais', 'Participação de idosos na população.', '%', 'Participação de idosos na população.', 'demografica', 'derivado', '(V01040+V01041) ÷ V01006 × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('razao_dependencia', 'Razão de dependência', 'Pessoas em idades dependentes para cada 100 em idade ativa.', 'por 100 pessoas de 15–59', 'Pessoas em idades dependentes para cada 100 em idade ativa.', 'demografica', 'derivado', '(0–14 + 60 ou mais) ÷ (15–59) × 100', 'Os agregados por bairro só trazem a faixa ''60 a 69'' e ''70 ou mais'', por isso o corte é 60 anos (e não 65).');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('taxa_alfabetizacao', 'Taxa de alfabetização (15 anos ou mais)', 'Pessoas de 15 anos ou mais que sabem ler e escrever.', '%', 'Pessoas de 15 anos ou mais que sabem ler e escrever.', 'social', 'derivado', 'V00900 ÷ (V00900 + V00901) × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_pretos_pardos', 'População preta ou parda', 'Participação de pessoas pretas e pardas na população.', '%', 'Participação de pessoas pretas e pardas na população.', 'social', 'derivado', '(V01318 + V01320) ÷ (V01317+V01318+V01319+V01320+V01321) × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE. Indicador de composição, não de vulnerabilidade em si.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_pop_fcu', 'População em favelas e comunidades urbanas', 'Participação da população residente em setores classificados pelo IBGE como Favela ou Comunidade Urbana (FCU).', '%', 'Participação da população residente em setores classificados pelo IBGE como Favela ou Comunidade Urbana (FCU).', 'social', 'derivado', 'Σ V0001 dos setores com código de FCU ÷ Σ V0001 dos setores do território × 100', 'Classificação de setor inteiro; não identifica domicílios individualmente.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('renda_media_responsavel', 'Rendimento médio do responsável', 'Rendimento nominal médio mensal das pessoas responsáveis com rendimento (domicílios particulares permanentes ocupados).', 'R$/mês', 'Rendimento nominal médio mensal das pessoas responsáveis com rendimento (domicílios particulares permanentes ocupados).', 'economica', 'observado', 'V06004', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE. Valor nominal de 2022; considera só responsáveis com rendimento; não é renda domiciliar per capita.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('renda_mediana_responsavel', 'Rendimento mediano do responsável', 'Rendimento nominal mediano mensal das pessoas responsáveis com rendimento.', 'R$/mês', 'Rendimento nominal mediano mensal das pessoas responsáveis com rendimento.', 'economica', 'observado', 'V06006', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE. Menos sensível a valores extremos que a média.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('renda_mediana_sm', 'Rendimento mediano do responsável em salários mínimos', 'Mediana do rendimento do responsável expressa em salários mínimos de 2022.', 'salários mínimos', 'Mediana do rendimento do responsável expressa em salários mínimos de 2022.', 'economica', 'derivado', 'V06006 ÷ 1.212 (salário mínimo de 2022)', 'Os agregados não publicam faixas de rendimento por bairro; a concentração de baixa renda é aproximada pela mediana.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('razao_media_mediana', 'Razão entre renda média e mediana', 'Quanto maior que 1, mais a média é puxada por rendimentos altos (proxy de desigualdade interna).', 'razão', 'Quanto maior que 1, mais a média é puxada por rendimentos altos (proxy de desigualdade interna).', 'economica', 'proxy', 'V06004 ÷ V06006', 'Proxy simples de assimetria; não substitui o índice de Gini.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_agua_rede', 'Domicílios com água da rede geral', 'Domicílios particulares permanentes ocupados (DPPO) abastecidos pela rede geral.', '%', 'Domicílios particulares permanentes ocupados (DPPO) abastecidos pela rede geral.', 'habitacional', 'derivado', 'V00111 ÷ DPPO × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE. Não mede intermitência do abastecimento.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_esgoto_adequado', 'Domicílios com esgotamento adequado', 'Esgoto ligado à rede geral/pluvial ou fossa séptica ligada à rede.', '%', 'Esgoto ligado à rede geral/pluvial ou fossa séptica ligada à rede.', 'habitacional', 'derivado', '(V00309 + V00310) ÷ DPPO × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE. Rede pluvial é contada junto com a rede geral, como publicado pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_lixo_coletado', 'Domicílios com lixo coletado', 'Lixo coletado no domicílio ou depositado em caçamba do serviço de limpeza.', '%', 'Lixo coletado no domicílio ou depositado em caçamba do serviço de limpeza.', 'habitacional', 'derivado', '(V00397 + V00398) ÷ DPPO × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE. Não mede frequência da coleta.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_sem_banheiro', 'Domicílios sem banheiro de uso exclusivo', 'Domicílios sem banheiro de uso exclusivo com chuveiro e vaso sanitário.', '%', 'Domicílios sem banheiro de uso exclusivo com chuveiro e vaso sanitário.', 'habitacional', 'derivado', 'V00495 ÷ DPPO × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_apartamento', 'Domicílios do tipo apartamento', 'Participação de apartamentos entre os domicílios ocupados.', '%', 'Participação de apartamentos entre os domicílios ocupados.', 'habitacional', 'derivado', 'V00049 ÷ DPPO × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_estrutura_degradada', 'Domicílios em estrutura degradada ou inacabada', 'Estrutura residencial permanente degradada ou inacabada.', '%', 'Estrutura residencial permanente degradada ou inacabada.', 'habitacional', 'derivado', 'V00052 ÷ DPPO × 100', 'Censo 2022 (data de referência 31/07/2022). Valores por bairro seguem a delimitação oficial de bairros de Salvador usada pelo IBGE.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_iluminacao_publica', 'Domicílios em face com iluminação pública', 'Domicílios cuja face de quadra tem iluminação pública.', '%', 'Domicílios cuja face de quadra tem iluminação pública.', 'urbana', 'derivado', 'V05012 ÷ V05000 × 100', 'Levantado apenas nas faces de quadra de setores urbanos selecionados para a pesquisa do entorno. Mede a existência do item na face do domicílio, não a qualidade nem a continuidade do serviço.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_via_pavimentada', 'Domicílios em face com via pavimentada', 'Domicílios cuja face de quadra tem via pavimentada.', '%', 'Domicílios cuja face de quadra tem via pavimentada.', 'urbana', 'derivado', 'V05006 ÷ V05000 × 100', 'Levantado apenas nas faces de quadra de setores urbanos selecionados para a pesquisa do entorno. Mede a existência do item na face do domicílio, não a qualidade nem a continuidade do serviço.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_calcada', 'Domicílios em face com calçada', 'Domicílios cuja face de quadra tem calçada.', '%', 'Domicílios cuja face de quadra tem calçada.', 'urbana', 'derivado', 'V05021 ÷ V05000 × 100', 'Levantado apenas nas faces de quadra de setores urbanos selecionados para a pesquisa do entorno. Mede a existência do item na face do domicílio, não a qualidade nem a continuidade do serviço.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_bueiro', 'Domicílios em face com bueiro', 'Domicílios cuja face de quadra tem bueiro/boca de lobo.', '%', 'Domicílios cuja face de quadra tem bueiro/boca de lobo.', 'urbana', 'derivado', 'V05009 ÷ V05000 × 100', 'Levantado apenas nas faces de quadra de setores urbanos selecionados para a pesquisa do entorno. Mede a existência do item na face do domicílio, não a qualidade nem a continuidade do serviço.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('pct_arborizacao', 'Domicílios em face com arborização', 'Domicílios cuja face de quadra tem ao menos uma árvore.', '%', 'Domicílios cuja face de quadra tem ao menos uma árvore.', 'urbana', 'derivado', '(V05031 + V05032 + V05033) ÷ V05000 × 100', 'Levantado apenas nas faces de quadra de setores urbanos selecionados para a pesquisa do entorno. Mede a existência do item na face do domicílio, não a qualidade nem a continuidade do serviço. Arborização é usada como proxy de conforto térmico do entorno.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('epe_consumo_residencial', 'Consumo residencial de energia elétrica — Bahia', 'Consumo anual da classe residencial (mercado cativo) na Bahia.', 'MWh/ano', 'Consumo anual da classe residencial (mercado cativo) na Bahia.', 'energetica', 'observado', 'Σ Consumo (classe Residencial, UF = BA) no ano', 'Escala estadual (Bahia). NÃO pode ser atribuído aos bairros. Inclui apenas consumidores do mercado cativo da classe residencial.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('epe_consumidores_residenciais', 'Consumidores residenciais — Bahia', 'Número de unidades consumidoras residenciais em dezembro de cada ano.', 'unidades consumidoras', 'Número de unidades consumidoras residenciais em dezembro de cada ano.', 'energetica', 'observado', 'Σ Consumidores (Residencial, BA) em dezembro', 'Escala estadual (Bahia). NÃO pode ser atribuído aos bairros. Inclui apenas consumidores do mercado cativo da classe residencial.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('epe_consumo_medio', 'Consumo médio residencial — Bahia', 'Consumo médio mensal por unidade consumidora residencial.', 'kWh/mês por consumidor', 'Consumo médio mensal por unidade consumidora residencial.', 'energetica', 'derivado', 'Σ Consumo mensal (MWh) × 1000 ÷ Σ Consumidores mensais', 'Escala estadual (Bahia). NÃO pode ser atribuído aos bairros. Inclui apenas consumidores do mercado cativo da classe residencial.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('epe_pct_baixa_renda', 'Consumidores na Tarifa Social (baixa renda) — Bahia', 'Participação das unidades consumidoras residenciais na subclasse Baixa Renda (Tarifa Social).', '%', 'Participação das unidades consumidoras residenciais na subclasse Baixa Renda (Tarifa Social).', 'energetica', 'derivado', 'Consumidores Residencial Baixa Renda ÷ Consumidores residenciais (dezembro) × 100', 'Escala estadual (Bahia). NÃO pode ser atribuído aos bairros. Inclui apenas consumidores do mercado cativo da classe residencial. Depende de cadastro (CadÚnico); não equivale ao total de famílias pobres.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('epe_consumo_medio_baixa_renda', 'Consumo médio da subclasse Baixa Renda — Bahia', 'Consumo médio mensal das unidades consumidoras na Tarifa Social.', 'kWh/mês por consumidor', 'Consumo médio mensal das unidades consumidoras na Tarifa Social.', 'energetica', 'derivado', 'Σ Consumo Baixa Renda × 1000 ÷ Σ Consumidores Baixa Renda (mensais)', 'Escala estadual (Bahia). NÃO pode ser atribuído aos bairros. Inclui apenas consumidores do mercado cativo da classe residencial.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('epe_pct_ate_100kwh', 'Consumidores residenciais com até 100 kWh/mês — Bahia', 'Proxy de baixo consumo: pode indicar restrição de uso de energia, mas também domicílios pequenos ou eficientes.', '%', 'Proxy de baixo consumo: pode indicar restrição de uso de energia, mas também domicílios pequenos ou eficientes.', 'energetica', 'proxy', 'Consumidores nas faixas 0–30 e 31–100 kWh ÷ consumidores residenciais de baixa tensão (dezembro) × 100', 'Escala estadual (Bahia). NÃO pode ser atribuído aos bairros. Inclui apenas consumidores do mercado cativo da classe residencial. Baixo consumo NÃO comprova privação energética.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ivs', 'Índice de Vulnerabilidade Social (IVS)', 'Quanto mais próximo de 1, maior a vulnerabilidade social.', 'índice (0 a 1)', 'Quanto mais próximo de 1, maior a vulnerabilidade social.', 'social', 'observado', 'Média dos três subíndices do IVS (IPEA)', 'IVS publicado pelo IPEA com base no Censo 2010, por município e por UDH (Unidade de Desenvolvimento Humano). UDHs não coincidem com bairros do IBGE; a associação é feita pelo nome e serve só como contexto.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ivs_infraestrutura', 'IVS — Infraestrutura Urbana', 'Subíndice de infraestrutura urbana do IVS.', 'índice (0 a 1)', 'Subíndice de infraestrutura urbana do IVS.', 'social', 'observado', 'Subíndice publicado pelo IPEA', 'IVS publicado pelo IPEA com base no Censo 2010, por município e por UDH (Unidade de Desenvolvimento Humano). UDHs não coincidem com bairros do IBGE; a associação é feita pelo nome e serve só como contexto.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ivs_capital_humano', 'IVS — Capital Humano', 'Subíndice de capital humano do IVS.', 'índice (0 a 1)', 'Subíndice de capital humano do IVS.', 'social', 'observado', 'Subíndice publicado pelo IPEA', 'IVS publicado pelo IPEA com base no Censo 2010, por município e por UDH (Unidade de Desenvolvimento Humano). UDHs não coincidem com bairros do IBGE; a associação é feita pelo nome e serve só como contexto.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ivs_renda_trabalho', 'IVS — Renda e Trabalho', 'Subíndice de renda e trabalho do IVS.', 'índice (0 a 1)', 'Subíndice de renda e trabalho do IVS.', 'social', 'observado', 'Subíndice publicado pelo IPEA', 'IVS publicado pelo IPEA com base no Censo 2010, por município e por UDH (Unidade de Desenvolvimento Humano). UDHs não coincidem com bairros do IBGE; a associação é feita pelo nome e serve só como contexto.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ievs', 'IEVS exploratório', 'Índice Exploratório de Vulnerabilidade Socioenergética (0 = menos vulnerável, 1 = mais vulnerável entre os bairros de Salvador).', 'índice (0 a 1)', 'Índice Exploratório de Vulnerabilidade Socioenergética (0 = menos vulnerável, 1 = mais vulnerável entre os bairros de Salvador).', 'socioenergetica', 'proxy', 'Média simples das dimensões Renda, Habitação e Entorno urbano, cada uma normalizada min–máx entre os bairros de Salvador', 'Índice exploratório da equipe, NÃO oficial e NÃO validado como medida de pobreza energética. Relativo aos bairros de Salvador; muda se a lista de variáveis ou pesos mudar (ver testes de sensibilidade).');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ievs_renda', 'IEVS — dimensão Renda', 'Componente de renda do IEVS.', 'índice (0 a 1)', 'Componente de renda do IEVS.', 'socioenergetica', 'proxy', '1 − normalização min–máx do logaritmo da renda média do responsável (a mediana não diferencia: vale exatamente 1 salário mínimo em boa parte dos bairros)', 'Ver IEVS exploratório.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ievs_habitacao', 'IEVS — dimensão Habitação', 'Componente habitacional do IEVS.', 'índice (0 a 1)', 'Componente habitacional do IEVS.', 'socioenergetica', 'proxy', 'Média da normalização min–máx de: % sem esgoto adequado, % sem banheiro exclusivo, média de moradores', 'Ver IEVS exploratório.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ievs_urbano', 'IEVS — dimensão Entorno urbano', 'Componente de entorno urbano do IEVS (inclui arborização como proxy de conforto térmico).', 'índice (0 a 1)', 'Componente de entorno urbano do IEVS (inclui arborização como proxy de conforto térmico).', 'socioenergetica', 'proxy', 'Média da normalização min–máx de: % sem iluminação pública, % sem via pavimentada, % sem arborização', 'Ver IEVS exploratório.');
insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, classificacao, formula, limitacoes) values ('ievs_posicao', 'Posição no ranking do IEVS em Salvador', 'Posição do bairro entre os bairros de Salvador.', 'posição (1 = mais vulnerável)', 'Posição do bairro entre os bairros de Salvador.', 'socioenergetica', 'derivado', 'Ordenação decrescente do IEVS entre os bairros de Salvador com dados', 'Ver IEVS exploratório.');

-- Territórios (em ordem hierárquica: estado → município → bairro → setor/UDH)
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Bahia', '29', 'estado', null, null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Salvador', '2927408', 'municipio', (select id from public.territories where codigo_ibge = '29'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Beiru/Tancredo Neves', '2927408018', 'bairro', (select id from public.territories where codigo_ibge = '2927408'), 'Beiru');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Pernambués', '2927408117', 'bairro', (select id from public.territories where codigo_ibge = '2927408'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220178', '292740805220178', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Baixa da Babilonia');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220188', '292740805220188', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220189', '292740805220189', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220190', '292740805220190', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220193', '292740805220193', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220195', '292740805220195', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220201', '292740805220201', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220202', '292740805220202', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220204', '292740805220204', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220206', '292740805220206', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220208', '292740805220208', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220209', '292740805220209', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220210', '292740805220210', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220211', '292740805220211', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220212', '292740805220212', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220213', '292740805220213', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220215', '292740805220215', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220217', '292740805220217', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220218', '292740805220218', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220220', '292740805220220', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220221', '292740805220221', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220222', '292740805220222', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220223', '292740805220223', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220224', '292740805220224', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220227', '292740805220227', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220232', '292740805220232', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220242', '292740805220242', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220243', '292740805220243', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220244', '292740805220244', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220251', '292740805220251', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220252', '292740805220252', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220253', '292740805220253', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220254', '292740805220254', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220255', '292740805220255', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220256', '292740805220256', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220258', '292740805220258', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220259', '292740805220259', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220260', '292740805220260', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220279', '292740805220279', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220280', '292740805220280', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220281', '292740805220281', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220282', '292740805220282', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220283', '292740805220283', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220290', '292740805220290', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220291', '292740805220291', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220306', '292740805220306', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220307', '292740805220307', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220308', '292740805220308', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220309', '292740805220309', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220315', '292740805220315', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220320', '292740805220320', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220321', '292740805220321', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220322', '292740805220322', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220323', '292740805220323', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220324', '292740805220324', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220325', '292740805220325', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220326', '292740805220326', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220327', '292740805220327', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220328', '292740805220328', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220383', '292740805220383', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220384', '292740805220384', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220389', '292740805220389', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220392', '292740805220392', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220393', '292740805220393', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220394', '292740805220394', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220395', '292740805220395', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220397', '292740805220397', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220398', '292740805220398', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220400', '292740805220400', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220401', '292740805220401', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220402', '292740805220402', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220404', '292740805220404', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220405', '292740805220405', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220406', '292740805220406', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220407', '292740805220407', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220408', '292740805220408', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220409', '292740805220409', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220410', '292740805220410', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220411', '292740805220411', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220412', '292740805220412', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220413', '292740805220413', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220414', '292740805220414', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220416', '292740805220416', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220418', '292740805220418', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220419', '292740805220419', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220423', '292740805220423', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220424', '292740805220424', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220425', '292740805220425', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220426', '292740805220426', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220427', '292740805220427', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220428', '292740805220428', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220429', '292740805220429', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220430', '292740805220430', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220431', '292740805220431', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220436', '292740805220436', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Cabula');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220437', '292740805220437', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Cabula');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220438', '292740805220438', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220441', '292740805220441', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220455', '292740805220455', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220457', '292740805220457', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220459', '292740805220459', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220460', '292740805220460', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220518', '292740805220518', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220519', '292740805220519', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220520', '292740805220520', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220521', '292740805220521', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220522', '292740805220522', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220523', '292740805220523', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220524', '292740805220524', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220525', '292740805220525', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220533', '292740805220533', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220534', '292740805220534', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220538', '292740805220538', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220539', '292740805220539', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220544', '292740805220544', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220545', '292740805220545', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220560', '292740805220560', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220561', '292740805220561', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220564', '292740805220564', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220578', '292740805220578', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220579', '292740805220579', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220582', '292740805220582', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220593', '292740805220593', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220595', '292740805220595', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220682', '292740805220682', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220687', '292740805220687', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220688', '292740805220688', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220689', '292740805220689', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220691', '292740805220691', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220700', '292740805220700', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220701', '292740805220701', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220702', '292740805220702', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220704', '292740805220704', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220705', '292740805220705', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220706', '292740805220706', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220707', '292740805220707', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220708', '292740805220708', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220709', '292740805220709', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220710', '292740805220710', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220711', '292740805220711', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220719', '292740805220719', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220723', '292740805220723', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220724', '292740805220724', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220725', '292740805220725', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220726', '292740805220726', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220728', '292740805220728', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Cabula VII');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220731', '292740805220731', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220739', '292740805220739', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220740', '292740805220740', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220755', '292740805220755', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Estrada das Barreiras');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220757', '292740805220757', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220758', '292740805220758', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220761', '292740805220761', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220762', '292740805220762', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Travessa Bom Jesus');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220763', '292740805220763', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220764', '292740805220764', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220765', '292740805220765', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220766', '292740805220766', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220772', '292740805220772', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220774', '292740805220774', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220775', '292740805220775', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220776', '292740805220776', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220780', '292740805220780', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220786', '292740805220786', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220796', '292740805220796', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Cabula');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220797', '292740805220797', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Cabula');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220805', '292740805220805', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Pernambués');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220806', '292740805220806', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220811', '292740805220811', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), 'Beiru / Tancredo Neves');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220812', '292740805220812', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220813', '292740805220813', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Setor 292740805220814', '292740805220814', 'setor_censitario', (select id from public.territories where codigo_ibge = '2927408117'), 'Rua Duarte Coelho');
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Beiru-Tancredo Neves : Condominio Arvoredo 1', 'UDH-1000', 'udh', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Beiru-Tancredo Neves : Condominio Arvoredo 2', 'UDH-1001', 'udh', (select id from public.territories where codigo_ibge = '2927408018'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Caminho das Árvores / Pernambués : Estação Rodoviária / Vivendas do Iguatemi', 'UDH-1042', 'udh', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Pernambués / Resgate : Centro Social Urbano de Pernambués', 'UDH-1151', 'udh', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Pernambués : 1ª Cipm', 'UDH-1152', 'udh', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Pernambués : Baixa do Manu / Alto da Ventosa', 'UDH-1153', 'udh', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Pernambués : Horto Bela Vista', 'UDH-1154', 'udh', (select id from public.territories where codigo_ibge = '2927408117'), null);
insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values ('Arenoso / Beiru-Tancredo Neves / Engomadeira', 'UDH-11702', 'udh', (select id from public.territories where codigo_ibge = '2927408018'), null);

-- Geometrias (GeoJSON)
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448533,-12.951323],[-38.448711,-12.951243],[-38.448847,-12.951564],[-38.448961,-12.951531],[-38.449158,-12.951655],[-38.449136,-12.951982],[-38.448855,-12.952194],[-38.448962,-12.952268],[-38.449082,-12.952256],[-38.449364,-12.952024],[-38.449948,-12.952057],[-38.449996,-12.951963],[-38.45007,-12.951937],[-38.45028,-12.95197],[-38.450724,-12.952256],[-38.451082,-12.952413],[-38.450982,-12.952609],[-38.451409,-12.953048],[-38.451492,-12.953235],[-38.452056,-12.953138],[-38.452148,-12.95321],[-38.452435,-12.953065],[-38.452663,-12.953172],[-38.45278,-12.952943],[-38.452727,-12.952609],[-38.453089,-12.952578],[-38.453249,-12.952614],[-38.453391,-12.95256],[-38.453676,-12.952558],[-38.454202,-12.95218],[-38.454173,-12.952007],[-38.454213,-12.951932],[-38.45406,-12.951736],[-38.453893,-12.951395],[-38.453808,-12.950705],[-38.453864,-12.950402],[-38.453815,-12.950411],[-38.453727,-12.949743],[-38.453791,-12.948999],[-38.453627,-12.94878],[-38.453596,-12.948254],[-38.453538,-12.948161],[-38.452931,-12.947737],[-38.452857,-12.947512],[-38.452815,-12.947534],[-38.452719,-12.94743],[-38.452906,-12.946543],[-38.452856,-12.946025],[-38.452752,-12.945713],[-38.453429,-12.945318],[-38.45358,-12.945308],[-38.453714,-12.945239],[-38.453932,-12.944867],[-38.454189,-12.944696],[-38.454367,-12.944489],[-38.454486,-12.944296],[-38.454509,-12.944121],[-38.454181,-12.94346],[-38.453655,-12.943138],[-38.453181,-12.942972],[-38.45258,-12.942912],[-38.452279,-12.942938],[-38.452361,-12.94255],[-38.452405,-12.94256],[-38.45258,-12.942059],[-38.45231,-12.941916],[-38.452659,-12.940994],[-38.452212,-12.940718],[-38.452251,-12.940613],[-38.452399,-12.940464],[-38.452533,-12.939736],[-38.452034,-12.939598],[-38.452093,-12.939446],[-38.451684,-12.939701],[-38.451492,-12.939753],[-38.451118,-12.93961],[-38.450945,-12.939619],[-38.45072,-12.939704],[-38.450532,-12.939652],[-38.450319,-12.93934],[-38.450285,-12.939068],[-38.450076,-12.938638],[-38.449722,-12.938368],[-38.449336,-12.938304],[-38.449365,-12.938172],[-38.449326,-12.937953],[-38.449252,-12.937845],[-38.449136,-12.937783],[-38.448764,-12.937868],[-38.448521,-12.937995],[-38.448205,-12.938011],[-38.44792,-12.937998],[-38.447695,-12.937856],[-38.447511,-12.937804],[-38.447319,-12.937911],[-38.447161,-12.937929],[-38.446723,-12.93778],[-38.446296,-12.937778],[-38.445981,-12.937893],[-38.445269,-12.93833],[-38.444342,-12.938577],[-38.443879,-12.938645],[-38.443592,-12.938914],[-38.443296,-12.939068],[-38.442936,-12.9395],[-38.442916,-12.939633],[-38.442744,-12.939757],[-38.44265,-12.939987],[-38.442626,-12.940234],[-38.442398,-12.940487],[-38.442257,-12.940728],[-38.441898,-12.941068],[-38.441687,-12.941558],[-38.441735,-12.941677],[-38.442111,-12.941874],[-38.44235,-12.942076],[-38.442508,-12.942403],[-38.442566,-12.942801],[-38.442655,-12.942832],[-38.442712,-12.942731],[-38.443198,-12.942659],[-38.443868,-12.942721],[-38.44388,-12.942806],[-38.444075,-12.942765],[-38.444565,-12.94321],[-38.44477,-12.943733],[-38.444742,-12.944002],[-38.444605,-12.944433],[-38.444607,-12.94513],[-38.444902,-12.94612],[-38.444423,-12.947706],[-38.44392,-12.948947],[-38.443344,-12.949856],[-38.443231,-12.950397],[-38.443229,-12.950546],[-38.443359,-12.950806],[-38.444114,-12.951749],[-38.443991,-12.952544],[-38.444464,-12.95302],[-38.44515,-12.953545],[-38.445755,-12.95416],[-38.44672,-12.95368],[-38.447419,-12.953392],[-38.447372,-12.95319],[-38.447441,-12.953032],[-38.447574,-12.952936],[-38.44746,-12.952779],[-38.448481,-12.951724],[-38.448533,-12.951323]]]}'::jsonb where codigo_ibge = '2927408018';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.457084,-12.965792],[-38.454601,-12.967316],[-38.45384,-12.967911],[-38.453504,-12.968352],[-38.453253,-12.968792],[-38.452776,-12.970545],[-38.452426,-12.971255],[-38.45202,-12.971739],[-38.449724,-12.973676],[-38.453069,-12.975416],[-38.454908,-12.976461],[-38.45508,-12.976109],[-38.45533,-12.975869],[-38.456874,-12.975531],[-38.459801,-12.975231],[-38.460071,-12.975241],[-38.460615,-12.975435],[-38.460847,-12.975581],[-38.461291,-12.975997],[-38.461918,-12.976932],[-38.462219,-12.97727],[-38.463231,-12.978039],[-38.463224,-12.978084],[-38.464966,-12.979308],[-38.465124,-12.979384],[-38.465828,-12.97953],[-38.466123,-12.979659],[-38.466418,-12.980024],[-38.467584,-12.979423],[-38.470947,-12.978217],[-38.471721,-12.977988],[-38.473808,-12.977575],[-38.475229,-12.977106],[-38.475516,-12.976927],[-38.47611,-12.97636],[-38.476613,-12.975466],[-38.476842,-12.974682],[-38.476339,-12.973993],[-38.475923,-12.973177],[-38.475659,-12.972233],[-38.475579,-12.971395],[-38.475624,-12.970632],[-38.475767,-12.969914],[-38.4761,-12.969016],[-38.476679,-12.967803],[-38.475724,-12.967361],[-38.475069,-12.966982],[-38.473494,-12.965786],[-38.472772,-12.965534],[-38.472376,-12.96556],[-38.47241,-12.965366],[-38.472357,-12.965365],[-38.472366,-12.965309],[-38.472242,-12.965299],[-38.472243,-12.965263],[-38.471921,-12.965273],[-38.471898,-12.965128],[-38.471832,-12.965128],[-38.471842,-12.964647],[-38.471446,-12.964003],[-38.471402,-12.963839],[-38.471268,-12.963755],[-38.470637,-12.963483],[-38.469339,-12.963708],[-38.469037,-12.9638],[-38.46844,-12.963819],[-38.46797,-12.963962],[-38.467172,-12.96369],[-38.467107,-12.963616],[-38.466431,-12.963678],[-38.465571,-12.963845],[-38.464952,-12.963616],[-38.464696,-12.963449],[-38.464806,-12.963187],[-38.464356,-12.9635],[-38.463771,-12.96345],[-38.463368,-12.962999],[-38.462941,-12.963113],[-38.462966,-12.963235],[-38.462029,-12.963659],[-38.46184,-12.964307],[-38.460663,-12.964367],[-38.460392,-12.964433],[-38.460125,-12.964572],[-38.459334,-12.964684],[-38.459342,-12.9646],[-38.459097,-12.964647],[-38.458674,-12.964436],[-38.458596,-12.964654],[-38.458192,-12.964573],[-38.457799,-12.965188],[-38.457084,-12.965792]],[[-38.470049,-12.972616],[-38.470631,-12.972854],[-38.470705,-12.972735],[-38.47097,-12.972741],[-38.471301,-12.972806],[-38.471465,-12.972898],[-38.471562,-12.973045],[-38.471638,-12.973488],[-38.471729,-12.973649],[-38.471998,-12.973936],[-38.472089,-12.973857],[-38.472273,-12.974059],[-38.472743,-12.974339],[-38.472867,-12.974551],[-38.472405,-12.974781],[-38.471976,-12.975099],[-38.471227,-12.976255],[-38.471127,-12.976644],[-38.471259,-12.97703],[-38.471362,-12.977189],[-38.470765,-12.976673],[-38.469254,-12.976329],[-38.468577,-12.97629],[-38.468061,-12.976045],[-38.467914,-12.975844],[-38.467535,-12.976239],[-38.467269,-12.976401],[-38.466732,-12.976111],[-38.465706,-12.975655],[-38.464933,-12.975486],[-38.465004,-12.975347],[-38.464873,-12.975242],[-38.464874,-12.975141],[-38.465113,-12.974879],[-38.46462,-12.974682],[-38.464853,-12.974018],[-38.465073,-12.973553],[-38.46512,-12.973556],[-38.465084,-12.972991],[-38.465331,-12.972437],[-38.465182,-12.97238],[-38.465429,-12.97217],[-38.46585,-12.971684],[-38.466092,-12.971705],[-38.466462,-12.971822],[-38.466585,-12.971949],[-38.466831,-12.971832],[-38.467047,-12.972164],[-38.467279,-12.972253],[-38.468279,-12.972463],[-38.469759,-12.973132],[-38.470049,-12.972616]]]}'::jsonb where codigo_ibge = '2927408117';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.453478,-12.949774],[-38.452655,-12.951087],[-38.453639,-12.951955],[-38.453821,-12.952482],[-38.454202,-12.95218],[-38.454173,-12.952007],[-38.454213,-12.951932],[-38.45406,-12.951736],[-38.453893,-12.951395],[-38.453808,-12.950705],[-38.453864,-12.950402],[-38.453815,-12.950411],[-38.453727,-12.949743],[-38.453575,-12.949723],[-38.453478,-12.949774]]]}'::jsonb where codigo_ibge = '292740805220178';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.466,-12.964341],[-38.466228,-12.964311],[-38.466762,-12.964366],[-38.466783,-12.96477],[-38.467026,-12.964972],[-38.466924,-12.965101],[-38.467025,-12.965469],[-38.467135,-12.965605],[-38.467365,-12.965509],[-38.467117,-12.963932],[-38.466036,-12.964024],[-38.465955,-12.964196],[-38.466,-12.964341]]]}'::jsonb where codigo_ibge = '292740805220188';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.466,-12.964341],[-38.46584,-12.964509],[-38.465913,-12.966278],[-38.466175,-12.966202],[-38.466905,-12.965703],[-38.467135,-12.965605],[-38.467025,-12.965469],[-38.466924,-12.965101],[-38.467026,-12.964972],[-38.466783,-12.96477],[-38.466762,-12.964366],[-38.466228,-12.964311],[-38.466,-12.964341]]]}'::jsonb where codigo_ibge = '292740805220189';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.465869,-12.964354],[-38.465513,-12.964319],[-38.465456,-12.96443],[-38.465547,-12.966368],[-38.465913,-12.966278],[-38.46584,-12.964766],[-38.46584,-12.964509],[-38.465899,-12.964412],[-38.465869,-12.964354]]]}'::jsonb where codigo_ibge = '292740805220190';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.468312,-12.96515],[-38.469115,-12.966608],[-38.469277,-12.966996],[-38.469254,-12.96742],[-38.469102,-12.967837],[-38.469315,-12.967697],[-38.469817,-12.96722],[-38.46985,-12.967693],[-38.469742,-12.968134],[-38.469577,-12.968477],[-38.470122,-12.968597],[-38.470448,-12.968613],[-38.470657,-12.968488],[-38.470743,-12.968373],[-38.470735,-12.968232],[-38.470014,-12.9671],[-38.469438,-12.965826],[-38.469452,-12.965654],[-38.469523,-12.965565],[-38.46971,-12.965484],[-38.469883,-12.965507],[-38.470194,-12.965754],[-38.470384,-12.966243],[-38.470622,-12.965293],[-38.470128,-12.965056],[-38.469564,-12.964912],[-38.468985,-12.964929],[-38.468312,-12.96515]]]}'::jsonb where codigo_ibge = '292740805220193';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.470261,-12.972122],[-38.470049,-12.972616],[-38.470631,-12.972854],[-38.470705,-12.972735],[-38.47097,-12.972741],[-38.471301,-12.972806],[-38.471465,-12.972898],[-38.471562,-12.973045],[-38.471638,-12.973488],[-38.471729,-12.973649],[-38.471998,-12.973936],[-38.472089,-12.973857],[-38.472273,-12.974059],[-38.472743,-12.974339],[-38.472867,-12.974551],[-38.472623,-12.97465],[-38.472124,-12.97496],[-38.471976,-12.975099],[-38.471482,-12.975816],[-38.472089,-12.976128],[-38.472336,-12.975711],[-38.472467,-12.975683],[-38.4731,-12.976048],[-38.47358,-12.976161],[-38.473717,-12.976591],[-38.47342,-12.976753],[-38.472944,-12.97684],[-38.472655,-12.976504],[-38.472505,-12.976407],[-38.472309,-12.976907],[-38.472128,-12.976837],[-38.472128,-12.976931],[-38.471923,-12.97706],[-38.471702,-12.977159],[-38.471362,-12.977189],[-38.471601,-12.978022],[-38.473409,-12.977674],[-38.474974,-12.977206],[-38.475516,-12.976927],[-38.47611,-12.97636],[-38.476613,-12.975466],[-38.476842,-12.974682],[-38.47673,-12.974545],[-38.475157,-12.975261],[-38.474547,-12.974774],[-38.474317,-12.974738],[-38.474221,-12.974669],[-38.47476,-12.973941],[-38.47477,-12.973859],[-38.474243,-12.973474],[-38.474028,-12.972871],[-38.473706,-12.97257],[-38.47339,-12.972414],[-38.472396,-12.972117],[-38.47141,-12.971556],[-38.471112,-12.971767],[-38.470261,-12.972122]]]}'::jsonb where codigo_ibge = '292740805220195';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.46613,-12.966215],[-38.466159,-12.966306],[-38.466049,-12.966405],[-38.465305,-12.966891],[-38.464837,-12.968486],[-38.464762,-12.96894],[-38.464778,-12.969214],[-38.465439,-12.969188],[-38.465559,-12.969546],[-38.465991,-12.970189],[-38.466048,-12.970577],[-38.466124,-12.970647],[-38.466218,-12.970596],[-38.466492,-12.969781],[-38.466431,-12.969575],[-38.466139,-12.969365],[-38.46609,-12.969192],[-38.466161,-12.969025],[-38.46651,-12.96886],[-38.466568,-12.968702],[-38.466508,-12.968472],[-38.466184,-12.968103],[-38.466191,-12.967872],[-38.466468,-12.967472],[-38.466702,-12.967579],[-38.466904,-12.967562],[-38.467006,-12.967455],[-38.467031,-12.967331],[-38.467009,-12.967249],[-38.466175,-12.966202],[-38.46613,-12.966215]]]}'::jsonb where codigo_ibge = '292740805220201';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.463755,-12.970379],[-38.463812,-12.970331],[-38.465128,-12.971236],[-38.465217,-12.971366],[-38.465587,-12.971622],[-38.465854,-12.971652],[-38.465865,-12.971489],[-38.465521,-12.971157],[-38.465449,-12.971008],[-38.46491,-12.969719],[-38.464778,-12.969214],[-38.464799,-12.968645],[-38.46521,-12.967187],[-38.464652,-12.967658],[-38.463581,-12.968386],[-38.46323,-12.968842],[-38.46315,-12.969065],[-38.463196,-12.969372],[-38.463601,-12.969982],[-38.463755,-12.970379]]]}'::jsonb where codigo_ibge = '292740805220202';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.461511,-12.970548],[-38.460935,-12.970902],[-38.461225,-12.971316],[-38.461382,-12.971239],[-38.461436,-12.971286],[-38.461742,-12.971161],[-38.462043,-12.970975],[-38.462498,-12.971411],[-38.463647,-12.970733],[-38.463744,-12.97054],[-38.463755,-12.970379],[-38.463635,-12.97049],[-38.463347,-12.970337],[-38.463144,-12.970114],[-38.463062,-12.970175],[-38.462849,-12.969801],[-38.462529,-12.969873],[-38.461998,-12.969621],[-38.46186,-12.970216],[-38.461511,-12.970548]]]}'::jsonb where codigo_ibge = '292740805220204';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.459868,-12.971564],[-38.459235,-12.972217],[-38.459525,-12.972439],[-38.459558,-12.972383],[-38.459736,-12.972512],[-38.459794,-12.972393],[-38.45991,-12.972494],[-38.459815,-12.972645],[-38.4603,-12.972955],[-38.46037,-12.972783],[-38.460514,-12.972804],[-38.461078,-12.972484],[-38.461005,-12.972176],[-38.460793,-12.972073],[-38.460819,-12.971965],[-38.460633,-12.971941],[-38.460584,-12.972101],[-38.460464,-12.972065],[-38.459868,-12.971564]]]}'::jsonb where codigo_ibge = '292740805220206';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.457504,-12.975459],[-38.459457,-12.975241],[-38.459959,-12.975232],[-38.460615,-12.975435],[-38.460847,-12.975581],[-38.461043,-12.975266],[-38.461091,-12.975077],[-38.460932,-12.974415],[-38.459376,-12.974633],[-38.459089,-12.974715],[-38.458906,-12.974369],[-38.458154,-12.97384],[-38.457816,-12.973759],[-38.457032,-12.973806],[-38.456933,-12.973894],[-38.457504,-12.975459]]]}'::jsonb where codigo_ibge = '292740805220208';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458672,-12.972824],[-38.459027,-12.973293],[-38.459207,-12.973146],[-38.459781,-12.973628],[-38.460238,-12.973912],[-38.460336,-12.974022],[-38.460554,-12.974466],[-38.461316,-12.974353],[-38.461203,-12.974171],[-38.460675,-12.973608],[-38.46052,-12.973727],[-38.459905,-12.973217],[-38.459239,-12.972784],[-38.459135,-12.972893],[-38.458863,-12.972637],[-38.458672,-12.972824]]]}'::jsonb where codigo_ibge = '292740805220209';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458444,-12.973008],[-38.457751,-12.973257],[-38.457042,-12.973306],[-38.456866,-12.973365],[-38.4567,-12.973533],[-38.456142,-12.974478],[-38.455909,-12.974632],[-38.45552,-12.974666],[-38.454848,-12.974387],[-38.454628,-12.974414],[-38.454465,-12.974495],[-38.454331,-12.974677],[-38.454,-12.975963],[-38.454908,-12.976461],[-38.45508,-12.976109],[-38.45533,-12.975869],[-38.456874,-12.975531],[-38.457504,-12.975459],[-38.456933,-12.973894],[-38.457032,-12.973806],[-38.457729,-12.973757],[-38.458072,-12.97381],[-38.458308,-12.973921],[-38.458906,-12.974369],[-38.459089,-12.974715],[-38.459411,-12.974632],[-38.459373,-12.974509],[-38.459252,-12.974388],[-38.458716,-12.974007],[-38.458898,-12.97394],[-38.458682,-12.973497],[-38.458957,-12.973346],[-38.459013,-12.973264],[-38.458672,-12.972824],[-38.458444,-12.973008]]]}'::jsonb where codigo_ibge = '292740805220210';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.459893,-12.967664],[-38.460116,-12.967819],[-38.460243,-12.968257],[-38.460438,-12.968546],[-38.460736,-12.968725],[-38.461153,-12.969223],[-38.461415,-12.968925],[-38.461964,-12.969226],[-38.461841,-12.968303],[-38.461905,-12.967432],[-38.461992,-12.967038],[-38.46226,-12.966708],[-38.462069,-12.966712],[-38.461875,-12.966867],[-38.461702,-12.966864],[-38.461206,-12.966592],[-38.460828,-12.966275],[-38.459893,-12.967664]]]}'::jsonb where codigo_ibge = '292740805220211';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45963,-12.970131],[-38.459896,-12.97049],[-38.460238,-12.971254],[-38.460824,-12.970966],[-38.461511,-12.970548],[-38.461248,-12.970212],[-38.461005,-12.970062],[-38.460788,-12.970272],[-38.460566,-12.970392],[-38.460454,-12.970119],[-38.460204,-12.970161],[-38.46008,-12.96988],[-38.45963,-12.970131]]]}'::jsonb where codigo_ibge = '292740805220212';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.457084,-12.968388],[-38.45832,-12.969472],[-38.458431,-12.969493],[-38.458839,-12.969281],[-38.458277,-12.968583],[-38.457991,-12.96812],[-38.457084,-12.968388]]]}'::jsonb where codigo_ibge = '292740805220213';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458275,-12.969438],[-38.457756,-12.969939],[-38.458105,-12.970388],[-38.458512,-12.970096],[-38.458993,-12.970601],[-38.458986,-12.970539],[-38.45963,-12.970131],[-38.458839,-12.969281],[-38.458431,-12.969493],[-38.458275,-12.969438]]]}'::jsonb where codigo_ibge = '292740805220215';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45411,-12.973852],[-38.454291,-12.974071],[-38.454496,-12.974476],[-38.454808,-12.974387],[-38.454971,-12.974436],[-38.45509,-12.973715],[-38.454636,-12.973415],[-38.45411,-12.973852]]]}'::jsonb where codigo_ibge = '292740805220217';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45464,-12.971497],[-38.454022,-12.972304],[-38.454323,-12.9727],[-38.454598,-12.972941],[-38.454676,-12.972978],[-38.454776,-12.972775],[-38.454895,-12.972798],[-38.455057,-12.972924],[-38.455273,-12.97266],[-38.45557,-12.97241],[-38.455516,-12.971998],[-38.45553,-12.97146],[-38.455284,-12.971358],[-38.455144,-12.971553],[-38.45491,-12.971705],[-38.45464,-12.971497]]]}'::jsonb where codigo_ibge = '292740805220218';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.455606,-12.970766],[-38.454871,-12.971384],[-38.45464,-12.971497],[-38.45491,-12.971705],[-38.455144,-12.971553],[-38.455284,-12.971358],[-38.45553,-12.97146],[-38.455523,-12.971763],[-38.456349,-12.971524],[-38.456125,-12.970895],[-38.455728,-12.970203],[-38.455606,-12.970766]]]}'::jsonb where codigo_ibge = '292740805220220';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.451993,-12.973385],[-38.452619,-12.973583],[-38.453179,-12.973919],[-38.453264,-12.974037],[-38.453608,-12.974015],[-38.453749,-12.973962],[-38.453292,-12.973103],[-38.453146,-12.972925],[-38.45308,-12.972866],[-38.452981,-12.972978],[-38.452809,-12.972806],[-38.452371,-12.972525],[-38.451993,-12.973385]]]}'::jsonb where codigo_ibge = '292740805220221';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.454347,-12.971082],[-38.453135,-12.971596],[-38.452673,-12.971958],[-38.452499,-12.972231],[-38.453124,-12.972558],[-38.453334,-12.97228],[-38.453627,-12.97206],[-38.453833,-12.972097],[-38.454066,-12.972256],[-38.45464,-12.971497],[-38.454559,-12.971473],[-38.454347,-12.971082]]]}'::jsonb where codigo_ibge = '292740805220222';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.452858,-12.970271],[-38.453154,-12.970334],[-38.453326,-12.970885],[-38.453575,-12.971427],[-38.453593,-12.971379],[-38.454067,-12.971197],[-38.453701,-12.969894],[-38.453756,-12.969397],[-38.453964,-12.96871],[-38.454284,-12.96834],[-38.45443,-12.968263],[-38.45479,-12.96818],[-38.45545,-12.967855],[-38.455493,-12.967896],[-38.455608,-12.967869],[-38.455226,-12.967318],[-38.455136,-12.967387],[-38.454979,-12.967097],[-38.454286,-12.967535],[-38.45384,-12.967911],[-38.453504,-12.968352],[-38.453253,-12.968792],[-38.452858,-12.970271]]]}'::jsonb where codigo_ibge = '292740805220223';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456406,-12.968719],[-38.455608,-12.969067],[-38.454872,-12.969103],[-38.454418,-12.969427],[-38.454696,-12.969639],[-38.454935,-12.969479],[-38.455194,-12.969469],[-38.455797,-12.96982],[-38.456406,-12.968719]]]}'::jsonb where codigo_ibge = '292740805220224';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.465036,-12.966437],[-38.465547,-12.966368],[-38.465456,-12.96443],[-38.465513,-12.964319],[-38.465274,-12.964079],[-38.464704,-12.963941],[-38.464567,-12.964012],[-38.464637,-12.964697],[-38.465036,-12.966437]]]}'::jsonb where codigo_ibge = '292740805220227';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.459576,-12.965318],[-38.459782,-12.965591],[-38.460533,-12.966035],[-38.461206,-12.966592],[-38.461702,-12.966864],[-38.461875,-12.966867],[-38.462069,-12.966712],[-38.462212,-12.966688],[-38.462192,-12.966513],[-38.461998,-12.966156],[-38.461848,-12.965743],[-38.461837,-12.965559],[-38.461495,-12.965722],[-38.46157,-12.966086],[-38.461088,-12.966023],[-38.46091,-12.965838],[-38.460862,-12.965626],[-38.460944,-12.964984],[-38.459674,-12.964873],[-38.459576,-12.965318]]]}'::jsonb where codigo_ibge = '292740805220232';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.446337,-12.951558],[-38.445981,-12.951529],[-38.445541,-12.951623],[-38.445643,-12.95185],[-38.446052,-12.952413],[-38.44652,-12.952832],[-38.446883,-12.952992],[-38.447203,-12.953474],[-38.447419,-12.953392],[-38.447372,-12.95319],[-38.447441,-12.953032],[-38.447574,-12.952936],[-38.447551,-12.952887],[-38.447463,-12.952834],[-38.447237,-12.952913],[-38.44692,-12.95232],[-38.447472,-12.951851],[-38.446973,-12.951438],[-38.446786,-12.951514],[-38.446337,-12.951558]]]}'::jsonb where codigo_ibge = '292740805220242';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.446803,-12.948917],[-38.446796,-12.949525],[-38.446378,-12.951308],[-38.446337,-12.951558],[-38.446387,-12.951569],[-38.446786,-12.951514],[-38.446973,-12.951438],[-38.446883,-12.951128],[-38.446898,-12.950898],[-38.447307,-12.949726],[-38.447383,-12.948978],[-38.446918,-12.948881],[-38.446803,-12.948917]]]}'::jsonb where codigo_ibge = '292740805220243';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.447095,-12.94559],[-38.447129,-12.945786],[-38.447038,-12.946486],[-38.447044,-12.946897],[-38.447273,-12.947621],[-38.447348,-12.948159],[-38.447338,-12.948493],[-38.447503,-12.948728],[-38.447754,-12.948406],[-38.447711,-12.948386],[-38.448036,-12.947919],[-38.448075,-12.947198],[-38.447745,-12.946709],[-38.447181,-12.945574],[-38.447095,-12.94559]]]}'::jsonb where codigo_ibge = '292740805220244';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448389,-12.95026],[-38.448366,-12.950631],[-38.448134,-12.950681],[-38.448533,-12.951323],[-38.44909,-12.951033],[-38.449234,-12.951263],[-38.449517,-12.951398],[-38.449859,-12.951433],[-38.449875,-12.951318],[-38.449791,-12.950952],[-38.449834,-12.950757],[-38.450007,-12.950457],[-38.450192,-12.950302],[-38.450117,-12.95011],[-38.450031,-12.950035],[-38.450133,-12.949748],[-38.45032,-12.949493],[-38.450247,-12.949445],[-38.449345,-12.950013],[-38.448629,-12.950241],[-38.448389,-12.95026]]]}'::jsonb where codigo_ibge = '292740805220251';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.447307,-12.949726],[-38.446972,-12.950657],[-38.447629,-12.950767],[-38.448366,-12.950631],[-38.448408,-12.949925],[-38.448484,-12.949703],[-38.448305,-12.949692],[-38.448247,-12.9498],[-38.448164,-12.949817],[-38.447799,-12.949811],[-38.447307,-12.949726]]]}'::jsonb where codigo_ibge = '292740805220252';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448849,-12.947706],[-38.449276,-12.948155],[-38.449594,-12.948134],[-38.449954,-12.948223],[-38.45018,-12.948338],[-38.450554,-12.948633],[-38.450778,-12.948724],[-38.45103,-12.948629],[-38.450559,-12.946965],[-38.448849,-12.947706]]]}'::jsonb where codigo_ibge = '292740805220253';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.450306,-12.945853],[-38.450387,-12.94587],[-38.450457,-12.946593],[-38.450559,-12.946965],[-38.450957,-12.946902],[-38.450859,-12.946504],[-38.450871,-12.946339],[-38.451117,-12.946228],[-38.452078,-12.946264],[-38.452363,-12.946216],[-38.452493,-12.946255],[-38.452632,-12.946428],[-38.452906,-12.946543],[-38.452829,-12.945996],[-38.452637,-12.945907],[-38.452153,-12.946032],[-38.451576,-12.945928],[-38.451368,-12.945841],[-38.451422,-12.945471],[-38.450197,-12.944999],[-38.450307,-12.945412],[-38.450306,-12.945853]]]}'::jsonb where codigo_ibge = '292740805220254';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448846,-12.94413],[-38.448105,-12.945216],[-38.447943,-12.945322],[-38.448178,-12.945595],[-38.448525,-12.945772],[-38.448754,-12.945426],[-38.448944,-12.945635],[-38.450197,-12.944999],[-38.450047,-12.944715],[-38.449684,-12.944589],[-38.448846,-12.94413]]]}'::jsonb where codigo_ibge = '292740805220255';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.452279,-12.942938],[-38.451898,-12.943067],[-38.45027,-12.943904],[-38.45002,-12.943941],[-38.449686,-12.943902],[-38.449347,-12.943782],[-38.449206,-12.943627],[-38.449077,-12.943738],[-38.449364,-12.944059],[-38.44985,-12.944489],[-38.450169,-12.944519],[-38.45065,-12.944348],[-38.450961,-12.944369],[-38.451074,-12.944427],[-38.451495,-12.944704],[-38.451774,-12.944958],[-38.45199,-12.94542],[-38.452752,-12.945713],[-38.453429,-12.945318],[-38.45358,-12.945308],[-38.453714,-12.945239],[-38.453932,-12.944867],[-38.454189,-12.944696],[-38.454367,-12.944489],[-38.454486,-12.944296],[-38.454509,-12.944121],[-38.454181,-12.94346],[-38.453655,-12.943138],[-38.453181,-12.942972],[-38.45258,-12.942912],[-38.452279,-12.942938]]]}'::jsonb where codigo_ibge = '292740805220256';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.447274,-12.941864],[-38.447413,-12.942196],[-38.447409,-12.942285],[-38.447741,-12.942488],[-38.447813,-12.942605],[-38.448061,-12.942326],[-38.448408,-12.94253],[-38.449443,-12.942938],[-38.449705,-12.942217],[-38.447846,-12.941805],[-38.447497,-12.941769],[-38.447274,-12.941864]]]}'::jsonb where codigo_ibge = '292740805220258';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.447813,-12.942605],[-38.448166,-12.942998],[-38.4481,-12.943099],[-38.448275,-12.943191],[-38.44802,-12.943539],[-38.44778,-12.943669],[-38.447584,-12.943863],[-38.448607,-12.944496],[-38.44915,-12.943652],[-38.449443,-12.942938],[-38.448408,-12.94253],[-38.448061,-12.942326],[-38.447813,-12.942605]]]}'::jsonb where codigo_ibge = '292740805220259';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.444631,-12.944352],[-38.444864,-12.944346],[-38.445854,-12.944589],[-38.445598,-12.945599],[-38.445616,-12.945862],[-38.446642,-12.945687],[-38.446573,-12.945096],[-38.446617,-12.944551],[-38.446588,-12.943661],[-38.446095,-12.943587],[-38.445556,-12.943664],[-38.445221,-12.943627],[-38.444996,-12.943535],[-38.444565,-12.94321],[-38.44477,-12.943733],[-38.444742,-12.944002],[-38.444631,-12.944352]]]}'::jsonb where codigo_ibge = '292740805220260';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.446138,-12.948961],[-38.445787,-12.949656],[-38.44576,-12.950126],[-38.445651,-12.950416],[-38.445527,-12.951308],[-38.445541,-12.951623],[-38.445981,-12.951529],[-38.446337,-12.951558],[-38.446474,-12.950888],[-38.446058,-12.950779],[-38.446209,-12.949934],[-38.446466,-12.949019],[-38.446138,-12.948961]]]}'::jsonb where codigo_ibge = '292740805220279';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.462242,-12.973608],[-38.461863,-12.974266],[-38.462583,-12.974426],[-38.462952,-12.97397],[-38.46302,-12.9738],[-38.462507,-12.973714],[-38.462242,-12.973608]]]}'::jsonb where codigo_ibge = '292740805220280';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.445967,-12.94634],[-38.446152,-12.947021],[-38.446367,-12.947439],[-38.44618,-12.947519],[-38.445985,-12.947525],[-38.445733,-12.948328],[-38.445742,-12.948468],[-38.445929,-12.948764],[-38.446156,-12.948884],[-38.446138,-12.948961],[-38.446466,-12.949019],[-38.446618,-12.948997],[-38.446803,-12.948917],[-38.446757,-12.948865],[-38.446785,-12.948544],[-38.446901,-12.948187],[-38.446893,-12.948014],[-38.447068,-12.947788],[-38.447049,-12.947682],[-38.446865,-12.947301],[-38.446719,-12.947348],[-38.446608,-12.947043],[-38.446427,-12.94624],[-38.445967,-12.94634]]]}'::jsonb where codigo_ibge = '292740805220281';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.444423,-12.947706],[-38.44392,-12.948947],[-38.444209,-12.948943],[-38.444975,-12.948732],[-38.445165,-12.948778],[-38.44527,-12.948755],[-38.445581,-12.949008],[-38.446002,-12.94919],[-38.446156,-12.948884],[-38.445895,-12.948727],[-38.445729,-12.948384],[-38.445985,-12.947525],[-38.445661,-12.947444],[-38.445433,-12.94787],[-38.444423,-12.947706]]]}'::jsonb where codigo_ibge = '292740805220282';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.447095,-12.94559],[-38.445906,-12.945832],[-38.445967,-12.94634],[-38.447107,-12.946101],[-38.447095,-12.94559]]]}'::jsonb where codigo_ibge = '292740805220283';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.462901,-12.973179],[-38.46303,-12.973475],[-38.46302,-12.9738],[-38.462952,-12.97397],[-38.462583,-12.974426],[-38.463353,-12.974545],[-38.463567,-12.974113],[-38.463714,-12.973578],[-38.463771,-12.973553],[-38.463767,-12.973378],[-38.463482,-12.973353],[-38.463373,-12.973034],[-38.462901,-12.973179]]]}'::jsonb where codigo_ibge = '292740805220290';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.463072,-12.977924],[-38.463231,-12.978039],[-38.463393,-12.977856],[-38.463547,-12.977855],[-38.463755,-12.977775],[-38.46381,-12.977278],[-38.464142,-12.976762],[-38.463713,-12.976743],[-38.463729,-12.976532],[-38.463599,-12.976529],[-38.463599,-12.976397],[-38.46311,-12.976422],[-38.462943,-12.976524],[-38.462732,-12.976787],[-38.462726,-12.976892],[-38.463072,-12.977924]]]}'::jsonb where codigo_ibge = '292740805220291';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.452359,-12.948647],[-38.451891,-12.948874],[-38.450678,-12.949648],[-38.451577,-12.949936],[-38.451844,-12.95007],[-38.451925,-12.950175],[-38.45221,-12.950229],[-38.452329,-12.950198],[-38.452824,-12.949879],[-38.453671,-12.949117],[-38.453569,-12.948673],[-38.453593,-12.948554],[-38.453538,-12.948528],[-38.45345,-12.948571],[-38.453329,-12.948511],[-38.453134,-12.948733],[-38.452808,-12.948439],[-38.452555,-12.94879],[-38.452359,-12.948647]]]}'::jsonb where codigo_ibge = '292740805220306';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.450203,-12.949656],[-38.450551,-12.949864],[-38.451308,-12.950109],[-38.451194,-12.950321],[-38.451527,-12.950487],[-38.451389,-12.95167],[-38.451281,-12.951809],[-38.451148,-12.952268],[-38.450982,-12.952609],[-38.451409,-12.953048],[-38.451492,-12.953235],[-38.452056,-12.953138],[-38.452148,-12.95321],[-38.452435,-12.953065],[-38.452663,-12.953172],[-38.45278,-12.952943],[-38.452727,-12.952609],[-38.452495,-12.952609],[-38.452233,-12.951733],[-38.452108,-12.95176],[-38.452065,-12.95164],[-38.451843,-12.950606],[-38.451979,-12.950367],[-38.451925,-12.950175],[-38.451844,-12.95007],[-38.451577,-12.949936],[-38.450488,-12.949586],[-38.45032,-12.949493],[-38.450203,-12.949656]]]}'::jsonb where codigo_ibge = '292740805220307';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.449859,-12.951433],[-38.450084,-12.95148],[-38.45017,-12.951086],[-38.45033,-12.951122],[-38.450402,-12.950725],[-38.450541,-12.950721],[-38.450683,-12.950522],[-38.450735,-12.950338],[-38.451142,-12.950478],[-38.450988,-12.951444],[-38.451324,-12.951739],[-38.451389,-12.95167],[-38.451527,-12.950487],[-38.451194,-12.950321],[-38.451308,-12.950109],[-38.450551,-12.949864],[-38.450203,-12.949656],[-38.450031,-12.950035],[-38.450117,-12.95011],[-38.450192,-12.950302],[-38.449926,-12.950564],[-38.449791,-12.950952],[-38.449875,-12.951318],[-38.449859,-12.951433]]]}'::jsonb where codigo_ibge = '292740805220308';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.452857,-12.947512],[-38.451558,-12.948198],[-38.45103,-12.948629],[-38.450778,-12.948724],[-38.450496,-12.949153],[-38.450175,-12.949408],[-38.450488,-12.949586],[-38.450678,-12.949648],[-38.450773,-12.94962],[-38.451891,-12.948874],[-38.452359,-12.948647],[-38.452931,-12.947737],[-38.452857,-12.947512]]]}'::jsonb where codigo_ibge = '292740805220309';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.445541,-12.951623],[-38.444444,-12.951996],[-38.444114,-12.951749],[-38.443991,-12.952544],[-38.444464,-12.95302],[-38.44515,-12.953545],[-38.445755,-12.95416],[-38.447203,-12.953474],[-38.446883,-12.952992],[-38.44652,-12.952832],[-38.446052,-12.952413],[-38.445643,-12.95185],[-38.445541,-12.951623]]]}'::jsonb where codigo_ibge = '292740805220315';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456109,-12.967907],[-38.455889,-12.968066],[-38.455774,-12.967996],[-38.455488,-12.968148],[-38.455496,-12.968699],[-38.456178,-12.968708],[-38.456241,-12.968824],[-38.45647,-12.968661],[-38.456351,-12.968512],[-38.45659,-12.968233],[-38.45631,-12.967958],[-38.456109,-12.967907]]]}'::jsonb where codigo_ibge = '292740805220320';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448075,-12.947198],[-38.448051,-12.947878],[-38.447711,-12.948386],[-38.447754,-12.948406],[-38.447549,-12.948644],[-38.447383,-12.948978],[-38.447307,-12.949726],[-38.447799,-12.949811],[-38.448164,-12.949817],[-38.448247,-12.9498],[-38.448305,-12.949692],[-38.448484,-12.949703],[-38.448505,-12.949518],[-38.448457,-12.949398],[-38.448615,-12.948932],[-38.448573,-12.948195],[-38.449276,-12.948155],[-38.448709,-12.947539],[-38.448487,-12.947154],[-38.448075,-12.947198]]]}'::jsonb where codigo_ibge = '292740805220321';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.446642,-12.945687],[-38.447181,-12.945574],[-38.447288,-12.945591],[-38.447943,-12.945322],[-38.448105,-12.945216],[-38.448607,-12.944496],[-38.447512,-12.943828],[-38.447377,-12.943843],[-38.446588,-12.943661],[-38.446617,-12.944551],[-38.446573,-12.945096],[-38.446642,-12.945687]]]}'::jsonb where codigo_ibge = '292740805220322';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448487,-12.947154],[-38.448849,-12.947706],[-38.450559,-12.946965],[-38.450457,-12.946593],[-38.450427,-12.946242],[-38.449497,-12.946411],[-38.449415,-12.946458],[-38.449585,-12.946852],[-38.448487,-12.947154]]]}'::jsonb where codigo_ibge = '292740805220323';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448558,-12.937981],[-38.448113,-12.93801],[-38.448137,-12.939044],[-38.448365,-12.93903],[-38.448483,-12.939099],[-38.449829,-12.939044],[-38.449932,-12.93908],[-38.44993,-12.938527],[-38.449661,-12.938342],[-38.449336,-12.938304],[-38.449356,-12.938081],[-38.449252,-12.937845],[-38.449047,-12.937775],[-38.448558,-12.937981]]]}'::jsonb where codigo_ibge = '292740805220324';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448137,-12.939044],[-38.448204,-12.939715],[-38.448287,-12.93981],[-38.450032,-12.939777],[-38.450001,-12.939174],[-38.449914,-12.939065],[-38.448483,-12.939099],[-38.448365,-12.93903],[-38.448137,-12.939044]]]}'::jsonb where codigo_ibge = '292740805220325';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448287,-12.93981],[-38.448419,-12.940351],[-38.44828,-12.940428],[-38.448459,-12.940591],[-38.448854,-12.940613],[-38.44955,-12.940557],[-38.449906,-12.940439],[-38.450056,-12.940339],[-38.450032,-12.939777],[-38.448287,-12.93981]]]}'::jsonb where codigo_ibge = '292740805220326';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.44828,-12.940428],[-38.448419,-12.940351],[-38.448287,-12.93981],[-38.448204,-12.939715],[-38.448139,-12.93912],[-38.448113,-12.93801],[-38.44792,-12.937998],[-38.447663,-12.937844],[-38.447655,-12.938405],[-38.44755,-12.938549],[-38.447649,-12.939309],[-38.44828,-12.940428]]]}'::jsonb where codigo_ibge = '292740805220327';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.444566,-12.939465],[-38.444109,-12.939489],[-38.444398,-12.939821],[-38.444302,-12.939919],[-38.444419,-12.939949],[-38.444576,-12.9402],[-38.444921,-12.940241],[-38.44558,-12.940191],[-38.445897,-12.940214],[-38.445944,-12.940149],[-38.446855,-12.940113],[-38.447423,-12.940445],[-38.447487,-12.940014],[-38.447409,-12.939887],[-38.447076,-12.939865],[-38.446949,-12.939723],[-38.445274,-12.939814],[-38.445261,-12.939487],[-38.444566,-12.939529],[-38.444566,-12.939465]]]}'::jsonb where codigo_ibge = '292740805220328';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.471482,-12.975816],[-38.471227,-12.976255],[-38.471131,-12.976553],[-38.471161,-12.9768],[-38.471362,-12.977189],[-38.471702,-12.977159],[-38.471923,-12.97706],[-38.472128,-12.976931],[-38.472128,-12.976837],[-38.472309,-12.976907],[-38.47266,-12.976014],[-38.472268,-12.975811],[-38.472089,-12.976128],[-38.471482,-12.975816]]]}'::jsonb where codigo_ibge = '292740805220383';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.472268,-12.975811],[-38.47266,-12.976014],[-38.472505,-12.976407],[-38.472655,-12.976504],[-38.472944,-12.97684],[-38.47342,-12.976753],[-38.473717,-12.976591],[-38.47358,-12.976161],[-38.4731,-12.976048],[-38.472467,-12.975683],[-38.472336,-12.975711],[-38.472268,-12.975811]]]}'::jsonb where codigo_ibge = '292740805220384';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.468309,-12.971063],[-38.468477,-12.97156],[-38.468707,-12.97165],[-38.469035,-12.9716],[-38.469598,-12.97163],[-38.470072,-12.971255],[-38.470241,-12.971212],[-38.470374,-12.971242],[-38.47048,-12.971368],[-38.47048,-12.971465],[-38.470235,-12.972003],[-38.470261,-12.972122],[-38.471112,-12.971767],[-38.47141,-12.971556],[-38.470921,-12.971015],[-38.469708,-12.970513],[-38.469284,-12.970113],[-38.468872,-12.969564],[-38.468765,-12.969133],[-38.468759,-12.968851],[-38.469254,-12.96742],[-38.469287,-12.967082],[-38.469244,-12.966901],[-38.468974,-12.967201],[-38.468389,-12.96734],[-38.468102,-12.967499],[-38.467854,-12.967799],[-38.467638,-12.968247],[-38.467637,-12.968883],[-38.467756,-12.969052],[-38.468095,-12.969311],[-38.468178,-12.969565],[-38.46815,-12.969857],[-38.467774,-12.970272],[-38.467772,-12.970655],[-38.467892,-12.970796],[-38.468216,-12.970933],[-38.468309,-12.971063]]]}'::jsonb where codigo_ibge = '292740805220389';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.460677,-12.971032],[-38.461002,-12.971465],[-38.46088,-12.971674],[-38.460793,-12.972073],[-38.461005,-12.972176],[-38.461078,-12.972484],[-38.461312,-12.972896],[-38.461539,-12.972738],[-38.461874,-12.973291],[-38.461911,-12.97341],[-38.461833,-12.973807],[-38.46195,-12.973815],[-38.461931,-12.973978],[-38.462028,-12.974013],[-38.462258,-12.973533],[-38.462069,-12.972957],[-38.461472,-12.97171],[-38.460935,-12.970902],[-38.460677,-12.971032]]]}'::jsonb where codigo_ibge = '292740805220392';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.461225,-12.971316],[-38.461456,-12.971682],[-38.461737,-12.971593],[-38.462081,-12.971851],[-38.462624,-12.972024],[-38.463079,-12.972062],[-38.463354,-12.972148],[-38.463636,-12.971702],[-38.463334,-12.971507],[-38.463031,-12.971103],[-38.462498,-12.971411],[-38.462043,-12.970975],[-38.461742,-12.971161],[-38.461436,-12.971286],[-38.461382,-12.971239],[-38.461225,-12.971316]]]}'::jsonb where codigo_ibge = '292740805220393';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.463636,-12.971702],[-38.463354,-12.972148],[-38.463801,-12.972434],[-38.463714,-12.972602],[-38.463771,-12.973553],[-38.463714,-12.973578],[-38.463567,-12.974113],[-38.463353,-12.974545],[-38.463996,-12.974624],[-38.464236,-12.973605],[-38.464032,-12.973655],[-38.463991,-12.972745],[-38.463827,-12.972449],[-38.46387,-12.972393],[-38.464007,-12.972416],[-38.464081,-12.972051],[-38.463971,-12.971798],[-38.463811,-12.971583],[-38.463636,-12.971702]]]}'::jsonb where codigo_ibge = '292740805220394';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.463811,-12.971583],[-38.463971,-12.971798],[-38.464081,-12.972051],[-38.464007,-12.972416],[-38.46387,-12.972393],[-38.463827,-12.972449],[-38.463991,-12.972745],[-38.464032,-12.973655],[-38.464236,-12.973605],[-38.463996,-12.974624],[-38.46462,-12.974682],[-38.464853,-12.974018],[-38.465073,-12.973553],[-38.46512,-12.973556],[-38.465084,-12.972991],[-38.465331,-12.972437],[-38.465182,-12.97238],[-38.465237,-12.972323],[-38.465077,-12.972069],[-38.464729,-12.971825],[-38.464578,-12.971758],[-38.464394,-12.971773],[-38.464048,-12.971451],[-38.463811,-12.971583]]]}'::jsonb where codigo_ibge = '292740805220395';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.460238,-12.971254],[-38.459868,-12.971564],[-38.460464,-12.972065],[-38.460584,-12.972101],[-38.460633,-12.971941],[-38.460819,-12.971965],[-38.46088,-12.971674],[-38.461002,-12.971465],[-38.460677,-12.971032],[-38.460238,-12.971254]]]}'::jsonb where codigo_ibge = '292740805220397';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.462039,-12.975198],[-38.462185,-12.975616],[-38.462359,-12.975568],[-38.462686,-12.97524],[-38.462931,-12.975652],[-38.463102,-12.975493],[-38.463092,-12.975446],[-38.463514,-12.974697],[-38.463534,-12.974577],[-38.462327,-12.97438],[-38.462387,-12.974672],[-38.46254,-12.975011],[-38.46222,-12.975204],[-38.462039,-12.975198]]]}'::jsonb where codigo_ibge = '292740805220398';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.459235,-12.972217],[-38.458863,-12.972637],[-38.459135,-12.972893],[-38.459239,-12.972784],[-38.459905,-12.973217],[-38.46052,-12.973727],[-38.460675,-12.973608],[-38.460573,-12.973502],[-38.46074,-12.973288],[-38.461312,-12.972896],[-38.461078,-12.972484],[-38.460514,-12.972804],[-38.46037,-12.972783],[-38.4603,-12.972955],[-38.459815,-12.972645],[-38.45991,-12.972494],[-38.459794,-12.972393],[-38.459736,-12.972512],[-38.459558,-12.972383],[-38.459525,-12.972439],[-38.459235,-12.972217]]]}'::jsonb where codigo_ibge = '292740805220400';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458192,-12.964573],[-38.457922,-12.965034],[-38.457577,-12.965381],[-38.458219,-12.965929],[-38.458291,-12.966215],[-38.458526,-12.966339],[-38.458715,-12.966301],[-38.458879,-12.966334],[-38.459006,-12.966458],[-38.459274,-12.966913],[-38.459222,-12.967155],[-38.459305,-12.967222],[-38.460236,-12.96585],[-38.45972,-12.965533],[-38.4594,-12.96505],[-38.459342,-12.9646],[-38.459097,-12.964647],[-38.458674,-12.964436],[-38.458596,-12.964654],[-38.458192,-12.964573]]]}'::jsonb where codigo_ibge = '292740805220401';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.46067,-12.969543],[-38.46008,-12.96988],[-38.460204,-12.970161],[-38.460454,-12.970119],[-38.460566,-12.970392],[-38.460788,-12.970272],[-38.461005,-12.970062],[-38.461248,-12.970212],[-38.461511,-12.970548],[-38.46186,-12.970216],[-38.461998,-12.969621],[-38.461814,-12.969699],[-38.461469,-12.969951],[-38.461321,-12.969914],[-38.461069,-12.96976],[-38.460917,-12.969956],[-38.46067,-12.969543]]]}'::jsonb where codigo_ibge = '292740805220402';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456784,-12.96978],[-38.45694,-12.969909],[-38.457127,-12.970376],[-38.457529,-12.97013],[-38.458275,-12.969438],[-38.457726,-12.968928],[-38.456784,-12.96978]]]}'::jsonb where codigo_ibge = '292740805220404';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.457127,-12.970376],[-38.45725,-12.970906],[-38.457237,-12.971014],[-38.457529,-12.971679],[-38.457957,-12.971412],[-38.45801,-12.971498],[-38.458292,-12.971304],[-38.458993,-12.970601],[-38.458512,-12.970096],[-38.458105,-12.970388],[-38.457756,-12.969939],[-38.45739,-12.970237],[-38.457127,-12.970376]]]}'::jsonb where codigo_ibge = '292740805220405';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45801,-12.971498],[-38.458161,-12.971731],[-38.458933,-12.972115],[-38.459165,-12.972308],[-38.459454,-12.97195],[-38.45855,-12.971063],[-38.45801,-12.971498]]]}'::jsonb where codigo_ibge = '292740805220406';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45557,-12.97241],[-38.455273,-12.97266],[-38.454636,-12.973415],[-38.45509,-12.973715],[-38.455177,-12.973726],[-38.455236,-12.97354],[-38.455884,-12.973808],[-38.456138,-12.974107],[-38.456317,-12.9742],[-38.456638,-12.973632],[-38.456351,-12.973401],[-38.455781,-12.972787],[-38.45571,-12.972791],[-38.455661,-12.97271],[-38.455877,-12.972553],[-38.455781,-12.972338],[-38.45557,-12.97241]]]}'::jsonb where codigo_ibge = '292740805220407';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456221,-12.971119],[-38.456392,-12.971665],[-38.456465,-12.972127],[-38.457255,-12.971852],[-38.457494,-12.972085],[-38.457498,-12.972205],[-38.457638,-12.972488],[-38.45795,-12.972837],[-38.458067,-12.973168],[-38.458444,-12.973008],[-38.458078,-12.972345],[-38.457712,-12.971923],[-38.457563,-12.971667],[-38.457529,-12.971679],[-38.457264,-12.971093],[-38.457246,-12.970955],[-38.456221,-12.971119]]]}'::jsonb where codigo_ibge = '292740805220408';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.455523,-12.971763],[-38.45557,-12.97241],[-38.455781,-12.972338],[-38.455877,-12.972553],[-38.455661,-12.97271],[-38.456638,-12.973632],[-38.456866,-12.973365],[-38.456537,-12.972626],[-38.456429,-12.972495],[-38.456388,-12.972326],[-38.456811,-12.972217],[-38.456773,-12.972015],[-38.456465,-12.972127],[-38.456349,-12.971524],[-38.455523,-12.971763]]]}'::jsonb where codigo_ibge = '292740805220409';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.451729,-12.974735],[-38.453069,-12.975416],[-38.454,-12.975963],[-38.454331,-12.974677],[-38.454496,-12.974476],[-38.454291,-12.974071],[-38.454075,-12.973812],[-38.453658,-12.974003],[-38.453264,-12.974037],[-38.453179,-12.973919],[-38.452619,-12.973583],[-38.451993,-12.973385],[-38.451778,-12.973805],[-38.451778,-12.974447],[-38.451729,-12.974735]]]}'::jsonb where codigo_ibge = '292740805220410';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.454179,-12.969617],[-38.454601,-12.970069],[-38.454808,-12.970456],[-38.454951,-12.970625],[-38.455208,-12.970365],[-38.455362,-12.970501],[-38.454943,-12.970923],[-38.455123,-12.971182],[-38.455606,-12.970766],[-38.455797,-12.96982],[-38.455145,-12.96946],[-38.454935,-12.969479],[-38.454696,-12.969639],[-38.454418,-12.969427],[-38.454179,-12.969617]]]}'::jsonb where codigo_ibge = '292740805220411';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.454979,-12.967097],[-38.455136,-12.967387],[-38.455226,-12.967318],[-38.455272,-12.967425],[-38.455486,-12.967645],[-38.455734,-12.967446],[-38.455812,-12.967445],[-38.456083,-12.967212],[-38.456641,-12.966897],[-38.45711,-12.966809],[-38.457365,-12.96703],[-38.457514,-12.966766],[-38.457469,-12.966757],[-38.457581,-12.966324],[-38.457406,-12.966292],[-38.457403,-12.966173],[-38.457084,-12.965792],[-38.454979,-12.967097]]]}'::jsonb where codigo_ibge = '292740805220412';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456424,-12.967007],[-38.456716,-12.967204],[-38.457408,-12.968125],[-38.457084,-12.968388],[-38.457991,-12.96812],[-38.457877,-12.967965],[-38.457958,-12.967763],[-38.457814,-12.967435],[-38.457153,-12.96682],[-38.456641,-12.966897],[-38.456424,-12.967007]]]}'::jsonb where codigo_ibge = '292740805220413';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.455812,-12.967445],[-38.456109,-12.967907],[-38.45631,-12.967958],[-38.45659,-12.968233],[-38.456351,-12.968512],[-38.456462,-12.968652],[-38.45707,-12.968008],[-38.457261,-12.96789],[-38.456716,-12.967204],[-38.456424,-12.967007],[-38.456083,-12.967212],[-38.455812,-12.967445]]]}'::jsonb where codigo_ibge = '292740805220414';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.459334,-12.964684],[-38.4594,-12.96505],[-38.459576,-12.965318],[-38.459674,-12.964873],[-38.460944,-12.964984],[-38.460864,-12.965739],[-38.461088,-12.966023],[-38.46157,-12.966086],[-38.461495,-12.965722],[-38.461837,-12.965559],[-38.461848,-12.965743],[-38.461998,-12.966156],[-38.462192,-12.966513],[-38.462202,-12.966696],[-38.46226,-12.966708],[-38.462521,-12.96654],[-38.462776,-12.966463],[-38.463289,-12.966426],[-38.463414,-12.966107],[-38.462621,-12.964519],[-38.462064,-12.964808],[-38.461968,-12.964667],[-38.461815,-12.964675],[-38.461824,-12.964495],[-38.461879,-12.96448],[-38.46184,-12.964307],[-38.461072,-12.964336],[-38.460495,-12.964394],[-38.460125,-12.964572],[-38.459334,-12.964684]]]}'::jsonb where codigo_ibge = '292740805220416';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.446466,-12.949019],[-38.446209,-12.949934],[-38.446058,-12.950779],[-38.446474,-12.950888],[-38.446796,-12.949525],[-38.446803,-12.948917],[-38.446466,-12.949019]]]}'::jsonb where codigo_ibge = '292740805220418';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.446427,-12.94624],[-38.446608,-12.947043],[-38.446719,-12.947348],[-38.446865,-12.947301],[-38.447068,-12.947788],[-38.446893,-12.948014],[-38.446901,-12.948187],[-38.44682,-12.948371],[-38.446757,-12.948865],[-38.446803,-12.948917],[-38.446918,-12.948881],[-38.447383,-12.948978],[-38.447503,-12.948728],[-38.447338,-12.948493],[-38.447348,-12.948159],[-38.447273,-12.947621],[-38.447044,-12.946897],[-38.447038,-12.946486],[-38.447107,-12.946101],[-38.446427,-12.94624]]]}'::jsonb where codigo_ibge = '292740805220419';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448505,-12.949518],[-38.448618,-12.949511],[-38.448574,-12.949826],[-38.449089,-12.949743],[-38.44947,-12.949564],[-38.449512,-12.949469],[-38.449948,-12.949112],[-38.449596,-12.948667],[-38.449438,-12.948312],[-38.449276,-12.948155],[-38.448573,-12.948195],[-38.448615,-12.948932],[-38.448457,-12.949398],[-38.448505,-12.949518]]]}'::jsonb where codigo_ibge = '292740805220423';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.450891,-12.946563],[-38.450957,-12.946902],[-38.450559,-12.946965],[-38.45103,-12.948629],[-38.451558,-12.948198],[-38.452815,-12.947534],[-38.452719,-12.94743],[-38.452906,-12.946543],[-38.452632,-12.946428],[-38.452466,-12.947121],[-38.452384,-12.94728],[-38.451278,-12.948074],[-38.451185,-12.947669],[-38.451494,-12.94746],[-38.451235,-12.946592],[-38.450891,-12.946563]]]}'::jsonb where codigo_ibge = '292740805220424';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.447943,-12.945322],[-38.447201,-12.945606],[-38.447819,-12.946821],[-38.449672,-12.945953],[-38.450199,-12.945813],[-38.450306,-12.945853],[-38.450307,-12.945412],[-38.450197,-12.944999],[-38.448944,-12.945635],[-38.448754,-12.945426],[-38.448525,-12.945772],[-38.448178,-12.945595],[-38.447943,-12.945322]]]}'::jsonb where codigo_ibge = '292740805220425';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.445897,-12.940214],[-38.445931,-12.940467],[-38.446178,-12.940991],[-38.44641,-12.94114],[-38.447054,-12.941974],[-38.447497,-12.941769],[-38.447725,-12.941808],[-38.447758,-12.941531],[-38.447583,-12.941282],[-38.447778,-12.941058],[-38.447829,-12.940651],[-38.44741,-12.940487],[-38.447423,-12.940445],[-38.446855,-12.940113],[-38.445944,-12.940149],[-38.445897,-12.940214]]]}'::jsonb where codigo_ibge = '292740805220426';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.443868,-12.942721],[-38.44388,-12.942806],[-38.444075,-12.942765],[-38.444296,-12.942931],[-38.444707,-12.942623],[-38.444752,-12.942654],[-38.44527,-12.942322],[-38.445588,-12.942727],[-38.446433,-12.942169],[-38.447054,-12.941974],[-38.44641,-12.94114],[-38.446178,-12.940991],[-38.446013,-12.941023],[-38.445747,-12.941126],[-38.444977,-12.94184],[-38.444942,-12.94194],[-38.444246,-12.942355],[-38.444075,-12.942583],[-38.443868,-12.942721]]]}'::jsonb where codigo_ibge = '292740805220427';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.447274,-12.941864],[-38.446433,-12.942169],[-38.446677,-12.942462],[-38.447238,-12.942897],[-38.447484,-12.943052],[-38.448176,-12.943342],[-38.448275,-12.943191],[-38.4481,-12.943099],[-38.448166,-12.942998],[-38.447775,-12.942519],[-38.447409,-12.942285],[-38.447413,-12.942196],[-38.447274,-12.941864]]]}'::jsonb where codigo_ibge = '292740805220428';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.446076,-12.942425],[-38.446652,-12.943008],[-38.446446,-12.943633],[-38.447584,-12.943863],[-38.44778,-12.943669],[-38.44802,-12.943539],[-38.448176,-12.943342],[-38.447484,-12.943052],[-38.447238,-12.942897],[-38.446677,-12.942462],[-38.446433,-12.942169],[-38.446076,-12.942425]]]}'::jsonb where codigo_ibge = '292740805220429';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.444296,-12.942931],[-38.444565,-12.94321],[-38.444996,-12.943535],[-38.445384,-12.94366],[-38.446095,-12.943587],[-38.446446,-12.943633],[-38.446652,-12.943008],[-38.446076,-12.942425],[-38.445588,-12.942727],[-38.44527,-12.942322],[-38.444752,-12.942654],[-38.444707,-12.942623],[-38.444296,-12.942931]]]}'::jsonb where codigo_ibge = '292740805220430';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.444631,-12.944352],[-38.444607,-12.94513],[-38.444902,-12.94612],[-38.445616,-12.945862],[-38.445598,-12.945599],[-38.445854,-12.944589],[-38.444864,-12.944346],[-38.444631,-12.944352]]]}'::jsonb where codigo_ibge = '292740805220431';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.449906,-12.941477],[-38.44962,-12.942485],[-38.450137,-12.942536],[-38.450317,-12.941938],[-38.45054,-12.941915],[-38.450729,-12.941974],[-38.450959,-12.941976],[-38.450837,-12.941643],[-38.450893,-12.941601],[-38.450439,-12.940813],[-38.449906,-12.941477]]]}'::jsonb where codigo_ibge = '292740805220436';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45157,-12.941807],[-38.451908,-12.942233],[-38.451961,-12.94221],[-38.452075,-12.942111],[-38.452192,-12.941879],[-38.451939,-12.94165],[-38.452182,-12.94151],[-38.452401,-12.941641],[-38.452659,-12.940994],[-38.451968,-12.940598],[-38.451641,-12.940342],[-38.451356,-12.94059],[-38.451528,-12.940853],[-38.451522,-12.941456],[-38.45157,-12.941807]]]}'::jsonb where codigo_ibge = '292740805220437';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.462475,-12.972285],[-38.462901,-12.973179],[-38.463373,-12.973034],[-38.463482,-12.973353],[-38.463767,-12.973378],[-38.463714,-12.972602],[-38.463801,-12.972434],[-38.463617,-12.972284],[-38.463198,-12.972091],[-38.462541,-12.971997],[-38.462475,-12.972285]]]}'::jsonb where codigo_ibge = '292740805220438';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.451925,-12.950175],[-38.451979,-12.950367],[-38.451843,-12.950606],[-38.452065,-12.95164],[-38.452108,-12.95176],[-38.452233,-12.951733],[-38.452495,-12.952609],[-38.453089,-12.952578],[-38.453249,-12.952614],[-38.453391,-12.95256],[-38.453676,-12.952558],[-38.453821,-12.952482],[-38.453639,-12.951955],[-38.452655,-12.951087],[-38.453014,-12.950552],[-38.452403,-12.950285],[-38.452019,-12.950164],[-38.451925,-12.950175]]]}'::jsonb where codigo_ibge = '292740805220441';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.453496,-12.972886],[-38.45411,-12.973852],[-38.454555,-12.973492],[-38.455057,-12.972924],[-38.454895,-12.972798],[-38.454776,-12.972775],[-38.454676,-12.972978],[-38.454598,-12.972941],[-38.454323,-12.9727],[-38.454022,-12.972304],[-38.453496,-12.972886]]]}'::jsonb where codigo_ibge = '292740805220455';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45017,-12.951086],[-38.449996,-12.951963],[-38.45028,-12.95197],[-38.450724,-12.952256],[-38.451082,-12.952413],[-38.451324,-12.951739],[-38.450988,-12.951444],[-38.451142,-12.950478],[-38.450735,-12.950338],[-38.450683,-12.950522],[-38.450541,-12.950721],[-38.450402,-12.950725],[-38.45033,-12.951122],[-38.45017,-12.951086]]]}'::jsonb where codigo_ibge = '292740805220457';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.455486,-12.967645],[-38.455608,-12.967869],[-38.455493,-12.967896],[-38.45545,-12.967855],[-38.45479,-12.96818],[-38.454542,-12.968211],[-38.454284,-12.96834],[-38.453964,-12.96871],[-38.453756,-12.969397],[-38.454021,-12.969281],[-38.454401,-12.968932],[-38.454704,-12.96877],[-38.454969,-12.968698],[-38.455496,-12.968711],[-38.455488,-12.968148],[-38.455774,-12.967996],[-38.455889,-12.968066],[-38.456109,-12.967907],[-38.455812,-12.967445],[-38.455734,-12.967446],[-38.455486,-12.967645]]]}'::jsonb where codigo_ibge = '292740805220459';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.450891,-12.946563],[-38.451235,-12.946592],[-38.451494,-12.94746],[-38.451185,-12.947669],[-38.451278,-12.948074],[-38.452384,-12.94728],[-38.452466,-12.947121],[-38.452632,-12.946428],[-38.452493,-12.946255],[-38.452363,-12.946216],[-38.452078,-12.946264],[-38.451117,-12.946228],[-38.450871,-12.946339],[-38.450891,-12.946563]]]}'::jsonb where codigo_ibge = '292740805220460';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.462931,-12.975652],[-38.463136,-12.975912],[-38.463232,-12.975835],[-38.463444,-12.975946],[-38.463622,-12.975547],[-38.463463,-12.975468],[-38.463711,-12.9751],[-38.463759,-12.974605],[-38.463534,-12.974577],[-38.463514,-12.974697],[-38.463092,-12.975446],[-38.463102,-12.975493],[-38.462931,-12.975652]]]}'::jsonb where codigo_ibge = '292740805220518';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.459027,-12.973293],[-38.459257,-12.973516],[-38.459611,-12.973979],[-38.459874,-12.974218],[-38.4601,-12.974536],[-38.460554,-12.974466],[-38.460336,-12.974022],[-38.460238,-12.973912],[-38.459781,-12.973628],[-38.459207,-12.973146],[-38.459027,-12.973293]]]}'::jsonb where codigo_ibge = '292740805220519';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.459411,-12.974632],[-38.4601,-12.974536],[-38.459874,-12.974218],[-38.459611,-12.973979],[-38.459257,-12.973516],[-38.459027,-12.973293],[-38.458682,-12.973497],[-38.458898,-12.97394],[-38.458716,-12.974007],[-38.459252,-12.974388],[-38.459373,-12.974509],[-38.459411,-12.974632]]]}'::jsonb where codigo_ibge = '292740805220520';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.459305,-12.967222],[-38.459657,-12.967524],[-38.459893,-12.967664],[-38.460828,-12.966275],[-38.460236,-12.96585],[-38.459305,-12.967222]]]}'::jsonb where codigo_ibge = '292740805220521';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458839,-12.969281],[-38.45963,-12.970131],[-38.46008,-12.96988],[-38.459974,-12.969653],[-38.459395,-12.969248],[-38.458581,-12.96829],[-38.458298,-12.968159],[-38.457991,-12.96812],[-38.458277,-12.968583],[-38.458839,-12.969281]]]}'::jsonb where codigo_ibge = '292740805220522';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45509,-12.973715],[-38.454971,-12.974436],[-38.4554,-12.974636],[-38.455716,-12.974673],[-38.455988,-12.974597],[-38.456142,-12.974478],[-38.456317,-12.9742],[-38.456138,-12.974107],[-38.455884,-12.973808],[-38.455434,-12.973613],[-38.455236,-12.97354],[-38.455177,-12.973726],[-38.45509,-12.973715]]]}'::jsonb where codigo_ibge = '292740805220523';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.449724,-12.973676],[-38.451729,-12.974735],[-38.451778,-12.974447],[-38.451778,-12.973805],[-38.451978,-12.973463],[-38.452581,-12.972059],[-38.453135,-12.971596],[-38.453575,-12.971427],[-38.453326,-12.970885],[-38.453154,-12.970334],[-38.452858,-12.970271],[-38.452537,-12.97108],[-38.45202,-12.971739],[-38.449724,-12.973676]]]}'::jsonb where codigo_ibge = '292740805220524';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.453756,-12.969397],[-38.453706,-12.969982],[-38.454067,-12.971197],[-38.454347,-12.971082],[-38.454145,-12.97032],[-38.454147,-12.970113],[-38.453957,-12.969798],[-38.454872,-12.969103],[-38.455608,-12.969067],[-38.45623,-12.968805],[-38.456178,-12.968708],[-38.456061,-12.968699],[-38.454905,-12.968708],[-38.454443,-12.968903],[-38.454021,-12.969281],[-38.453756,-12.969397]]]}'::jsonb where codigo_ibge = '292740805220525';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.445634,-12.938811],[-38.445647,-12.93934],[-38.445693,-12.939376],[-38.446926,-12.939318],[-38.44677,-12.939007],[-38.446621,-12.938531],[-38.446684,-12.938491],[-38.4465,-12.938285],[-38.446224,-12.938369],[-38.445634,-12.938811]]]}'::jsonb where codigo_ibge = '292740805220533';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.444167,-12.939062],[-38.444095,-12.939132],[-38.444064,-12.93926],[-38.444179,-12.939485],[-38.444566,-12.939465],[-38.444566,-12.939529],[-38.445261,-12.939487],[-38.445274,-12.939814],[-38.446949,-12.939723],[-38.446961,-12.939367],[-38.446926,-12.939318],[-38.445693,-12.939376],[-38.445647,-12.93934],[-38.445637,-12.938956],[-38.444167,-12.939062]]]}'::jsonb where codigo_ibge = '292740805220534';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.445274,-12.949702],[-38.445199,-12.950749],[-38.445151,-12.950796],[-38.445149,-12.951395],[-38.4453,-12.95172],[-38.445541,-12.951623],[-38.445527,-12.951308],[-38.445651,-12.950416],[-38.44576,-12.950126],[-38.445787,-12.949656],[-38.446002,-12.94919],[-38.445581,-12.949008],[-38.445274,-12.949702]]]}'::jsonb where codigo_ibge = '292740805220538';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.445616,-12.945862],[-38.444902,-12.94612],[-38.444423,-12.947706],[-38.445433,-12.94787],[-38.445661,-12.947444],[-38.445985,-12.947525],[-38.44618,-12.947519],[-38.446367,-12.947439],[-38.446152,-12.947021],[-38.445967,-12.94634],[-38.445906,-12.945832],[-38.445616,-12.945862]]]}'::jsonb where codigo_ibge = '292740805220539';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.447819,-12.946821],[-38.448075,-12.947198],[-38.448487,-12.947154],[-38.449585,-12.946852],[-38.449415,-12.946458],[-38.449687,-12.946349],[-38.449773,-12.946378],[-38.450114,-12.946268],[-38.450427,-12.946242],[-38.450387,-12.94587],[-38.450199,-12.945813],[-38.449672,-12.945953],[-38.447819,-12.946821]]]}'::jsonb where codigo_ibge = '292740805220544';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.443049,-12.941076],[-38.443511,-12.941508],[-38.443933,-12.942032],[-38.444052,-12.942021],[-38.444736,-12.941557],[-38.445056,-12.941265],[-38.444378,-12.940508],[-38.444403,-12.940354],[-38.444124,-12.939955],[-38.443851,-12.940138],[-38.443049,-12.941076]]]}'::jsonb where codigo_ibge = '292740805220545';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456784,-12.969781],[-38.456426,-12.969934],[-38.456172,-12.969806],[-38.45593,-12.969963],[-38.455765,-12.970005],[-38.455728,-12.970203],[-38.456017,-12.970676],[-38.456221,-12.971119],[-38.457246,-12.970955],[-38.457127,-12.970376],[-38.45694,-12.969909],[-38.456784,-12.969781]]]}'::jsonb where codigo_ibge = '292740805220560';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.454347,-12.971082],[-38.454559,-12.971473],[-38.45464,-12.971497],[-38.454871,-12.971384],[-38.455123,-12.971182],[-38.454943,-12.970923],[-38.455362,-12.970501],[-38.455208,-12.970365],[-38.454951,-12.970625],[-38.454808,-12.970456],[-38.454601,-12.970069],[-38.454179,-12.969617],[-38.453957,-12.969798],[-38.454147,-12.970113],[-38.454145,-12.97032],[-38.454347,-12.971082]]]}'::jsonb where codigo_ibge = '292740805220561';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448505,-12.949518],[-38.448408,-12.949925],[-38.448389,-12.95026],[-38.448497,-12.950271],[-38.449345,-12.950013],[-38.450247,-12.949445],[-38.449948,-12.949112],[-38.449512,-12.949469],[-38.44947,-12.949564],[-38.449089,-12.949743],[-38.448574,-12.949826],[-38.448618,-12.949511],[-38.448505,-12.949518]]]}'::jsonb where codigo_ibge = '292740805220564';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448144,-12.951334],[-38.44692,-12.95232],[-38.447237,-12.952913],[-38.447463,-12.952834],[-38.447577,-12.952629],[-38.448481,-12.951724],[-38.448533,-12.951323],[-38.448455,-12.951162],[-38.448144,-12.951334]]]}'::jsonb where codigo_ibge = '292740805220578';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.446973,-12.951438],[-38.447472,-12.951851],[-38.448144,-12.951334],[-38.448455,-12.951162],[-38.448134,-12.950681],[-38.447629,-12.950767],[-38.446972,-12.950657],[-38.446883,-12.951128],[-38.446973,-12.951438]]]}'::jsonb where codigo_ibge = '292740805220579';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.457563,-12.971667],[-38.457712,-12.971923],[-38.458078,-12.972345],[-38.458444,-12.973008],[-38.458775,-12.972729],[-38.459165,-12.972308],[-38.458933,-12.972115],[-38.458161,-12.971731],[-38.457957,-12.971412],[-38.457563,-12.971667]]]}'::jsonb where codigo_ibge = '292740805220582';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.452499,-12.972231],[-38.452371,-12.972525],[-38.452809,-12.972806],[-38.452981,-12.972978],[-38.45308,-12.972866],[-38.453146,-12.972925],[-38.453292,-12.973103],[-38.453749,-12.973962],[-38.454075,-12.973812],[-38.453496,-12.972886],[-38.454066,-12.972256],[-38.453833,-12.972097],[-38.453627,-12.97206],[-38.453334,-12.97228],[-38.453124,-12.972558],[-38.452499,-12.972231]]]}'::jsonb where codigo_ibge = '292740805220593';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.449276,-12.948155],[-38.449438,-12.948312],[-38.449575,-12.948632],[-38.449769,-12.948914],[-38.450175,-12.949408],[-38.450496,-12.949153],[-38.450778,-12.948724],[-38.450554,-12.948633],[-38.45018,-12.948338],[-38.449954,-12.948223],[-38.449594,-12.948134],[-38.449276,-12.948155]]]}'::jsonb where codigo_ibge = '292740805220595';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.469788,-12.963619],[-38.468908,-12.96382],[-38.46844,-12.963819],[-38.46797,-12.963962],[-38.468896,-12.964208],[-38.467849,-12.964412],[-38.467993,-12.965256],[-38.468985,-12.964929],[-38.469564,-12.964912],[-38.470128,-12.965056],[-38.47081,-12.965357],[-38.472397,-12.965539],[-38.47241,-12.965366],[-38.472357,-12.965365],[-38.472366,-12.965309],[-38.472242,-12.965299],[-38.472243,-12.965263],[-38.471921,-12.965273],[-38.471898,-12.965128],[-38.471832,-12.965128],[-38.471842,-12.964647],[-38.471446,-12.964003],[-38.471402,-12.963839],[-38.470727,-12.963493],[-38.469788,-12.963619]]]}'::jsonb where codigo_ibge = '292740805220682';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.4725,-12.967598],[-38.472197,-12.966902],[-38.472212,-12.966756],[-38.472286,-12.966646],[-38.472033,-12.966697],[-38.47184,-12.966676],[-38.471667,-12.966629],[-38.471486,-12.966444],[-38.47162,-12.967943],[-38.471831,-12.968219],[-38.4725,-12.967598]]]}'::jsonb where codigo_ibge = '292740805220687';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.470384,-12.966243],[-38.470663,-12.966871],[-38.470971,-12.967401],[-38.471024,-12.967846],[-38.47117,-12.968313],[-38.471453,-12.96857],[-38.471664,-12.968877],[-38.471737,-12.969073],[-38.471706,-12.969194],[-38.47162,-12.969285],[-38.4712,-12.969419],[-38.4711,-12.969501],[-38.470875,-12.970002],[-38.470361,-12.970783],[-38.470921,-12.971015],[-38.471343,-12.971516],[-38.471951,-12.97187],[-38.472396,-12.972117],[-38.47356,-12.972483],[-38.474028,-12.972871],[-38.474243,-12.973474],[-38.47477,-12.973859],[-38.47476,-12.973941],[-38.474221,-12.974669],[-38.474317,-12.974738],[-38.474547,-12.974774],[-38.475157,-12.975261],[-38.47673,-12.974545],[-38.476339,-12.973993],[-38.475923,-12.973177],[-38.475659,-12.972233],[-38.475579,-12.971395],[-38.475624,-12.970632],[-38.475767,-12.969914],[-38.4761,-12.969016],[-38.476679,-12.967803],[-38.475724,-12.967361],[-38.47485,-12.966839],[-38.474535,-12.966798],[-38.474462,-12.966845],[-38.474373,-12.967231],[-38.474235,-12.967529],[-38.474141,-12.967555],[-38.473909,-12.967356],[-38.473658,-12.96726],[-38.473455,-12.96737],[-38.473134,-12.967422],[-38.47273,-12.967617],[-38.472568,-12.967568],[-38.471831,-12.968219],[-38.47162,-12.967943],[-38.471486,-12.966444],[-38.471667,-12.966629],[-38.472033,-12.966697],[-38.472212,-12.966682],[-38.472544,-12.966509],[-38.473501,-12.966143],[-38.474083,-12.966232],[-38.473494,-12.965786],[-38.472772,-12.965534],[-38.472501,-12.965576],[-38.470972,-12.965389],[-38.470622,-12.965293],[-38.470384,-12.966243]]]}'::jsonb where codigo_ibge = '292740805220688';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.472286,-12.966646],[-38.472212,-12.966756],[-38.472197,-12.966902],[-38.4725,-12.967598],[-38.472568,-12.967568],[-38.47273,-12.967617],[-38.473134,-12.967422],[-38.473455,-12.96737],[-38.473658,-12.96726],[-38.473909,-12.967356],[-38.474141,-12.967555],[-38.474235,-12.967529],[-38.474373,-12.967231],[-38.474462,-12.966845],[-38.474535,-12.966798],[-38.47485,-12.966839],[-38.474083,-12.966232],[-38.473665,-12.966149],[-38.473317,-12.966193],[-38.472286,-12.966646]]]}'::jsonb where codigo_ibge = '292740805220689';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.464933,-12.975486],[-38.46381,-12.977278],[-38.463755,-12.977775],[-38.463547,-12.977855],[-38.463393,-12.977856],[-38.463224,-12.978084],[-38.464966,-12.979308],[-38.465124,-12.979384],[-38.465828,-12.97953],[-38.466123,-12.979659],[-38.466418,-12.980024],[-38.467223,-12.979579],[-38.468217,-12.979172],[-38.471601,-12.978022],[-38.471362,-12.977189],[-38.470765,-12.976673],[-38.469254,-12.976329],[-38.468577,-12.97629],[-38.468061,-12.976045],[-38.467914,-12.975844],[-38.467535,-12.976239],[-38.467269,-12.976401],[-38.466732,-12.976111],[-38.465706,-12.975655],[-38.464933,-12.975486]]]}'::jsonb where codigo_ibge = '292740805220691';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.461539,-12.972738],[-38.460885,-12.973164],[-38.460573,-12.973502],[-38.461112,-12.974075],[-38.461356,-12.97389],[-38.461611,-12.973464],[-38.461873,-12.973289],[-38.461539,-12.972738]]]}'::jsonb where codigo_ibge = '292740805220700';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.461112,-12.974075],[-38.461316,-12.974353],[-38.461863,-12.974266],[-38.462028,-12.974013],[-38.461931,-12.973978],[-38.46195,-12.973815],[-38.461833,-12.973807],[-38.461911,-12.97341],[-38.461873,-12.973289],[-38.461611,-12.973464],[-38.461356,-12.97389],[-38.461112,-12.974075]]]}'::jsonb where codigo_ibge = '292740805220701';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.463027,-12.975804],[-38.462541,-12.976216],[-38.462608,-12.976541],[-38.462141,-12.977187],[-38.463072,-12.977924],[-38.462726,-12.976892],[-38.462777,-12.976698],[-38.46311,-12.976422],[-38.463599,-12.976397],[-38.463599,-12.976529],[-38.463729,-12.976532],[-38.463713,-12.976743],[-38.464142,-12.976762],[-38.464933,-12.975486],[-38.465004,-12.975347],[-38.464873,-12.975242],[-38.464874,-12.975141],[-38.465113,-12.974879],[-38.46462,-12.974682],[-38.463759,-12.974605],[-38.463711,-12.9751],[-38.463463,-12.975468],[-38.463622,-12.975547],[-38.463444,-12.975946],[-38.463232,-12.975835],[-38.463136,-12.975912],[-38.463027,-12.975804]]]}'::jsonb where codigo_ibge = '292740805220702';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456462,-12.968652],[-38.455849,-12.969666],[-38.455765,-12.970005],[-38.45593,-12.969963],[-38.456172,-12.969806],[-38.456426,-12.969934],[-38.456754,-12.969822],[-38.456784,-12.969781],[-38.456574,-12.969523],[-38.456655,-12.96943],[-38.456354,-12.96919],[-38.456894,-12.968561],[-38.457408,-12.968125],[-38.457261,-12.96789],[-38.45707,-12.968008],[-38.456462,-12.968652]]]}'::jsonb where codigo_ibge = '292740805220704';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456784,-12.969781],[-38.457726,-12.968928],[-38.457084,-12.968382],[-38.456354,-12.96919],[-38.456655,-12.96943],[-38.456574,-12.969523],[-38.456784,-12.969781]]]}'::jsonb where codigo_ibge = '292740805220705';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458757,-12.971303],[-38.459454,-12.97195],[-38.460238,-12.971254],[-38.460059,-12.970856],[-38.459526,-12.971192],[-38.459303,-12.970893],[-38.45914,-12.97096],[-38.458757,-12.971303]]]}'::jsonb where codigo_ibge = '292740805220706';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458993,-12.970601],[-38.45855,-12.971063],[-38.458757,-12.971303],[-38.45914,-12.97096],[-38.459303,-12.970893],[-38.459526,-12.971192],[-38.460059,-12.970856],[-38.459896,-12.97049],[-38.45963,-12.970131],[-38.458986,-12.970539],[-38.458993,-12.970601]]]}'::jsonb where codigo_ibge = '292740805220707';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.456773,-12.972015],[-38.456811,-12.972217],[-38.456388,-12.972326],[-38.456429,-12.972495],[-38.456537,-12.972626],[-38.456866,-12.973365],[-38.457276,-12.973294],[-38.45719,-12.972318],[-38.457038,-12.971928],[-38.456773,-12.972015]]]}'::jsonb where codigo_ibge = '292740805220708';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.457038,-12.971928],[-38.45719,-12.972318],[-38.457276,-12.973294],[-38.457751,-12.973257],[-38.458067,-12.973168],[-38.45795,-12.972837],[-38.457638,-12.972488],[-38.457498,-12.972205],[-38.457494,-12.972085],[-38.457255,-12.971852],[-38.457038,-12.971928]]]}'::jsonb where codigo_ibge = '292740805220709';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.457084,-12.965792],[-38.457403,-12.966173],[-38.457406,-12.966292],[-38.457581,-12.966324],[-38.457469,-12.966757],[-38.457514,-12.966766],[-38.457365,-12.96703],[-38.457753,-12.967363],[-38.457883,-12.967586],[-38.458331,-12.967268],[-38.458444,-12.967071],[-38.45868,-12.966866],[-38.458718,-12.9668],[-38.458572,-12.966722],[-38.458584,-12.966684],[-38.458837,-12.966584],[-38.458865,-12.966354],[-38.458757,-12.966301],[-38.458526,-12.966339],[-38.458291,-12.966215],[-38.458219,-12.965929],[-38.457577,-12.965381],[-38.457084,-12.965792]]]}'::jsonb where codigo_ibge = '292740805220710';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458865,-12.966354],[-38.458837,-12.966584],[-38.458584,-12.966684],[-38.458572,-12.966722],[-38.458718,-12.9668],[-38.45868,-12.966866],[-38.458444,-12.967071],[-38.458331,-12.967268],[-38.457883,-12.967586],[-38.457959,-12.967836],[-38.457877,-12.967965],[-38.457991,-12.96812],[-38.458298,-12.968159],[-38.458581,-12.96829],[-38.458766,-12.968079],[-38.458725,-12.967961],[-38.458996,-12.967525],[-38.458841,-12.967084],[-38.459187,-12.966785],[-38.459006,-12.966458],[-38.458865,-12.966354]]]}'::jsonb where codigo_ibge = '292740805220711';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.443924,-12.938626],[-38.443592,-12.938914],[-38.443296,-12.939068],[-38.442936,-12.9395],[-38.442916,-12.939633],[-38.442744,-12.939757],[-38.44265,-12.939987],[-38.442626,-12.940234],[-38.442398,-12.940487],[-38.442257,-12.940728],[-38.441898,-12.941068],[-38.441684,-12.94153],[-38.441735,-12.941677],[-38.442111,-12.941874],[-38.44235,-12.942076],[-38.442508,-12.942403],[-38.442566,-12.942801],[-38.442655,-12.942832],[-38.442712,-12.942731],[-38.443128,-12.942661],[-38.443868,-12.942721],[-38.444075,-12.942583],[-38.444246,-12.942355],[-38.444942,-12.94194],[-38.444977,-12.94184],[-38.445747,-12.941126],[-38.446178,-12.940991],[-38.445931,-12.940467],[-38.445897,-12.940214],[-38.44558,-12.940191],[-38.444921,-12.940241],[-38.444576,-12.9402],[-38.444636,-12.94044],[-38.445027,-12.940913],[-38.445006,-12.940943],[-38.445296,-12.941248],[-38.444828,-12.941766],[-38.44406,-12.942265],[-38.444048,-12.942421],[-38.44395,-12.94245],[-38.44371,-12.942452],[-38.443224,-12.942305],[-38.442598,-12.941746],[-38.442327,-12.941577],[-38.442191,-12.94132],[-38.442743,-12.94036],[-38.443192,-12.939456],[-38.443603,-12.939304],[-38.443847,-12.939102],[-38.444167,-12.939062],[-38.444308,-12.938875],[-38.444298,-12.938577],[-38.443924,-12.938626]]]}'::jsonb where codigo_ibge = '292740805220719';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.443582,-12.949478],[-38.443344,-12.949856],[-38.443252,-12.950199],[-38.443732,-12.950246],[-38.443988,-12.950147],[-38.444414,-12.950099],[-38.445222,-12.950138],[-38.445232,-12.949898],[-38.444955,-12.949848],[-38.445068,-12.949484],[-38.444771,-12.949439],[-38.443833,-12.949589],[-38.443582,-12.949478]]]}'::jsonb where codigo_ibge = '292740805220723';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.44392,-12.948947],[-38.443582,-12.949478],[-38.443833,-12.949589],[-38.44487,-12.949433],[-38.445068,-12.949484],[-38.444955,-12.949848],[-38.445232,-12.949898],[-38.445274,-12.949702],[-38.445581,-12.949008],[-38.44527,-12.948755],[-38.445165,-12.948778],[-38.444975,-12.948732],[-38.444209,-12.948943],[-38.44392,-12.948947]]]}'::jsonb where codigo_ibge = '292740805220724';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.443972,-12.951545],[-38.444114,-12.951749],[-38.444444,-12.951996],[-38.4453,-12.95172],[-38.445149,-12.951395],[-38.445151,-12.950796],[-38.445199,-12.950749],[-38.445196,-12.950567],[-38.444291,-12.950447],[-38.444131,-12.951279],[-38.443972,-12.951545]]]}'::jsonb where codigo_ibge = '292740805220725';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.443252,-12.950199],[-38.443229,-12.950546],[-38.443359,-12.950806],[-38.443972,-12.951545],[-38.444131,-12.951279],[-38.444291,-12.950447],[-38.445196,-12.950567],[-38.445222,-12.950138],[-38.444414,-12.950099],[-38.443988,-12.950147],[-38.443732,-12.950246],[-38.443252,-12.950199]]]}'::jsonb where codigo_ibge = '292740805220726';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.451908,-12.942233],[-38.450914,-12.942565],[-38.45069,-12.942583],[-38.44962,-12.942485],[-38.44915,-12.943652],[-38.449206,-12.943627],[-38.449347,-12.943782],[-38.449686,-12.943902],[-38.450188,-12.943923],[-38.450504,-12.94381],[-38.451898,-12.943067],[-38.452279,-12.942938],[-38.452361,-12.94255],[-38.452405,-12.94256],[-38.45258,-12.942059],[-38.45231,-12.941916],[-38.452401,-12.941641],[-38.452182,-12.94151],[-38.451939,-12.94165],[-38.452192,-12.941879],[-38.452075,-12.942111],[-38.451908,-12.942233]]]}'::jsonb where codigo_ibge = '292740805220728';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.45221,-12.950229],[-38.453014,-12.950552],[-38.453478,-12.949774],[-38.453575,-12.949723],[-38.453727,-12.949743],[-38.453791,-12.948999],[-38.453627,-12.94878],[-38.453626,-12.948555],[-38.453569,-12.948673],[-38.453671,-12.949117],[-38.452824,-12.949879],[-38.452329,-12.950198],[-38.45221,-12.950229]]]}'::jsonb where codigo_ibge = '292740805220731';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.444124,-12.939955],[-38.444403,-12.940354],[-38.444378,-12.940508],[-38.445056,-12.941265],[-38.444736,-12.941557],[-38.444052,-12.942021],[-38.443933,-12.942032],[-38.443511,-12.941508],[-38.443049,-12.941076],[-38.442821,-12.941276],[-38.442683,-12.941332],[-38.442201,-12.941377],[-38.442327,-12.941577],[-38.442598,-12.941746],[-38.443224,-12.942305],[-38.44371,-12.942452],[-38.444048,-12.942421],[-38.44406,-12.942265],[-38.444828,-12.941766],[-38.445296,-12.941248],[-38.445006,-12.940943],[-38.445027,-12.940913],[-38.444636,-12.94044],[-38.444576,-12.9402],[-38.444419,-12.939949],[-38.44422,-12.939919],[-38.444124,-12.939955]]]}'::jsonb where codigo_ibge = '292740805220739';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.442201,-12.941377],[-38.442683,-12.941332],[-38.442821,-12.941276],[-38.443049,-12.941076],[-38.443851,-12.940138],[-38.444066,-12.939972],[-38.444302,-12.939919],[-38.444398,-12.939821],[-38.444109,-12.939489],[-38.444179,-12.939485],[-38.444097,-12.939387],[-38.444064,-12.939227],[-38.444167,-12.939062],[-38.443847,-12.939102],[-38.443603,-12.939304],[-38.443192,-12.939456],[-38.442743,-12.94036],[-38.442191,-12.94132],[-38.442201,-12.941377]]]}'::jsonb where codigo_ibge = '292740805220740';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448846,-12.94413],[-38.449684,-12.944589],[-38.450047,-12.944715],[-38.450197,-12.944999],[-38.451422,-12.945471],[-38.451368,-12.945841],[-38.451741,-12.945977],[-38.452153,-12.946032],[-38.452584,-12.945905],[-38.452829,-12.945996],[-38.452752,-12.945713],[-38.45199,-12.94542],[-38.451774,-12.944958],[-38.451394,-12.944628],[-38.450961,-12.944369],[-38.45065,-12.944348],[-38.450169,-12.944519],[-38.44985,-12.944489],[-38.449364,-12.944059],[-38.449077,-12.943738],[-38.448846,-12.94413]]]}'::jsonb where codigo_ibge = '292740805220755';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.470699,-12.968448],[-38.470209,-12.968707],[-38.470103,-12.968956],[-38.470167,-12.969175],[-38.470334,-12.9693],[-38.470449,-12.96932],[-38.470922,-12.969058],[-38.471315,-12.968924],[-38.471544,-12.968728],[-38.471413,-12.968524],[-38.47121,-12.968386],[-38.471135,-12.968238],[-38.471024,-12.967846],[-38.470971,-12.967401],[-38.470556,-12.966658],[-38.470226,-12.965803],[-38.470098,-12.965645],[-38.469909,-12.96552],[-38.469681,-12.965489],[-38.469462,-12.965626],[-38.469462,-12.965939],[-38.470014,-12.9671],[-38.470744,-12.968259],[-38.470699,-12.968448]]]}'::jsonb where codigo_ibge = '292740805220757';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.469102,-12.967837],[-38.468759,-12.968851],[-38.468765,-12.969133],[-38.468872,-12.969564],[-38.469284,-12.970113],[-38.469708,-12.970513],[-38.470042,-12.970684],[-38.470361,-12.970783],[-38.470875,-12.970002],[-38.4711,-12.969501],[-38.4712,-12.969419],[-38.471654,-12.96926],[-38.471723,-12.969156],[-38.471721,-12.968991],[-38.471544,-12.968728],[-38.471315,-12.968924],[-38.470922,-12.969058],[-38.470529,-12.969308],[-38.470334,-12.9693],[-38.470167,-12.969175],[-38.470106,-12.969071],[-38.470147,-12.968804],[-38.470209,-12.968707],[-38.470448,-12.968613],[-38.470122,-12.968597],[-38.469577,-12.968477],[-38.469742,-12.968134],[-38.46985,-12.967693],[-38.469817,-12.96722],[-38.469315,-12.967697],[-38.469102,-12.967837]]]}'::jsonb where codigo_ibge = '292740805220758';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.468312,-12.96515],[-38.466905,-12.965703],[-38.466175,-12.966202],[-38.467009,-12.967249],[-38.467031,-12.967331],[-38.467006,-12.967455],[-38.466904,-12.967562],[-38.466702,-12.967579],[-38.466468,-12.967472],[-38.466191,-12.967872],[-38.466184,-12.968103],[-38.466508,-12.968472],[-38.466568,-12.968702],[-38.46651,-12.96886],[-38.466161,-12.969025],[-38.466127,-12.969087],[-38.466742,-12.969256],[-38.467011,-12.969442],[-38.467123,-12.969577],[-38.467156,-12.969659],[-38.467076,-12.970452],[-38.467098,-12.970811],[-38.467165,-12.971036],[-38.46739,-12.970986],[-38.467436,-12.971095],[-38.46782,-12.971261],[-38.467957,-12.971255],[-38.468309,-12.971063],[-38.468216,-12.970933],[-38.467892,-12.970796],[-38.467772,-12.970655],[-38.467774,-12.970272],[-38.46815,-12.969857],[-38.468178,-12.969565],[-38.468095,-12.969311],[-38.467756,-12.969052],[-38.467637,-12.968883],[-38.467638,-12.968247],[-38.467854,-12.967799],[-38.468102,-12.967499],[-38.468389,-12.96734],[-38.468974,-12.967201],[-38.469244,-12.966901],[-38.468312,-12.96515]]]}'::jsonb where codigo_ibge = '292740805220761';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.464778,-12.969214],[-38.46491,-12.969719],[-38.465449,-12.971008],[-38.465521,-12.971157],[-38.465865,-12.971489],[-38.465835,-12.971675],[-38.466462,-12.971822],[-38.466585,-12.971949],[-38.466831,-12.971832],[-38.467047,-12.972164],[-38.467279,-12.972253],[-38.468279,-12.972463],[-38.469759,-12.973132],[-38.469955,-12.972824],[-38.470261,-12.972122],[-38.470235,-12.972003],[-38.47048,-12.971465],[-38.47048,-12.971368],[-38.470409,-12.971269],[-38.470241,-12.971212],[-38.470072,-12.971255],[-38.469652,-12.971605],[-38.469539,-12.971643],[-38.469122,-12.971599],[-38.4686,-12.971629],[-38.468439,-12.971498],[-38.468309,-12.971063],[-38.467957,-12.971255],[-38.46782,-12.971261],[-38.467436,-12.971095],[-38.46739,-12.970986],[-38.467165,-12.971036],[-38.467098,-12.970811],[-38.467076,-12.970452],[-38.467156,-12.969659],[-38.467011,-12.969442],[-38.466742,-12.969256],[-38.466125,-12.969091],[-38.466101,-12.969316],[-38.466431,-12.969575],[-38.466492,-12.969781],[-38.466218,-12.970596],[-38.466124,-12.970647],[-38.466048,-12.970577],[-38.465991,-12.970189],[-38.465559,-12.969546],[-38.465439,-12.969188],[-38.464778,-12.969214]]]}'::jsonb where codigo_ibge = '292740805220762';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.461982,-12.967061],[-38.461905,-12.967432],[-38.461841,-12.968303],[-38.461998,-12.969621],[-38.462529,-12.969873],[-38.462849,-12.969801],[-38.463062,-12.970175],[-38.463144,-12.970114],[-38.463347,-12.970337],[-38.463635,-12.97049],[-38.463755,-12.970379],[-38.463689,-12.970177],[-38.46349,-12.969799],[-38.463236,-12.969473],[-38.463149,-12.969185],[-38.46323,-12.968842],[-38.463581,-12.968386],[-38.464652,-12.967658],[-38.46521,-12.967187],[-38.465309,-12.966887],[-38.464407,-12.967049],[-38.464436,-12.967317],[-38.463878,-12.967391],[-38.463834,-12.96731],[-38.463329,-12.967601],[-38.462961,-12.967725],[-38.462712,-12.967696],[-38.461982,-12.967061]]]}'::jsonb where codigo_ibge = '292740805220763';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.46613,-12.966215],[-38.46549,-12.966382],[-38.464516,-12.966483],[-38.463327,-12.966426],[-38.462776,-12.966463],[-38.462322,-12.966651],[-38.461982,-12.967061],[-38.462712,-12.967696],[-38.462961,-12.967725],[-38.463329,-12.967601],[-38.463834,-12.96731],[-38.463878,-12.967391],[-38.464436,-12.967317],[-38.464407,-12.967049],[-38.465309,-12.966887],[-38.466159,-12.966306],[-38.46613,-12.966215]]]}'::jsonb where codigo_ibge = '292740805220764';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.458581,-12.96829],[-38.459395,-12.969248],[-38.459974,-12.969653],[-38.46008,-12.96988],[-38.460298,-12.969739],[-38.46018,-12.969555],[-38.460351,-12.969413],[-38.460016,-12.969117],[-38.46006,-12.96896],[-38.459838,-12.968752],[-38.459967,-12.968355],[-38.459804,-12.968109],[-38.459925,-12.967946],[-38.459827,-12.967674],[-38.45989,-12.967662],[-38.459657,-12.967524],[-38.459222,-12.967155],[-38.459285,-12.966956],[-38.459187,-12.966785],[-38.458841,-12.967084],[-38.458996,-12.967525],[-38.458725,-12.967961],[-38.458766,-12.968079],[-38.458713,-12.968182],[-38.458581,-12.96829]]]}'::jsonb where codigo_ibge = '292740805220765';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.460298,-12.969739],[-38.46067,-12.969543],[-38.460917,-12.969956],[-38.461069,-12.96976],[-38.461321,-12.969914],[-38.461469,-12.969951],[-38.461814,-12.969699],[-38.461998,-12.969621],[-38.461964,-12.969226],[-38.461415,-12.968925],[-38.461153,-12.969223],[-38.460736,-12.968725],[-38.460438,-12.968546],[-38.460243,-12.968257],[-38.460116,-12.967819],[-38.45989,-12.967662],[-38.459827,-12.967674],[-38.459925,-12.967946],[-38.459804,-12.968109],[-38.459967,-12.968355],[-38.459838,-12.968752],[-38.46006,-12.96896],[-38.460016,-12.969117],[-38.460351,-12.969413],[-38.46018,-12.969555],[-38.460298,-12.969739]]]}'::jsonb where codigo_ibge = '292740805220766';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.448711,-12.951243],[-38.448847,-12.951564],[-38.448961,-12.951531],[-38.449158,-12.951655],[-38.449136,-12.951982],[-38.448855,-12.952194],[-38.448962,-12.952268],[-38.449082,-12.952256],[-38.449364,-12.952024],[-38.449948,-12.952057],[-38.450035,-12.95185],[-38.450084,-12.95148],[-38.449517,-12.951398],[-38.44918,-12.951229],[-38.44909,-12.951033],[-38.448711,-12.951243]]]}'::jsonb where codigo_ibge = '292740805220772';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.462094,-12.973015],[-38.462241,-12.973389],[-38.462242,-12.973608],[-38.462507,-12.973714],[-38.46302,-12.9738],[-38.463016,-12.973417],[-38.462687,-12.97277],[-38.462094,-12.973015]]]}'::jsonb where codigo_ibge = '292740805220774';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.461456,-12.971682],[-38.462094,-12.973015],[-38.462687,-12.97277],[-38.462475,-12.972285],[-38.462541,-12.971997],[-38.46204,-12.971835],[-38.461737,-12.971593],[-38.461456,-12.971682]]]}'::jsonb where codigo_ibge = '292740805220775';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.452359,-12.948647],[-38.452555,-12.94879],[-38.452808,-12.948439],[-38.453134,-12.948733],[-38.453329,-12.948511],[-38.45345,-12.948571],[-38.453538,-12.948528],[-38.453593,-12.948554],[-38.453596,-12.948254],[-38.453538,-12.948161],[-38.452931,-12.947737],[-38.452359,-12.948647]]]}'::jsonb where codigo_ibge = '292740805220776';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.463755,-12.970379],[-38.463744,-12.97054],[-38.463647,-12.970733],[-38.463031,-12.971103],[-38.463334,-12.971507],[-38.463636,-12.971702],[-38.464048,-12.971451],[-38.464368,-12.971759],[-38.464653,-12.971785],[-38.465021,-12.972015],[-38.465237,-12.972323],[-38.465429,-12.97217],[-38.46585,-12.971684],[-38.465587,-12.971622],[-38.465217,-12.971366],[-38.465128,-12.971236],[-38.463812,-12.970331],[-38.463755,-12.970379]]]}'::jsonb where codigo_ibge = '292740805220780';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.466431,-12.963678],[-38.465732,-12.963827],[-38.465757,-12.964003],[-38.465587,-12.964307],[-38.465869,-12.964354],[-38.465899,-12.964412],[-38.466,-12.964341],[-38.465955,-12.964196],[-38.466036,-12.964024],[-38.467117,-12.963932],[-38.467365,-12.965509],[-38.467993,-12.965256],[-38.467849,-12.964412],[-38.468896,-12.964208],[-38.467996,-12.963971],[-38.467172,-12.96369],[-38.467107,-12.963616],[-38.466431,-12.963678]]]}'::jsonb where codigo_ibge = '292740805220786';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.451398,-12.941892],[-38.450729,-12.941974],[-38.45054,-12.941915],[-38.450317,-12.941938],[-38.450137,-12.942536],[-38.450914,-12.942565],[-38.451908,-12.942233],[-38.45157,-12.941807],[-38.451398,-12.941892]]]}'::jsonb where codigo_ibge = '292740805220796';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.450678,-12.940473],[-38.450439,-12.940813],[-38.450893,-12.941601],[-38.450837,-12.941643],[-38.450959,-12.941976],[-38.451398,-12.941892],[-38.45157,-12.941807],[-38.451522,-12.941456],[-38.451528,-12.940853],[-38.451356,-12.94059],[-38.451641,-12.940342],[-38.451456,-12.940193],[-38.451246,-12.940129],[-38.450983,-12.94021],[-38.450678,-12.940473]]]}'::jsonb where codigo_ibge = '292740805220797';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.461863,-12.974266],[-38.460932,-12.974415],[-38.461091,-12.975077],[-38.461387,-12.975013],[-38.461767,-12.975155],[-38.462162,-12.975212],[-38.46254,-12.975011],[-38.462387,-12.974672],[-38.462327,-12.97438],[-38.461863,-12.974266]]]}'::jsonb where codigo_ibge = '292740805220805';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.461091,-12.975077],[-38.461043,-12.975266],[-38.460847,-12.975581],[-38.461291,-12.975997],[-38.461918,-12.976932],[-38.462141,-12.977187],[-38.462608,-12.976541],[-38.462541,-12.976216],[-38.463027,-12.975804],[-38.462686,-12.97524],[-38.462359,-12.975568],[-38.462225,-12.97562],[-38.462169,-12.975584],[-38.462039,-12.975198],[-38.461767,-12.975155],[-38.461387,-12.975013],[-38.461091,-12.975077]]]}'::jsonb where codigo_ibge = '292740805220806';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.444298,-12.938577],[-38.444308,-12.938875],[-38.444167,-12.939062],[-38.445637,-12.938956],[-38.445634,-12.938811],[-38.446224,-12.938369],[-38.4465,-12.938285],[-38.446684,-12.938491],[-38.446621,-12.938531],[-38.44677,-12.939007],[-38.446961,-12.939367],[-38.446966,-12.939776],[-38.447114,-12.939876],[-38.447409,-12.939887],[-38.447487,-12.940014],[-38.44741,-12.940487],[-38.447829,-12.940651],[-38.447778,-12.941058],[-38.447583,-12.941282],[-38.447758,-12.941531],[-38.447725,-12.941808],[-38.448252,-12.941876],[-38.449705,-12.942217],[-38.449906,-12.941477],[-38.450678,-12.940473],[-38.450056,-12.940339],[-38.449765,-12.940497],[-38.449363,-12.940579],[-38.448598,-12.940616],[-38.448361,-12.940525],[-38.447954,-12.939909],[-38.447649,-12.939309],[-38.44755,-12.938549],[-38.447655,-12.938405],[-38.447663,-12.937844],[-38.447619,-12.937829],[-38.447464,-12.937804],[-38.447319,-12.937911],[-38.447161,-12.937929],[-38.446723,-12.93778],[-38.446296,-12.937778],[-38.445981,-12.937893],[-38.445269,-12.93833],[-38.444298,-12.938577]]]}'::jsonb where codigo_ibge = '292740805220811';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.449932,-12.93908],[-38.450001,-12.939174],[-38.450056,-12.940339],[-38.450678,-12.940473],[-38.450983,-12.94021],[-38.451246,-12.940129],[-38.451456,-12.940193],[-38.451968,-12.940598],[-38.452212,-12.940718],[-38.452251,-12.940613],[-38.452399,-12.940464],[-38.452533,-12.939736],[-38.452034,-12.939598],[-38.452093,-12.939446],[-38.451684,-12.939701],[-38.451492,-12.939753],[-38.451118,-12.93961],[-38.450945,-12.939619],[-38.450769,-12.9397],[-38.450575,-12.939675],[-38.45035,-12.939409],[-38.450285,-12.939068],[-38.450103,-12.938676],[-38.44993,-12.938527],[-38.449932,-12.93908]]]}'::jsonb where codigo_ibge = '292740805220812';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.463771,-12.96345],[-38.463638,-12.963703],[-38.463695,-12.964059],[-38.463649,-12.964382],[-38.463352,-12.964462],[-38.463485,-12.9649],[-38.462943,-12.965164],[-38.463414,-12.966107],[-38.463289,-12.966426],[-38.4642,-12.966484],[-38.465036,-12.966437],[-38.464637,-12.964697],[-38.464567,-12.964012],[-38.464704,-12.963941],[-38.465274,-12.964079],[-38.465513,-12.964319],[-38.465587,-12.964307],[-38.465757,-12.964003],[-38.465732,-12.963827],[-38.46548,-12.963831],[-38.464952,-12.963616],[-38.464696,-12.963449],[-38.464806,-12.963187],[-38.464356,-12.9635],[-38.463771,-12.96345]]]}'::jsonb where codigo_ibge = '292740805220813';
update public.territories set geometria = '{"type":"Polygon","coordinates":[[[-38.462029,-12.963659],[-38.46184,-12.964307],[-38.461879,-12.96448],[-38.461824,-12.964495],[-38.461819,-12.964682],[-38.461968,-12.964667],[-38.462064,-12.964808],[-38.462621,-12.964519],[-38.462943,-12.965164],[-38.463485,-12.9649],[-38.463352,-12.964462],[-38.463649,-12.964382],[-38.463695,-12.964059],[-38.463638,-12.963703],[-38.463771,-12.96345],[-38.463368,-12.962999],[-38.462941,-12.963113],[-38.462966,-12.963235],[-38.462029,-12.963659]]]}'::jsonb where codigo_ibge = '292740805220814';

-- Observações
insert into public.observacoes (territorio_id, indicador_id, fonte_id, ano, valor, observacao)
select t.id, i.id, f.id, v.ano, v.valor, v.observacao
from (values
  ('2927408018', 'populacao', 'ibge_basico', 2022, 38329.0, null),
  ('2927408018', 'domicilios_ocupados', 'ibge_basico', 2022, 15458.0, null),
  ('2927408018', 'media_moradores', 'ibge_basico', 2022, 2.5, null),
  ('2927408018', 'area_km2', 'ibge_basico', 2022, 1.636208, null),
  ('2927408018', 'densidade', 'ibge_basico', 2022, 23425.507235, null),
  ('2927408018', 'pct_0_14', 'ibge_demografia', 2022, 18.007463, null),
  ('2927408018', 'pct_15_59', 'ibge_demografia', 2022, 67.004149, null),
  ('2927408018', 'pct_60_mais', 'ibge_demografia', 2022, 14.985779, null),
  ('2927408018', 'razao_dependencia', 'ibge_demografia', 2022, 49.240595, null),
  ('2927408018', 'taxa_alfabetizacao', 'ibge_alfabetizacao', 2022, 95.040428, null),
  ('2927408018', 'pct_pretos_pardos', 'ibge_cor_raca', 2022, 91.495195, null),
  ('2927408018', 'renda_media_responsavel', 'ibge_renda', 2022, 2035.87, null),
  ('2927408018', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('2927408018', 'renda_mediana_sm', 'ibge_renda', 2022, 1.0, null),
  ('2927408018', 'razao_media_mediana', 'ibge_renda', 2022, 1.679761, null),
  ('2927408018', 'pct_agua_rede', 'ibge_domicilio', 2022, 99.818817, null),
  ('2927408018', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.162288, null),
  ('2927408018', 'pct_lixo_coletado', 'ibge_domicilio', 2022, 97.334024, null),
  ('2927408018', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.025883, null),
  ('2927408018', 'pct_apartamento', 'ibge_domicilio', 2022, 9.460334, null),
  ('2927408018', 'pct_estrutura_degradada', 'ibge_domicilio', 2022, 0.019412, null),
  ('2927408018', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 96.507937, null),
  ('2927408018', 'pct_via_pavimentada', 'ibge_entorno', 2022, 98.207672, null),
  ('2927408018', 'pct_calcada', 'ibge_entorno', 2022, 39.464286, null),
  ('2927408018', 'pct_bueiro', 'ibge_entorno', 2022, 60.919312, null),
  ('2927408018', 'pct_arborizacao', 'ibge_entorno', 2022, 24.484127, null),
  ('2927408018', 'pct_pop_fcu', 'ibge_malha', 2022, 91.048553, null),
  ('2927408018', 'ievs_renda', 'ibge_renda', 2022, 0.777254, null),
  ('2927408018', 'ievs_habitacao', 'ibge_renda', 2022, 0.184189, null),
  ('2927408018', 'ievs_urbano', 'ibge_renda', 2022, 0.356336, null),
  ('2927408018', 'ievs', 'ibge_renda', 2022, 0.43926, null),
  ('2927408018', 'ievs_posicao', 'ibge_renda', 2022, 85.0, 'entre 167 bairros de Salvador'),
  ('2927408117', 'populacao', 'ibge_basico', 2022, 52564.0, null),
  ('2927408117', 'domicilios_ocupados', 'ibge_basico', 2022, 21568.0, null),
  ('2927408117', 'media_moradores', 'ibge_basico', 2022, 2.4, null),
  ('2927408117', 'area_km2', 'ibge_basico', 2022, 3.207388, null),
  ('2927408117', 'densidade', 'ibge_basico', 2022, 16388.415295, null),
  ('2927408117', 'pct_0_14', 'ibge_demografia', 2022, 15.811202, null),
  ('2927408117', 'pct_15_59', 'ibge_demografia', 2022, 69.142379, null),
  ('2927408117', 'pct_60_mais', 'ibge_demografia', 2022, 15.035005, null),
  ('2927408117', 'razao_dependencia', 'ibge_demografia', 2022, 44.612591, null),
  ('2927408117', 'taxa_alfabetizacao', 'ibge_alfabetizacao', 2022, 96.756182, null),
  ('2927408117', 'pct_pretos_pardos', 'ibge_cor_raca', 2022, 86.612464, null),
  ('2927408117', 'renda_media_responsavel', 'ibge_renda', 2022, 2316.25, null),
  ('2927408117', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('2927408117', 'renda_mediana_sm', 'ibge_renda', 2022, 1.0, null),
  ('2927408117', 'razao_media_mediana', 'ibge_renda', 2022, 1.911097, null),
  ('2927408117', 'pct_agua_rede', 'ibge_domicilio', 2022, 99.735634, null),
  ('2927408117', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.761653, null),
  ('2927408117', 'pct_lixo_coletado', 'ibge_domicilio', 2022, 95.440842, null),
  ('2927408117', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('2927408117', 'pct_apartamento', 'ibge_domicilio', 2022, 21.070451, null),
  ('2927408117', 'pct_estrutura_degradada', 'ibge_domicilio', 2022, 0.0, null),
  ('2927408117', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.514806, null),
  ('2927408117', 'pct_via_pavimentada', 'ibge_entorno', 2022, 98.654043, null),
  ('2927408117', 'pct_calcada', 'ibge_entorno', 2022, 38.573285, null),
  ('2927408117', 'pct_bueiro', 'ibge_entorno', 2022, 68.875893, null),
  ('2927408117', 'pct_arborizacao', 'ibge_entorno', 2022, 34.024877, null),
  ('2927408117', 'pct_pop_fcu', 'ibge_malha', 2022, 70.19443, null),
  ('2927408117', 'ievs_renda', 'ibge_renda', 2022, 0.735532, null),
  ('2927408117', 'ievs_habitacao', 'ibge_renda', 2022, 0.13771, null),
  ('2927408117', 'ievs_urbano', 'ibge_renda', 2022, 0.267379, null),
  ('2927408117', 'ievs', 'ibge_renda', 2022, 0.380207, null),
  ('2927408117', 'ievs_posicao', 'ibge_renda', 2022, 121.0, 'entre 167 bairros de Salvador'),
  ('2927408', 'populacao', 'ibge_basico', 2022, 2417678.0, null),
  ('2927408', 'domicilios_ocupados', 'ibge_basico', 2022, 959423.0, null),
  ('2927408', 'media_moradores', 'ibge_basico', 2022, 2.5, null),
  ('2927408', 'area_km2', 'ibge_basico', 2022, 693.442055, null),
  ('2927408', 'densidade', 'ibge_basico', 2022, 3486.48886, null),
  ('2927408', 'pct_0_14', 'ibge_demografia', 2022, 16.794752, null),
  ('2927408', 'pct_15_59', 'ibge_demografia', 2022, 66.656582, null),
  ('2927408', 'pct_60_mais', 'ibge_demografia', 2022, 16.52554, null),
  ('2927408', 'razao_dependencia', 'ibge_demografia', 2022, 49.988001, null),
  ('2927408', 'taxa_alfabetizacao', 'ibge_alfabetizacao', 2022, 96.630268, null),
  ('2927408', 'pct_pretos_pardos', 'ibge_cor_raca', 2022, 83.282213, null),
  ('2927408', 'renda_media_responsavel', 'ibge_renda', 2022, 3160.73, null),
  ('2927408', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1230.0, null),
  ('2927408', 'renda_mediana_sm', 'ibge_renda', 2022, 1.014851, null),
  ('2927408', 'razao_media_mediana', 'ibge_renda', 2022, 2.569699, null),
  ('2927408', 'pct_agua_rede', 'ibge_domicilio', 2022, 99.125649, null),
  ('2927408', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 94.8554, null),
  ('2927408', 'pct_lixo_coletado', 'ibge_domicilio', 2022, 98.052244, null),
  ('2927408', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.04872, null),
  ('2927408', 'pct_apartamento', 'ibge_domicilio', 2022, 28.159939, null),
  ('2927408', 'pct_estrutura_degradada', 'ibge_domicilio', 2022, 0.009285, null),
  ('2927408', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.215998, null),
  ('2927408', 'pct_via_pavimentada', 'ibge_entorno', 2022, 97.865995, null),
  ('2927408', 'pct_calcada', 'ibge_entorno', 2022, 56.874839, null),
  ('2927408', 'pct_bueiro', 'ibge_entorno', 2022, 55.59247, null),
  ('2927408', 'pct_arborizacao', 'ibge_entorno', 2022, 34.507575, null),
  ('2927408', 'pct_pop_fcu', 'ibge_malha', 2022, 42.722775, null),
  ('292740805220178', 'populacao', 'ibge_basico', 2022, 607.0, null),
  ('292740805220178', 'densidade', 'ibge_basico', 2022, 27143.060792, null),
  ('292740805220178', 'renda_media_responsavel', 'ibge_renda', 2022, 1247.47, null),
  ('292740805220178', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220178', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 88.938053, null),
  ('292740805220178', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220178', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220178', 'pct_via_pavimentada', 'ibge_entorno', 2022, 91.150442, null),
  ('292740805220178', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220188', 'populacao', 'ibge_basico', 2022, 366.0, null),
  ('292740805220188', 'densidade', 'ibge_basico', 2022, 35128.466971, null),
  ('292740805220188', 'renda_media_responsavel', 'ibge_renda', 2022, 2914.24, null),
  ('292740805220188', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2000.0, null),
  ('292740805220188', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220188', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220188', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220188', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220188', 'pct_arborizacao', 'ibge_entorno', 2022, 84.415584, null),
  ('292740805220189', 'populacao', 'ibge_basico', 2022, 677.0, null),
  ('292740805220189', 'densidade', 'ibge_basico', 2022, 31652.725515, null),
  ('292740805220189', 'renda_media_responsavel', 'ibge_renda', 2022, 3062.51, null),
  ('292740805220189', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2300.0, null),
  ('292740805220189', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.630996, null),
  ('292740805220189', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220189', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220189', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220189', 'pct_arborizacao', 'ibge_entorno', 2022, 99.630996, null),
  ('292740805220190', 'populacao', 'ibge_basico', 2022, 332.0, null),
  ('292740805220190', 'densidade', 'ibge_basico', 2022, 37519.38017, null),
  ('292740805220190', 'renda_media_responsavel', 'ibge_renda', 2022, 2290.58, null),
  ('292740805220190', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1700.0, null),
  ('292740805220190', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220190', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220190', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220190', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220190', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220193', 'populacao', 'ibge_basico', 2022, 453.0, null),
  ('292740805220193', 'densidade', 'ibge_basico', 2022, 10285.002798, null),
  ('292740805220193', 'renda_media_responsavel', 'ibge_renda', 2022, 3013.67, null),
  ('292740805220193', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2100.0, null),
  ('292740805220193', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 93.548387, null),
  ('292740805220193', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220193', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220193', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220193', 'pct_arborizacao', 'ibge_entorno', 2022, 63.978495, null),
  ('292740805220195', 'populacao', 'ibge_basico', 2022, 1468.0, null),
  ('292740805220195', 'densidade', 'ibge_basico', 2022, 6880.771235, null),
  ('292740805220195', 'renda_media_responsavel', 'ibge_renda', 2022, 4704.15, null),
  ('292740805220195', 'renda_mediana_responsavel', 'ibge_renda', 2022, 4000.0, null),
  ('292740805220195', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.475524, null),
  ('292740805220195', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220195', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220195', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220195', 'pct_arborizacao', 'ibge_entorno', 2022, 28.146853, null),
  ('292740805220201', 'populacao', 'ibge_basico', 2022, 639.0, null),
  ('292740805220201', 'densidade', 'ibge_basico', 2022, 11296.308158, null),
  ('292740805220201', 'renda_media_responsavel', 'ibge_renda', 2022, 3218.11, null),
  ('292740805220201', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2424.0, null),
  ('292740805220201', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220201', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220201', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220201', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220201', 'pct_arborizacao', 'ibge_entorno', 2022, 28.32618, null),
  ('292740805220202', 'populacao', 'ibge_basico', 2022, 614.0, null),
  ('292740805220202', 'densidade', 'ibge_basico', 2022, 10960.076085, null),
  ('292740805220202', 'renda_media_responsavel', 'ibge_renda', 2022, 3035.5, null),
  ('292740805220202', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2221.0, null),
  ('292740805220202', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.660714, null),
  ('292740805220202', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220202', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220202', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220202', 'pct_arborizacao', 'ibge_entorno', 2022, 24.0, null),
  ('292740805220204', 'populacao', 'ibge_basico', 2022, 797.0, null),
  ('292740805220204', 'densidade', 'ibge_basico', 2022, 26317.687531, null),
  ('292740805220204', 'renda_media_responsavel', 'ibge_renda', 2022, 1569.74, null),
  ('292740805220204', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220204', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 97.169811, null),
  ('292740805220204', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220204', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220204', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220204', 'pct_arborizacao', 'ibge_entorno', 2022, 17.8125, null),
  ('292740805220206', 'populacao', 'ibge_basico', 2022, 590.0, null),
  ('292740805220206', 'densidade', 'ibge_basico', 2022, 38217.979563, null),
  ('292740805220206', 'renda_media_responsavel', 'ibge_renda', 2022, 1275.45, null),
  ('292740805220206', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220206', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220206', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220206', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220206', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220206', 'pct_arborizacao', 'ibge_entorno', 2022, 36.470588, null),
  ('292740805220208', 'populacao', 'ibge_basico', 2022, 377.0, null),
  ('292740805220208', 'densidade', 'ibge_basico', 2022, 7591.556726, null),
  ('292740805220208', 'renda_media_responsavel', 'ibge_renda', 2022, 1310.26, null),
  ('292740805220208', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220208', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220208', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220208', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220208', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220208', 'pct_arborizacao', 'ibge_entorno', 2022, 25.443787, null),
  ('292740805220209', 'populacao', 'ibge_basico', 2022, 589.0, null),
  ('292740805220209', 'densidade', 'ibge_basico', 2022, 41738.893133, null),
  ('292740805220209', 'renda_media_responsavel', 'ibge_renda', 2022, 1240.94, null),
  ('292740805220209', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220209', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.268398, null),
  ('292740805220209', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220209', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220209', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220209', 'pct_arborizacao', 'ibge_entorno', 2022, 32.900433, null),
  ('292740805220210', 'populacao', 'ibge_basico', 2022, 469.0, null),
  ('292740805220210', 'densidade', 'ibge_basico', 2022, 6181.81101, null),
  ('292740805220210', 'renda_media_responsavel', 'ibge_renda', 2022, 2056.26, null),
  ('292740805220210', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1500.0, null),
  ('292740805220210', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220210', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220210', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220210', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220210', 'pct_arborizacao', 'ibge_entorno', 2022, 21.978022, null),
  ('292740805220211', 'populacao', 'ibge_basico', 2022, 724.0, null),
  ('292740805220211', 'densidade', 'ibge_basico', 2022, 15582.78348, null),
  ('292740805220211', 'renda_media_responsavel', 'ibge_renda', 2022, 1703.31, null),
  ('292740805220211', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1300.0, null),
  ('292740805220211', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 95.970696, null),
  ('292740805220211', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220211', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220211', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220211', 'pct_arborizacao', 'ibge_entorno', 2022, 2.930403, null),
  ('292740805220212', 'populacao', 'ibge_basico', 2022, 666.0, null),
  ('292740805220212', 'densidade', 'ibge_basico', 2022, 44912.957946, null),
  ('292740805220212', 'renda_media_responsavel', 'ibge_renda', 2022, 1379.69, null),
  ('292740805220212', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220212', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220212', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220212', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220212', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220212', 'pct_arborizacao', 'ibge_entorno', 2022, 17.293233, null),
  ('292740805220213', 'populacao', 'ibge_basico', 2022, 448.0, null),
  ('292740805220213', 'densidade', 'ibge_basico', 2022, 36352.653227, null),
  ('292740805220213', 'renda_media_responsavel', 'ibge_renda', 2022, 1689.36, null),
  ('292740805220213', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220213', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220213', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220213', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220213', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220213', 'pct_arborizacao', 'ibge_entorno', 2022, 20.348837, null),
  ('292740805220215', 'populacao', 'ibge_basico', 2022, 597.0, null),
  ('292740805220215', 'densidade', 'ibge_basico', 2022, 39125.986705, null),
  ('292740805220215', 'renda_media_responsavel', 'ibge_renda', 2022, 1316.1, null),
  ('292740805220215', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220215', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220215', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220215', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.837209, null),
  ('292740805220215', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220215', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220217', 'populacao', 'ibge_basico', 2022, 396.0, null),
  ('292740805220217', 'densidade', 'ibge_basico', 2022, 52777.317904, null),
  ('292740805220217', 'renda_media_responsavel', 'ibge_renda', 2022, 1451.52, null),
  ('292740805220217', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1206.0, null),
  ('292740805220217', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.0, null),
  ('292740805220217', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220217', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220217', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220217', 'pct_arborizacao', 'ibge_entorno', 2022, 33.333333, null),
  ('292740805220218', 'populacao', 'ibge_basico', 2022, 751.0, null),
  ('292740805220218', 'densidade', 'ibge_basico', 2022, 40065.648429, null),
  ('292740805220218', 'renda_media_responsavel', 'ibge_renda', 2022, 1403.0, null),
  ('292740805220218', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220218', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.64539, null),
  ('292740805220218', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220218', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220218', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220218', 'pct_arborizacao', 'ibge_entorno', 2022, 1.798561, null),
  ('292740805220220', 'populacao', 'ibge_basico', 2022, 578.0, null),
  ('292740805220220', 'densidade', 'ibge_basico', 2022, 46174.457776, null),
  ('292740805220220', 'renda_media_responsavel', 'ibge_renda', 2022, 1263.62, null),
  ('292740805220220', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220220', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.701299, null),
  ('292740805220220', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220220', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220220', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220220', 'pct_arborizacao', 'ibge_entorno', 2022, 14.718615, null),
  ('292740805220221', 'populacao', 'ibge_basico', 2022, 732.0, null),
  ('292740805220221', 'densidade', 'ibge_basico', 2022, 48774.549064, null),
  ('292740805220221', 'renda_media_responsavel', 'ibge_renda', 2022, 1527.29, null),
  ('292740805220221', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1216.0, null),
  ('292740805220221', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220221', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220221', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220221', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220221', 'pct_arborizacao', 'ibge_entorno', 2022, 41.860465, null),
  ('292740805220222', 'populacao', 'ibge_basico', 2022, 318.0, null),
  ('292740805220222', 'densidade', 'ibge_basico', 2022, 17977.120127, null),
  ('292740805220222', 'renda_media_responsavel', 'ibge_renda', 2022, 1249.87, null),
  ('292740805220222', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220222', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220222', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220222', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220222', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220222', 'pct_arborizacao', 'ibge_entorno', 2022, 14.197531, null),
  ('292740805220223', 'populacao', 'ibge_basico', 2022, 738.0, null),
  ('292740805220223', 'densidade', 'ibge_basico', 2022, 18446.238187, null),
  ('292740805220223', 'renda_media_responsavel', 'ibge_renda', 2022, 1289.43, null),
  ('292740805220223', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220223', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220223', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220223', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.089172, null),
  ('292740805220223', 'pct_via_pavimentada', 'ibge_entorno', 2022, 99.044586, null),
  ('292740805220223', 'pct_arborizacao', 'ibge_entorno', 2022, 15.923567, null),
  ('292740805220224', 'populacao', 'ibge_basico', 2022, 327.0, null),
  ('292740805220224', 'densidade', 'ibge_basico', 2022, 31818.556824, null),
  ('292740805220224', 'renda_media_responsavel', 'ibge_renda', 2022, 1569.62, null),
  ('292740805220224', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220224', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220224', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220224', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220224', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220224', 'pct_arborizacao', 'ibge_entorno', 2022, 69.565217, null),
  ('292740805220227', 'populacao', 'ibge_basico', 2022, 451.0, null),
  ('292740805220227', 'densidade', 'ibge_basico', 2022, 21761.544246, null),
  ('292740805220227', 'renda_media_responsavel', 'ibge_renda', 2022, 4815.18, null),
  ('292740805220227', 'renda_mediana_responsavel', 'ibge_renda', 2022, 3800.0, null),
  ('292740805220227', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220227', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220227', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220227', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220227', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220232', 'populacao', 'ibge_basico', 2022, 522.0, null),
  ('292740805220232', 'densidade', 'ibge_basico', 2022, 20162.619776, null),
  ('292740805220232', 'renda_media_responsavel', 'ibge_renda', 2022, 3475.63, null),
  ('292740805220232', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2900.0, null),
  ('292740805220232', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220232', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220232', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220232', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220232', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220242', 'populacao', 'ibge_basico', 2022, 591.0, null),
  ('292740805220242', 'densidade', 'ibge_basico', 2022, 26053.298238, null),
  ('292740805220242', 'renda_media_responsavel', 'ibge_renda', 2022, 1369.63, null),
  ('292740805220242', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220242', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220242', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220242', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 95.726496, null),
  ('292740805220242', 'pct_via_pavimentada', 'ibge_entorno', 2022, 88.034188, null),
  ('292740805220242', 'pct_arborizacao', 'ibge_entorno', 2022, 44.871795, null),
  ('292740805220243', 'populacao', 'ibge_basico', 2022, 486.0, null),
  ('292740805220243', 'densidade', 'ibge_basico', 2022, 29948.432085, null),
  ('292740805220243', 'renda_media_responsavel', 'ibge_renda', 2022, 1315.75, null),
  ('292740805220243', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220243', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.447514, null),
  ('292740805220243', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220243', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220243', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220243', 'pct_arborizacao', 'ibge_entorno', 2022, 41.98895, null),
  ('292740805220244', 'populacao', 'ibge_basico', 2022, 656.0, null),
  ('292740805220244', 'densidade', 'ibge_basico', 2022, 30844.174861, null),
  ('292740805220244', 'renda_media_responsavel', 'ibge_renda', 2022, 1276.29, null),
  ('292740805220244', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220244', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 96.678967, null),
  ('292740805220244', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220244', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 99.261993, null),
  ('292740805220244', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220244', 'pct_arborizacao', 'ibge_entorno', 2022, 26.199262, null),
  ('292740805220251', 'populacao', 'ibge_basico', 2022, 885.0, null),
  ('292740805220251', 'densidade', 'ibge_basico', 2022, 35576.631665, null),
  ('292740805220251', 'renda_media_responsavel', 'ibge_renda', 2022, 1363.98, null),
  ('292740805220251', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220251', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.182561, null),
  ('292740805220251', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220251', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.365123, null),
  ('292740805220251', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220251', 'pct_arborizacao', 'ibge_entorno', 2022, 6.26703, null),
  ('292740805220252', 'populacao', 'ibge_basico', 2022, 644.0, null),
  ('292740805220252', 'densidade', 'ibge_basico', 2022, 45469.720876, null),
  ('292740805220252', 'renda_media_responsavel', 'ibge_renda', 2022, 1133.41, null),
  ('292740805220252', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220252', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.173554, null),
  ('292740805220252', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220252', 'pct_iluminacao_publica', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220252', 'pct_via_pavimentada', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220252', 'pct_arborizacao', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220253', 'populacao', 'ibge_basico', 2022, 656.0, null),
  ('292740805220253', 'densidade', 'ibge_basico', 2022, 28808.13006, null),
  ('292740805220253', 'renda_media_responsavel', 'ibge_renda', 2022, 1767.19, null),
  ('292740805220253', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220253', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220253', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220253', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220253', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220253', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220254', 'populacao', 'ibge_basico', 2022, 486.0, null),
  ('292740805220254', 'densidade', 'ibge_basico', 2022, 21650.633896, null),
  ('292740805220254', 'renda_media_responsavel', 'ibge_renda', 2022, 1336.6, null),
  ('292740805220254', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220254', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220254', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220254', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220254', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220254', 'pct_arborizacao', 'ibge_entorno', 2022, 13.703704, null),
  ('292740805220255', 'populacao', 'ibge_basico', 2022, 484.0, null),
  ('292740805220255', 'densidade', 'ibge_basico', 2022, 21652.21648, null),
  ('292740805220255', 'renda_media_responsavel', 'ibge_renda', 2022, 1447.91, null),
  ('292740805220255', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220255', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220255', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220255', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 93.406593, null),
  ('292740805220255', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220255', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220256', 'populacao', 'ibge_basico', 2022, 6.0, null),
  ('292740805220256', 'densidade', 'ibge_basico', 2022, 64.12936, null),
  ('292740805220256', 'renda_media_responsavel', 'ibge_renda', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220256', 'renda_mediana_responsavel', 'ibge_renda', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220256', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220256', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220256', 'pct_iluminacao_publica', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220256', 'pct_via_pavimentada', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220256', 'pct_arborizacao', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220258', 'populacao', 'ibge_basico', 2022, 476.0, null),
  ('292740805220258', 'densidade', 'ibge_basico', 2022, 26893.249898, null),
  ('292740805220258', 'renda_media_responsavel', 'ibge_renda', 2022, 1656.09, null),
  ('292740805220258', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220258', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220258', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220258', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220258', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220258', 'pct_arborizacao', 'ibge_entorno', 2022, 6.914894, null),
  ('292740805220259', 'populacao', 'ibge_basico', 2022, 677.0, null),
  ('292740805220259', 'densidade', 'ibge_basico', 2022, 27589.684848, null),
  ('292740805220259', 'renda_media_responsavel', 'ibge_renda', 2022, 1273.28, null),
  ('292740805220259', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220259', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220259', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220259', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 99.638989, null),
  ('292740805220259', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220259', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220260', 'populacao', 'ibge_basico', 2022, 657.0, null),
  ('292740805220260', 'densidade', 'ibge_basico', 2022, 19544.356032, null),
  ('292740805220260', 'renda_media_responsavel', 'ibge_renda', 2022, 1398.55, null),
  ('292740805220260', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220260', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220260', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220260', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220260', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220260', 'pct_arborizacao', 'ibge_entorno', 2022, 1.145038, null),
  ('292740805220279', 'populacao', 'ibge_basico', 2022, 320.0, null),
  ('292740805220279', 'densidade', 'ibge_basico', 2022, 18547.538719, null),
  ('292740805220279', 'renda_media_responsavel', 'ibge_renda', 2022, 1067.54, null),
  ('292740805220279', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220279', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220279', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220279', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220279', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220279', 'pct_arborizacao', 'ibge_entorno', 2022, 20.0, null),
  ('292740805220280', 'populacao', 'ibge_basico', 2022, 255.0, null),
  ('292740805220280', 'densidade', 'ibge_basico', 2022, 38670.166468, null),
  ('292740805220280', 'renda_media_responsavel', 'ibge_renda', 2022, 1613.08, null),
  ('292740805220280', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220280', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220280', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220280', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220280', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220280', 'pct_arborizacao', 'ibge_entorno', 2022, 20.833333, null),
  ('292740805220281', 'populacao', 'ibge_basico', 2022, 711.0, null),
  ('292740805220281', 'densidade', 'ibge_basico', 2022, 28601.286563, null),
  ('292740805220281', 'renda_media_responsavel', 'ibge_renda', 2022, 1127.91, null),
  ('292740805220281', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220281', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 96.855346, null),
  ('292740805220281', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220281', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220281', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220281', 'pct_arborizacao', 'ibge_entorno', 2022, 13.793103, null),
  ('292740805220282', 'populacao', 'ibge_basico', 2022, 650.0, null),
  ('292740805220282', 'densidade', 'ibge_basico', 2022, 26900.101869, null),
  ('292740805220282', 'renda_media_responsavel', 'ibge_renda', 2022, 1504.1, null),
  ('292740805220282', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220282', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 94.071146, null),
  ('292740805220282', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220282', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.023715, null),
  ('292740805220282', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220282', 'pct_arborizacao', 'ibge_entorno', 2022, 20.948617, null),
  ('292740805220283', 'populacao', 'ibge_basico', 2022, 151.0, null),
  ('292740805220283', 'densidade', 'ibge_basico', 2022, 20729.087097, null),
  ('292740805220283', 'renda_media_responsavel', 'ibge_renda', 2022, 1144.44, null),
  ('292740805220283', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220283', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220283', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220283', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220283', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220283', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220290', 'populacao', 'ibge_basico', 2022, 666.0, null),
  ('292740805220290', 'densidade', 'ibge_basico', 2022, 58888.613453, null),
  ('292740805220290', 'renda_media_responsavel', 'ibge_renda', 2022, 1415.86, null),
  ('292740805220290', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220290', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220290', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220290', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220290', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220290', 'pct_arborizacao', 'ibge_entorno', 2022, 18.881119, null),
  ('292740805220291', 'populacao', 'ibge_basico', 2022, 328.0, null),
  ('292740805220291', 'densidade', 'ibge_basico', 2022, 19625.017311, null),
  ('292740805220291', 'renda_media_responsavel', 'ibge_renda', 2022, 3708.54, null),
  ('292740805220291', 'renda_mediana_responsavel', 'ibge_renda', 2022, 3000.0, null),
  ('292740805220291', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220291', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220291', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220291', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220291', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220306', 'populacao', 'ibge_basico', 2022, 733.0, null),
  ('292740805220306', 'densidade', 'ibge_basico', 2022, 21989.017808, null),
  ('292740805220306', 'renda_media_responsavel', 'ibge_renda', 2022, 1494.2, null),
  ('292740805220306', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220306', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220306', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220306', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220306', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220306', 'pct_arborizacao', 'ibge_entorno', 2022, 14.184397, null),
  ('292740805220307', 'populacao', 'ibge_basico', 2022, 723.0, null),
  ('292740805220307', 'densidade', 'ibge_basico', 2022, 19288.26176, null),
  ('292740805220307', 'renda_media_responsavel', 'ibge_renda', 2022, 1441.32, null),
  ('292740805220307', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220307', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220307', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220307', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 96.381579, null),
  ('292740805220307', 'pct_via_pavimentada', 'ibge_entorno', 2022, 99.671053, null),
  ('292740805220307', 'pct_arborizacao', 'ibge_entorno', 2022, 5.263158, null),
  ('292740805220308', 'populacao', 'ibge_basico', 2022, 751.0, null),
  ('292740805220308', 'densidade', 'ibge_basico', 2022, 38818.780067, null),
  ('292740805220308', 'renda_media_responsavel', 'ibge_renda', 2022, 1336.02, null),
  ('292740805220308', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220308', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220308', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220308', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 94.516129, null),
  ('292740805220308', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220308', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220309', 'populacao', 'ibge_basico', 2022, 705.0, null),
  ('292740805220309', 'densidade', 'ibge_basico', 2022, 30463.047658, null),
  ('292740805220309', 'renda_media_responsavel', 'ibge_renda', 2022, 1462.88, null),
  ('292740805220309', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220309', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220309', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220309', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220309', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220309', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220315', 'populacao', 'ibge_basico', 2022, 1030.0, null),
  ('292740805220315', 'densidade', 'ibge_basico', 2022, 20602.594155, null),
  ('292740805220315', 'renda_media_responsavel', 'ibge_renda', 2022, 1219.79, null),
  ('292740805220315', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220315', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220315', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220315', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 94.52381, null),
  ('292740805220315', 'pct_via_pavimentada', 'ibge_entorno', 2022, 99.52381, null),
  ('292740805220315', 'pct_arborizacao', 'ibge_entorno', 2022, 13.809524, null),
  ('292740805220320', 'populacao', 'ibge_basico', 2022, 251.0, null),
  ('292740805220320', 'densidade', 'ibge_basico', 2022, 30786.543265, null),
  ('292740805220320', 'renda_media_responsavel', 'ibge_renda', 2022, 1194.94, null),
  ('292740805220320', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220320', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220320', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220320', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220320', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220320', 'pct_arborizacao', 'ibge_entorno', 2022, 15.909091, null),
  ('292740805220321', 'populacao', 'ibge_basico', 2022, 731.0, null),
  ('292740805220321', 'densidade', 'ibge_basico', 2022, 24297.183443, null),
  ('292740805220321', 'renda_media_responsavel', 'ibge_renda', 2022, 1387.84, null),
  ('292740805220321', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220321', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220321', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220321', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 74.571429, null),
  ('292740805220321', 'pct_via_pavimentada', 'ibge_entorno', 2022, 92.571429, null),
  ('292740805220321', 'pct_arborizacao', 'ibge_entorno', 2022, 21.428571, null),
  ('292740805220322', 'populacao', 'ibge_basico', 2022, 652.0, null),
  ('292740805220322', 'densidade', 'ibge_basico', 2022, 19632.496272, null),
  ('292740805220322', 'renda_media_responsavel', 'ibge_renda', 2022, 1537.38, null),
  ('292740805220322', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1300.0, null),
  ('292740805220322', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220322', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220322', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220322', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220322', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220323', 'populacao', 'ibge_basico', 2022, 540.0, null),
  ('292740805220323', 'densidade', 'ibge_basico', 2022, 32075.144663, null),
  ('292740805220323', 'renda_media_responsavel', 'ibge_renda', 2022, 1310.89, null),
  ('292740805220323', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220323', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220323', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220323', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220323', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220323', 'pct_arborizacao', 'ibge_entorno', 2022, 8.292683, null),
  ('292740805220324', 'populacao', 'ibge_basico', 2022, 536.0, null),
  ('292740805220324', 'densidade', 'ibge_basico', 2022, 24410.29637, null),
  ('292740805220324', 'renda_media_responsavel', 'ibge_renda', 2022, 2648.64, null),
  ('292740805220324', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2001.0, null),
  ('292740805220324', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220324', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220324', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220324', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220324', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220325', 'populacao', 'ibge_basico', 2022, 661.0, null),
  ('292740805220325', 'densidade', 'ibge_basico', 2022, 40418.333901, null),
  ('292740805220325', 'renda_media_responsavel', 'ibge_renda', 2022, 3021.23, null),
  ('292740805220325', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2500.0, null),
  ('292740805220325', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220325', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220325', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220325', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220325', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220326', 'populacao', 'ibge_basico', 2022, 532.0, null),
  ('292740805220326', 'densidade', 'ibge_basico', 2022, 34682.099633, null),
  ('292740805220326', 'renda_media_responsavel', 'ibge_renda', 2022, 3091.5, null),
  ('292740805220326', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2600.0, null),
  ('292740805220326', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.526066, null),
  ('292740805220326', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220326', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220326', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220326', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220327', 'populacao', 'ibge_basico', 2022, 322.0, null),
  ('292740805220327', 'densidade', 'ibge_basico', 2022, 25616.218833, null),
  ('292740805220327', 'renda_media_responsavel', 'ibge_renda', 2022, 3737.15, null),
  ('292740805220327', 'renda_mediana_responsavel', 'ibge_renda', 2022, 3000.0, null),
  ('292740805220327', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220327', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220327', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220327', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220327', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220328', 'populacao', 'ibge_basico', 2022, 544.0, null),
  ('292740805220328', 'densidade', 'ibge_basico', 2022, 29757.914277, null),
  ('292740805220328', 'renda_media_responsavel', 'ibge_renda', 2022, 2737.63, null),
  ('292740805220328', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2000.0, null),
  ('292740805220328', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220328', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220328', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220328', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220328', 'pct_arborizacao', 'ibge_entorno', 2022, 75.598086, null),
  ('292740805220383', 'populacao', 'ibge_basico', 2022, 422.0, null),
  ('292740805220383', 'densidade', 'ibge_basico', 2022, 25086.452306, null),
  ('292740805220383', 'renda_media_responsavel', 'ibge_renda', 2022, 4779.02, null),
  ('292740805220383', 'renda_mediana_responsavel', 'ibge_renda', 2022, 3750.0, null),
  ('292740805220383', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220383', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220383', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220383', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220383', 'pct_arborizacao', 'ibge_entorno', 2022, 71.50838, null),
  ('292740805220384', 'populacao', 'ibge_basico', 2022, 525.0, null),
  ('292740805220384', 'densidade', 'ibge_basico', 2022, 53801.54917, null),
  ('292740805220384', 'renda_media_responsavel', 'ibge_renda', 2022, 4470.13, null),
  ('292740805220384', 'renda_mediana_responsavel', 'ibge_renda', 2022, 3500.0, null),
  ('292740805220384', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220384', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220384', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220384', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220384', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220389', 'populacao', 'ibge_basico', 2022, 748.0, null),
  ('292740805220389', 'densidade', 'ibge_basico', 2022, 9278.518491, null),
  ('292740805220389', 'renda_media_responsavel', 'ibge_renda', 2022, 3038.72, null),
  ('292740805220389', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2000.0, null),
  ('292740805220389', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.680511, null),
  ('292740805220389', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220389', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220389', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220389', 'pct_arborizacao', 'ibge_entorno', 2022, 61.661342, null),
  ('292740805220392', 'populacao', 'ibge_basico', 2022, 518.0, null),
  ('292740805220392', 'densidade', 'ibge_basico', 2022, 28958.172882, null),
  ('292740805220392', 'renda_media_responsavel', 'ibge_renda', 2022, 1294.65, null),
  ('292740805220392', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220392', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220392', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220392', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220392', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220392', 'pct_arborizacao', 'ibge_entorno', 2022, 3.543307, null),
  ('292740805220393', 'populacao', 'ibge_basico', 2022, 709.0, null),
  ('292740805220393', 'densidade', 'ibge_basico', 2022, 40726.293278, null),
  ('292740805220393', 'renda_media_responsavel', 'ibge_renda', 2022, 1276.4, null),
  ('292740805220393', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220393', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220393', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220393', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220393', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220393', 'pct_arborizacao', 'ibge_entorno', 2022, 5.369128, null),
  ('292740805220394', 'populacao', 'ibge_basico', 2022, 622.0, null),
  ('292740805220394', 'densidade', 'ibge_basico', 2022, 42321.680017, null),
  ('292740805220394', 'renda_media_responsavel', 'ibge_renda', 2022, 1447.7, null),
  ('292740805220394', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220394', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.6, null),
  ('292740805220394', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220394', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220394', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220394', 'pct_arborizacao', 'ibge_entorno', 2022, 6.0, null),
  ('292740805220395', 'populacao', 'ibge_basico', 2022, 799.0, null),
  ('292740805220395', 'densidade', 'ibge_basico', 2022, 23152.034679, null),
  ('292740805220395', 'renda_media_responsavel', 'ibge_renda', 2022, 1337.34, null),
  ('292740805220395', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220395', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220395', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220395', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220395', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220395', 'pct_arborizacao', 'ibge_entorno', 2022, 61.728395, null),
  ('292740805220397', 'populacao', 'ibge_basico', 2022, 358.0, null),
  ('292740805220397', 'densidade', 'ibge_basico', 2022, 44372.340749, null),
  ('292740805220397', 'renda_media_responsavel', 'ibge_renda', 2022, 1385.74, null),
  ('292740805220397', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220397', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220397', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220397', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220397', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220397', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220398', 'populacao', 'ibge_basico', 2022, 505.0, null),
  ('292740805220398', 'densidade', 'ibge_basico', 2022, 41195.945158, null),
  ('292740805220398', 'renda_media_responsavel', 'ibge_renda', 2022, 1587.04, null),
  ('292740805220398', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220398', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 91.38756, null),
  ('292740805220398', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220398', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220398', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220398', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220400', 'populacao', 'ibge_basico', 2022, 841.0, null),
  ('292740805220400', 'densidade', 'ibge_basico', 2022, 52079.854015, null),
  ('292740805220400', 'renda_media_responsavel', 'ibge_renda', 2022, 1337.58, null),
  ('292740805220400', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220400', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.714286, null),
  ('292740805220400', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220400', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220400', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220400', 'pct_arborizacao', 'ibge_entorno', 2022, 12.0, null),
  ('292740805220401', 'populacao', 'ibge_basico', 2022, 339.0, null),
  ('292740805220401', 'densidade', 'ibge_basico', 2022, 8247.230216, null),
  ('292740805220401', 'renda_media_responsavel', 'ibge_renda', 2022, 1735.96, null),
  ('292740805220401', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1300.0, null),
  ('292740805220401', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.0, null),
  ('292740805220401', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220401', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220401', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220401', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220402', 'populacao', 'ibge_basico', 2022, 442.0, null),
  ('292740805220402', 'densidade', 'ibge_basico', 2022, 41832.751514, null),
  ('292740805220402', 'renda_media_responsavel', 'ibge_renda', 2022, 1207.99, null),
  ('292740805220402', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220402', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220402', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220402', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220402', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220402', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220404', 'populacao', 'ibge_basico', 2022, 460.0, null),
  ('292740805220404', 'densidade', 'ibge_basico', 2022, 37906.559353, null),
  ('292740805220404', 'renda_media_responsavel', 'ibge_renda', 2022, 1373.82, null),
  ('292740805220404', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220404', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220404', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220404', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220404', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220404', 'pct_arborizacao', 'ibge_entorno', 2022, 2.439024, null),
  ('292740805220405', 'populacao', 'ibge_basico', 2022, 718.0, null),
  ('292740805220405', 'densidade', 'ibge_basico', 2022, 32539.357697, null),
  ('292740805220405', 'renda_media_responsavel', 'ibge_renda', 2022, 1278.12, null),
  ('292740805220405', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220405', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220405', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220405', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220405', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220405', 'pct_arborizacao', 'ibge_entorno', 2022, 33.226837, null),
  ('292740805220406', 'populacao', 'ibge_basico', 2022, 372.0, null),
  ('292740805220406', 'densidade', 'ibge_basico', 2022, 39820.748014, null),
  ('292740805220406', 'renda_media_responsavel', 'ibge_renda', 2022, 1541.27, null),
  ('292740805220406', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220406', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220406', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220406', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220406', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220406', 'pct_arborizacao', 'ibge_entorno', 2022, 67.261905, null),
  ('292740805220407', 'populacao', 'ibge_basico', 2022, 717.0, null),
  ('292740805220407', 'densidade', 'ibge_basico', 2022, 37798.822616, null),
  ('292740805220407', 'renda_media_responsavel', 'ibge_renda', 2022, 1841.2, null),
  ('292740805220407', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1300.0, null),
  ('292740805220407', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220407', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220407', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220407', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220407', 'pct_arborizacao', 'ibge_entorno', 2022, 54.895105, null),
  ('292740805220408', 'populacao', 'ibge_basico', 2022, 434.0, null),
  ('292740805220408', 'densidade', 'ibge_basico', 2022, 22937.828851, null),
  ('292740805220408', 'renda_media_responsavel', 'ibge_renda', 2022, 1531.29, null),
  ('292740805220408', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220408', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220408', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220408', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220408', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220408', 'pct_arborizacao', 'ibge_entorno', 2022, 20.809249, null),
  ('292740805220409', 'populacao', 'ibge_basico', 2022, 511.0, null),
  ('292740805220409', 'densidade', 'ibge_basico', 2022, 28627.933827, null),
  ('292740805220409', 'renda_media_responsavel', 'ibge_renda', 2022, 1457.02, null),
  ('292740805220409', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220409', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220409', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220409', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220409', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220409', 'pct_arborizacao', 'ibge_entorno', 2022, 40.540541, null),
  ('292740805220410', 'populacao', 'ibge_basico', 2022, 514.0, null),
  ('292740805220410', 'densidade', 'ibge_basico', 2022, 10576.308147, null),
  ('292740805220410', 'renda_media_responsavel', 'ibge_renda', 2022, 1669.39, null),
  ('292740805220410', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220410', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.02439, null),
  ('292740805220410', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220410', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220410', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220410', 'pct_arborizacao', 'ibge_entorno', 2022, 28.292683, null),
  ('292740805220411', 'populacao', 'ibge_basico', 2022, 354.0, null),
  ('292740805220411', 'densidade', 'ibge_basico', 2022, 21466.959854, null),
  ('292740805220411', 'renda_media_responsavel', 'ibge_renda', 2022, 1158.07, null),
  ('292740805220411', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220411', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220411', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220411', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220411', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220411', 'pct_arborizacao', 'ibge_entorno', 2022, 23.030303, null),
  ('292740805220412', 'populacao', 'ibge_basico', 2022, 448.0, null),
  ('292740805220412', 'densidade', 'ibge_basico', 2022, 19243.784732, null),
  ('292740805220412', 'renda_media_responsavel', 'ibge_renda', 2022, 1052.24, null),
  ('292740805220412', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220412', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 97.687861, null),
  ('292740805220412', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220412', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220412', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220412', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220413', 'populacao', 'ibge_basico', 2022, 485.0, null),
  ('292740805220413', 'densidade', 'ibge_basico', 2022, 38206.898888, null),
  ('292740805220413', 'renda_media_responsavel', 'ibge_renda', 2022, 1270.13, null),
  ('292740805220413', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220413', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.526066, null),
  ('292740805220413', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220413', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.104265, null),
  ('292740805220413', 'pct_via_pavimentada', 'ibge_entorno', 2022, 84.834123, null),
  ('292740805220413', 'pct_arborizacao', 'ibge_entorno', 2022, 3.317536, null),
  ('292740805220414', 'populacao', 'ibge_basico', 2022, 597.0, null),
  ('292740805220414', 'densidade', 'ibge_basico', 2022, 45912.586108, null),
  ('292740805220414', 'renda_media_responsavel', 'ibge_renda', 2022, 1500.68, null),
  ('292740805220414', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220414', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220414', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220414', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 99.555556, null),
  ('292740805220414', 'pct_via_pavimentada', 'ibge_entorno', 2022, 96.0, null),
  ('292740805220414', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220416', 'populacao', 'ibge_basico', 2022, 876.0, null),
  ('292740805220416', 'densidade', 'ibge_basico', 2022, 16590.321293, null),
  ('292740805220416', 'renda_media_responsavel', 'ibge_renda', 2022, 2182.2, null),
  ('292740805220416', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1700.0, null),
  ('292740805220416', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220416', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220416', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220416', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220416', 'pct_arborizacao', 'ibge_entorno', 2022, 68.157895, null),
  ('292740805220418', 'populacao', 'ibge_basico', 2022, 274.0, null),
  ('292740805220418', 'densidade', 'ibge_basico', 2022, 27600.619679, null),
  ('292740805220418', 'renda_media_responsavel', 'ibge_renda', 2022, 1311.09, null),
  ('292740805220418', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220418', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220418', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220418', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 94.495413, null),
  ('292740805220418', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220418', 'pct_arborizacao', 'ibge_entorno', 2022, 40.366972, null),
  ('292740805220419', 'populacao', 'ibge_basico', 2022, 458.0, null),
  ('292740805220419', 'densidade', 'ibge_basico', 2022, 29236.858351, null),
  ('292740805220419', 'renda_media_responsavel', 'ibge_renda', 2022, 1240.86, null),
  ('292740805220419', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220419', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.870056, null),
  ('292740805220419', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220419', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220419', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220419', 'pct_arborizacao', 'ibge_entorno', 2022, 63.483146, null),
  ('292740805220423', 'populacao', 'ibge_basico', 2022, 516.0, null),
  ('292740805220423', 'densidade', 'ibge_basico', 2022, 26482.649515, null),
  ('292740805220423', 'renda_media_responsavel', 'ibge_renda', 2022, 1196.68, null),
  ('292740805220423', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220423', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.654709, null),
  ('292740805220423', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220423', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 12.556054, null),
  ('292740805220423', 'pct_via_pavimentada', 'ibge_entorno', 2022, 22.421525, null),
  ('292740805220423', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220424', 'populacao', 'ibge_basico', 2022, 708.0, null),
  ('292740805220424', 'densidade', 'ibge_basico', 2022, 31995.452184, null),
  ('292740805220424', 'renda_media_responsavel', 'ibge_renda', 2022, 1344.45, null),
  ('292740805220424', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220424', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.576512, null),
  ('292740805220424', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220424', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220424', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220424', 'pct_arborizacao', 'ibge_entorno', 2022, 51.601423, null),
  ('292740805220425', 'populacao', 'ibge_basico', 2022, 433.0, null),
  ('292740805220425', 'densidade', 'ibge_basico', 2022, 14361.265904, null),
  ('292740805220425', 'renda_media_responsavel', 'ibge_renda', 2022, 1217.7, null),
  ('292740805220425', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220425', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220425', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220425', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.181818, null),
  ('292740805220425', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220425', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220426', 'populacao', 'ibge_basico', 2022, 862.0, null),
  ('292740805220426', 'densidade', 'ibge_basico', 2022, 31931.584578, null),
  ('292740805220426', 'renda_media_responsavel', 'ibge_renda', 2022, 1491.33, null),
  ('292740805220426', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220426', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220426', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220426', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220426', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220426', 'pct_arborizacao', 'ibge_entorno', 2022, 3.254438, null),
  ('292740805220427', 'populacao', 'ibge_basico', 2022, 832.0, null),
  ('292740805220427', 'densidade', 'ibge_basico', 2022, 26995.938356, null),
  ('292740805220427', 'renda_media_responsavel', 'ibge_renda', 2022, 1563.7, null),
  ('292740805220427', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220427', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220427', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220427', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220427', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220427', 'pct_arborizacao', 'ibge_entorno', 2022, 39.402985, null),
  ('292740805220428', 'populacao', 'ibge_basico', 2022, 470.0, null),
  ('292740805220428', 'densidade', 'ibge_basico', 2022, 37535.551596, null),
  ('292740805220428', 'renda_media_responsavel', 'ibge_renda', 2022, 1472.62, null),
  ('292740805220428', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220428', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220428', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220428', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220428', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220428', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220429', 'populacao', 'ibge_basico', 2022, 575.0, null),
  ('292740805220429', 'densidade', 'ibge_basico', 2022, 32794.604923, null),
  ('292740805220429', 'renda_media_responsavel', 'ibge_renda', 2022, 1284.46, null),
  ('292740805220429', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220429', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220429', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220429', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220429', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220429', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220430', 'populacao', 'ibge_basico', 2022, 765.0, null),
  ('292740805220430', 'densidade', 'ibge_basico', 2022, 31382.876499, null),
  ('292740805220430', 'renda_media_responsavel', 'ibge_renda', 2022, 1550.33, null),
  ('292740805220430', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220430', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220430', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220430', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220430', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220430', 'pct_arborizacao', 'ibge_entorno', 2022, 44.370861, null),
  ('292740805220431', 'populacao', 'ibge_basico', 2022, 588.0, null),
  ('292740805220431', 'densidade', 'ibge_basico', 2022, 30557.472407, null),
  ('292740805220431', 'renda_media_responsavel', 'ibge_renda', 2022, 1453.33, null),
  ('292740805220431', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220431', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220431', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220431', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 96.475771, null),
  ('292740805220431', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220431', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220436', 'populacao', 'ibge_basico', 2022, 432.0, null),
  ('292740805220436', 'densidade', 'ibge_basico', 2022, 32792.41979, null),
  ('292740805220436', 'renda_media_responsavel', 'ibge_renda', 2022, 1587.15, null),
  ('292740805220436', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220436', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220436', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220436', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220436', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220436', 'pct_arborizacao', 'ibge_entorno', 2022, 7.103825, null),
  ('292740805220437', 'populacao', 'ibge_basico', 2022, 600.0, null),
  ('292740805220437', 'densidade', 'ibge_basico', 2022, 40107.496876, null),
  ('292740805220437', 'renda_media_responsavel', 'ibge_renda', 2022, 1139.63, null),
  ('292740805220437', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220437', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220437', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 1.581028, null),
  ('292740805220437', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 92.490119, null),
  ('292740805220437', 'pct_via_pavimentada', 'ibge_entorno', 2022, 98.814229, null),
  ('292740805220437', 'pct_arborizacao', 'ibge_entorno', 2022, 7.509881, null),
  ('292740805220438', 'populacao', 'ibge_basico', 2022, 727.0, null),
  ('292740805220438', 'densidade', 'ibge_basico', 2022, 51131.134932, null),
  ('292740805220438', 'renda_media_responsavel', 'ibge_renda', 2022, 1384.26, null),
  ('292740805220438', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220438', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220438', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220438', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220438', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220438', 'pct_arborizacao', 'ibge_entorno', 2022, 10.062893, null),
  ('292740805220441', 'populacao', 'ibge_basico', 2022, 612.0, null),
  ('292740805220441', 'densidade', 'ibge_basico', 2022, 20169.864035, null),
  ('292740805220441', 'renda_media_responsavel', 'ibge_renda', 2022, 1306.76, null),
  ('292740805220441', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220441', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 80.816327, null),
  ('292740805220441', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220441', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220441', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220441', 'pct_arborizacao', 'ibge_entorno', 2022, 29.795918, null),
  ('292740805220455', 'populacao', 'ibge_basico', 2022, 341.0, null),
  ('292740805220455', 'densidade', 'ibge_basico', 2022, 25787.366602, null),
  ('292740805220455', 'renda_media_responsavel', 'ibge_renda', 2022, 1116.97, null),
  ('292740805220455', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220455', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220455', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220455', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220455', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220455', 'pct_arborizacao', 'ibge_entorno', 2022, 23.448276, null),
  ('292740805220457', 'populacao', 'ibge_basico', 2022, 547.0, null),
  ('292740805220457', 'densidade', 'ibge_basico', 2022, 29693.867767, null),
  ('292740805220457', 'renda_media_responsavel', 'ibge_renda', 2022, 1257.47, null),
  ('292740805220457', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220457', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 96.713615, null),
  ('292740805220457', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220457', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220457', 'pct_via_pavimentada', 'ibge_entorno', 2022, 99.53271, null),
  ('292740805220457', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220459', 'populacao', 'ibge_basico', 2022, 383.0, null),
  ('292740805220459', 'densidade', 'ibge_basico', 2022, 23658.952425, null),
  ('292740805220459', 'renda_media_responsavel', 'ibge_renda', 2022, 1355.25, null),
  ('292740805220459', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220459', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220459', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220459', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220459', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220459', 'pct_arborizacao', 'ibge_entorno', 2022, 4.022989, null),
  ('292740805220460', 'populacao', 'ibge_basico', 2022, 744.0, null),
  ('292740805220460', 'densidade', 'ibge_basico', 2022, 34699.509424, null),
  ('292740805220460', 'renda_media_responsavel', 'ibge_renda', 2022, 1319.74, null),
  ('292740805220460', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220460', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220460', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220460', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220460', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220460', 'pct_arborizacao', 'ibge_entorno', 2022, 97.841727, null),
  ('292740805220518', 'populacao', 'ibge_basico', 2022, 293.0, null),
  ('292740805220518', 'densidade', 'ibge_basico', 2022, 45957.821541, null),
  ('292740805220518', 'renda_media_responsavel', 'ibge_renda', 2022, 1496.21, null),
  ('292740805220518', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220518', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.484848, null),
  ('292740805220518', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220518', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220518', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220518', 'pct_arborizacao', 'ibge_entorno', 2022, 48.484848, null),
  ('292740805220519', 'populacao', 'ibge_basico', 2022, 409.0, null),
  ('292740805220519', 'densidade', 'ibge_basico', 2022, 50523.579722, null),
  ('292740805220519', 'renda_media_responsavel', 'ibge_renda', 2022, 1328.2, null),
  ('292740805220519', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220519', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220519', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220519', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220519', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220519', 'pct_arborizacao', 'ibge_entorno', 2022, 81.547619, null),
  ('292740805220520', 'populacao', 'ibge_basico', 2022, 590.0, null),
  ('292740805220520', 'densidade', 'ibge_basico', 2022, 58183.109326, null),
  ('292740805220520', 'renda_media_responsavel', 'ibge_renda', 2022, 1360.06, null),
  ('292740805220520', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220520', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220520', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220520', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220520', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220520', 'pct_arborizacao', 'ibge_entorno', 2022, 60.23622, null),
  ('292740805220521', 'populacao', 'ibge_basico', 2022, 479.0, null),
  ('292740805220521', 'densidade', 'ibge_basico', 2022, 32847.067277, null),
  ('292740805220521', 'renda_media_responsavel', 'ibge_renda', 2022, 1630.38, null),
  ('292740805220521', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220521', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220521', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220521', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220521', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220521', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220522', 'populacao', 'ibge_basico', 2022, 401.0, null),
  ('292740805220522', 'densidade', 'ibge_basico', 2022, 30286.44864, null),
  ('292740805220522', 'renda_media_responsavel', 'ibge_renda', 2022, 1987.84, null),
  ('292740805220522', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220522', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220522', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220522', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220522', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220522', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220523', 'populacao', 'ibge_basico', 2022, 366.0, null),
  ('292740805220523', 'densidade', 'ibge_basico', 2022, 30624.328876, null),
  ('292740805220523', 'renda_media_responsavel', 'ibge_renda', 2022, 1185.07, null),
  ('292740805220523', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1001.0, null),
  ('292740805220523', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220523', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220523', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220523', 'pct_via_pavimentada', 'ibge_entorno', 2022, 92.05298, null),
  ('292740805220523', 'pct_arborizacao', 'ibge_entorno', 2022, 9.933775, null),
  ('292740805220524', 'populacao', 'ibge_basico', 2022, 388.0, null),
  ('292740805220524', 'densidade', 'ibge_basico', 2022, 6492.992029, null),
  ('292740805220524', 'renda_media_responsavel', 'ibge_renda', 2022, 1504.92, null),
  ('292740805220524', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220524', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.113208, null),
  ('292740805220524', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220524', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220524', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220524', 'pct_arborizacao', 'ibge_entorno', 2022, 17.610063, null),
  ('292740805220525', 'populacao', 'ibge_basico', 2022, 329.0, null),
  ('292740805220525', 'densidade', 'ibge_basico', 2022, 19713.68113, null),
  ('292740805220525', 'renda_media_responsavel', 'ibge_renda', 2022, 1203.68, null),
  ('292740805220525', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220525', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220525', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220525', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220525', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220525', 'pct_arborizacao', 'ibge_entorno', 2022, 12.883436, null),
  ('292740805220533', 'populacao', 'ibge_basico', 2022, 442.0, null),
  ('292740805220533', 'densidade', 'ibge_basico', 2022, 37909.363122, null),
  ('292740805220533', 'renda_media_responsavel', 'ibge_renda', 2022, 3823.23, null),
  ('292740805220533', 'renda_mediana_responsavel', 'ibge_renda', 2022, 3000.0, null),
  ('292740805220533', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.462366, null),
  ('292740805220533', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220533', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220533', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220533', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220534', 'populacao', 'ibge_basico', 2022, 344.0, null),
  ('292740805220534', 'densidade', 'ibge_basico', 2022, 20568.413589, null),
  ('292740805220534', 'renda_media_responsavel', 'ibge_renda', 2022, 3172.68, null),
  ('292740805220534', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2500.0, null),
  ('292740805220534', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220534', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220534', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220534', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220534', 'pct_arborizacao', 'ibge_entorno', 2022, 33.557047, null),
  ('292740805220538', 'populacao', 'ibge_basico', 2022, 235.0, null),
  ('292740805220538', 'densidade', 'ibge_basico', 2022, 16669.735207, null),
  ('292740805220538', 'renda_media_responsavel', 'ibge_renda', 2022, 1173.75, null),
  ('292740805220538', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220538', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 79.381443, null),
  ('292740805220538', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220538', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 96.907216, null),
  ('292740805220538', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220538', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220539', 'populacao', 'ibge_basico', 2022, 521.0, null),
  ('292740805220539', 'densidade', 'ibge_basico', 2022, 17535.157739, null),
  ('292740805220539', 'renda_media_responsavel', 'ibge_renda', 2022, 1288.71, null),
  ('292740805220539', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220539', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220539', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220539', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220539', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220539', 'pct_arborizacao', 'ibge_entorno', 2022, 5.076142, null),
  ('292740805220544', 'populacao', 'ibge_basico', 2022, 435.0, null),
  ('292740805220544', 'densidade', 'ibge_basico', 2022, 25415.049441, null),
  ('292740805220544', 'renda_media_responsavel', 'ibge_renda', 2022, 1328.48, null),
  ('292740805220544', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220544', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220544', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220544', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 96.0, null),
  ('292740805220544', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220544', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220545', 'populacao', 'ibge_basico', 2022, 483.0, null),
  ('292740805220545', 'densidade', 'ibge_basico', 2022, 18972.18531, null),
  ('292740805220545', 'renda_media_responsavel', 'ibge_renda', 2022, 1784.54, null),
  ('292740805220545', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220545', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220545', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220545', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220545', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220545', 'pct_arborizacao', 'ibge_entorno', 2022, 47.058824, null),
  ('292740805220560', 'populacao', 'ibge_basico', 2022, 610.0, null),
  ('292740805220560', 'densidade', 'ibge_basico', 2022, 36349.514672, null),
  ('292740805220560', 'renda_media_responsavel', 'ibge_renda', 2022, 1427.79, null),
  ('292740805220560', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220560', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220560', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220560', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220560', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220560', 'pct_arborizacao', 'ibge_entorno', 2022, 22.491349, null),
  ('292740805220561', 'populacao', 'ibge_basico', 2022, 427.0, null),
  ('292740805220561', 'densidade', 'ibge_basico', 2022, 32056.648326, null),
  ('292740805220561', 'renda_media_responsavel', 'ibge_renda', 2022, 1497.38, null),
  ('292740805220561', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1250.0, null),
  ('292740805220561', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220561', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220561', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220561', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220561', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220564', 'populacao', 'ibge_basico', 2022, 360.0, null),
  ('292740805220564', 'densidade', 'ibge_basico', 2022, 38914.845229, null),
  ('292740805220564', 'renda_media_responsavel', 'ibge_renda', 2022, 1409.65, null),
  ('292740805220564', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220564', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.305556, null),
  ('292740805220564', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220564', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220564', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220564', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220578', 'populacao', 'ibge_basico', 2022, 547.0, null),
  ('292740805220578', 'densidade', 'ibge_basico', 2022, 40009.17204, null),
  ('292740805220578', 'renda_media_responsavel', 'ibge_renda', 2022, 1260.26, null),
  ('292740805220578', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220578', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220578', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220578', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 89.861751, null),
  ('292740805220578', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220578', 'pct_arborizacao', 'ibge_entorno', 2022, 12.442396, null),
  ('292740805220579', 'populacao', 'ibge_basico', 2022, 341.0, null),
  ('292740805220579', 'densidade', 'ibge_basico', 2022, 23793.698709, null),
  ('292740805220579', 'renda_media_responsavel', 'ibge_renda', 2022, 1024.51, null),
  ('292740805220579', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220579', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220579', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220579', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 84.496124, null),
  ('292740805220579', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220579', 'pct_arborizacao', 'ibge_entorno', 2022, 23.255814, null),
  ('292740805220582', 'populacao', 'ibge_basico', 2022, 566.0, null),
  ('292740805220582', 'densidade', 'ibge_basico', 2022, 45566.916528, null),
  ('292740805220582', 'renda_media_responsavel', 'ibge_renda', 2022, 1549.37, null),
  ('292740805220582', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220582', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.107143, null),
  ('292740805220582', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220582', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220582', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220582', 'pct_arborizacao', 'ibge_entorno', 2022, 12.053571, null),
  ('292740805220593', 'populacao', 'ibge_basico', 2022, 353.0, null),
  ('292740805220593', 'densidade', 'ibge_basico', 2022, 26008.152541, null),
  ('292740805220593', 'renda_media_responsavel', 'ibge_renda', 2022, 1173.23, null),
  ('292740805220593', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220593', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220593', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220593', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220593', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220593', 'pct_arborizacao', 'ibge_entorno', 2022, 69.291339, null),
  ('292740805220595', 'populacao', 'ibge_basico', 2022, 368.0, null),
  ('292740805220595', 'densidade', 'ibge_basico', 2022, 34536.942538, null),
  ('292740805220595', 'renda_media_responsavel', 'ibge_renda', 2022, 1336.05, null),
  ('292740805220595', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220595', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220595', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220595', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220595', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220595', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220682', 'populacao', 'ibge_basico', 2022, 723.0, null),
  ('292740805220682', 'densidade', 'ibge_basico', 2022, 11213.466605, null),
  ('292740805220682', 'renda_media_responsavel', 'ibge_renda', 2022, 5604.64, null),
  ('292740805220682', 'renda_mediana_responsavel', 'ibge_renda', 2022, 5000.0, null),
  ('292740805220682', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.6633, null),
  ('292740805220682', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220682', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220682', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220682', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220687', 'populacao', 'ibge_basico', 2022, 780.0, null),
  ('292740805220687', 'densidade', 'ibge_basico', 2022, 61859.396443, null),
  ('292740805220687', 'renda_media_responsavel', 'ibge_renda', 2022, 14614.0, null),
  ('292740805220687', 'renda_mediana_responsavel', 'ibge_renda', 2022, 12000.0, null),
  ('292740805220687', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.591837, null),
  ('292740805220687', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220687', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220687', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220687', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220688', 'populacao', 'ibge_basico', 2022, 709.0, null),
  ('292740805220688', 'densidade', 'ibge_basico', 2022, 1854.270835, null),
  ('292740805220688', 'renda_media_responsavel', 'ibge_renda', 2022, 3868.67, null),
  ('292740805220688', 'renda_mediana_responsavel', 'ibge_renda', 2022, 3000.0, null),
  ('292740805220688', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 94.852941, null),
  ('292740805220688', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220688', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220688', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220688', 'pct_arborizacao', 'ibge_entorno', 2022, 94.117647, null),
  ('292740805220689', 'populacao', 'ibge_basico', 2022, 1119.0, null),
  ('292740805220689', 'densidade', 'ibge_basico', 2022, 38255.768464, null),
  ('292740805220689', 'renda_media_responsavel', 'ibge_renda', 2022, 11961.5, null),
  ('292740805220689', 'renda_mediana_responsavel', 'ibge_renda', 2022, 10000.0, null),
  ('292740805220689', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220689', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220689', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220689', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220689', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220691', 'populacao', 'ibge_basico', 2022, 121.0, null),
  ('292740805220691', 'densidade', 'ibge_basico', 2022, 464.291658, null),
  ('292740805220691', 'renda_media_responsavel', 'ibge_renda', 2022, 1038.79, null),
  ('292740805220691', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220691', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 91.37931, null),
  ('292740805220691', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220691', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220691', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220691', 'pct_arborizacao', 'ibge_entorno', 2022, 13.793103, null),
  ('292740805220700', 'populacao', 'ibge_basico', 2022, 490.0, null),
  ('292740805220700', 'densidade', 'ibge_basico', 2022, 46982.831173, null),
  ('292740805220700', 'renda_media_responsavel', 'ibge_renda', 2022, 1262.38, null),
  ('292740805220700', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220700', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.521531, null),
  ('292740805220700', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220700', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220700', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220700', 'pct_arborizacao', 'ibge_entorno', 2022, 10.526316, null),
  ('292740805220701', 'populacao', 'ibge_basico', 2022, 283.0, null),
  ('292740805220701', 'densidade', 'ibge_basico', 2022, 47411.457065, null),
  ('292740805220701', 'renda_media_responsavel', 'ibge_renda', 2022, 1444.52, null),
  ('292740805220701', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1213.5, null),
  ('292740805220701', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220701', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220701', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220701', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220701', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220702', 'populacao', 'ibge_basico', 2022, 358.0, null),
  ('292740805220702', 'densidade', 'ibge_basico', 2022, 8979.906402, null),
  ('292740805220702', 'renda_media_responsavel', 'ibge_renda', 2022, 1536.43, null),
  ('292740805220702', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220702', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220702', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220702', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220702', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220702', 'pct_arborizacao', 'ibge_entorno', 2022, 89.880952, null),
  ('292740805220704', 'populacao', 'ibge_basico', 2022, 318.0, null),
  ('292740805220704', 'densidade', 'ibge_basico', 2022, 29896.384759, null),
  ('292740805220704', 'renda_media_responsavel', 'ibge_renda', 2022, 1277.49, null),
  ('292740805220704', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220704', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220704', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220704', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220704', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220704', 'pct_arborizacao', 'ibge_entorno', 2022, 43.262411, null),
  ('292740805220705', 'populacao', 'ibge_basico', 2022, 333.0, null),
  ('292740805220705', 'densidade', 'ibge_basico', 2022, 30359.712742, null),
  ('292740805220705', 'renda_media_responsavel', 'ibge_renda', 2022, 1553.44, null),
  ('292740805220705', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220705', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220705', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220705', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 95.321637, null),
  ('292740805220705', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220705', 'pct_arborizacao', 'ibge_entorno', 2022, 48.538012, null),
  ('292740805220706', 'populacao', 'ibge_basico', 2022, 329.0, null),
  ('292740805220706', 'densidade', 'ibge_basico', 2022, 33016.78834, null),
  ('292740805220706', 'renda_media_responsavel', 'ibge_renda', 2022, 1279.55, null),
  ('292740805220706', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220706', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220706', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220706', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220706', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220706', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220707', 'populacao', 'ibge_basico', 2022, 359.0, null),
  ('292740805220707', 'densidade', 'ibge_basico', 2022, 35558.261445, null),
  ('292740805220707', 'renda_media_responsavel', 'ibge_renda', 2022, 1405.03, null),
  ('292740805220707', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220707', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220707', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220707', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220707', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220707', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220708', 'populacao', 'ibge_basico', 2022, 443.0, null),
  ('292740805220708', 'densidade', 'ibge_basico', 2022, 48372.907134, null),
  ('292740805220708', 'renda_media_responsavel', 'ibge_renda', 2022, 1462.71, null),
  ('292740805220708', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1250.0, null),
  ('292740805220708', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220708', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220708', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220708', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220708', 'pct_arborizacao', 'ibge_entorno', 2022, 0.60241, null),
  ('292740805220709', 'populacao', 'ibge_basico', 2022, 360.0, null),
  ('292740805220709', 'densidade', 'ibge_basico', 2022, 40958.179962, null),
  ('292740805220709', 'renda_media_responsavel', 'ibge_renda', 2022, 1426.34, null),
  ('292740805220709', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220709', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220709', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220709', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220709', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220709', 'pct_arborizacao', 'ibge_entorno', 2022, 31.788079, null),
  ('292740805220710', 'populacao', 'ibge_basico', 2022, 582.0, null),
  ('292740805220710', 'densidade', 'ibge_basico', 2022, 25608.48645, null),
  ('292740805220710', 'renda_media_responsavel', 'ibge_renda', 2022, 1464.12, null),
  ('292740805220710', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1300.0, null),
  ('292740805220710', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220710', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220710', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 95.0, null),
  ('292740805220710', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220710', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220711', 'populacao', 'ibge_basico', 2022, 405.0, null),
  ('292740805220711', 'densidade', 'ibge_basico', 2022, 29778.156205, null),
  ('292740805220711', 'renda_media_responsavel', 'ibge_renda', 2022, 1289.22, null),
  ('292740805220711', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220711', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220711', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220711', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220711', 'pct_via_pavimentada', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220711', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220719', 'populacao', 'ibge_basico', 2022, 886.0, null),
  ('292740805220719', 'densidade', 'ibge_basico', 2022, 20426.537394, null),
  ('292740805220719', 'renda_media_responsavel', 'ibge_renda', 2022, 1262.93, null),
  ('292740805220719', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220719', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.402985, null),
  ('292740805220719', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220719', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220719', 'pct_via_pavimentada', 'ibge_entorno', 2022, 99.701493, null),
  ('292740805220719', 'pct_arborizacao', 'ibge_entorno', 2022, 78.80597, null),
  ('292740805220723', 'populacao', 'ibge_basico', 2022, 345.0, null),
  ('292740805220723', 'densidade', 'ibge_basico', 2022, 25898.860676, null),
  ('292740805220723', 'renda_media_responsavel', 'ibge_renda', 2022, 1313.12, null),
  ('292740805220723', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220723', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220723', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220723', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220723', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220723', 'pct_arborizacao', 'ibge_entorno', 2022, 47.286822, null),
  ('292740805220724', 'populacao', 'ibge_basico', 2022, 533.0, null),
  ('292740805220724', 'densidade', 'ibge_basico', 2022, 36149.862993, null),
  ('292740805220724', 'renda_media_responsavel', 'ibge_renda', 2022, 1290.9, null),
  ('292740805220724', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220724', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220724', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220724', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220724', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220724', 'pct_arborizacao', 'ibge_entorno', 2022, 31.707317, null),
  ('292740805220725', 'populacao', 'ibge_basico', 2022, 428.0, null),
  ('292740805220725', 'densidade', 'ibge_basico', 2022, 25005.042347, null),
  ('292740805220725', 'renda_media_responsavel', 'ibge_renda', 2022, 1290.56, null),
  ('292740805220725', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220725', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 97.468354, null),
  ('292740805220725', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220725', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.734177, null),
  ('292740805220725', 'pct_via_pavimentada', 'ibge_entorno', 2022, 94.936709, null),
  ('292740805220725', 'pct_arborizacao', 'ibge_entorno', 2022, 24.683544, null),
  ('292740805220726', 'populacao', 'ibge_basico', 2022, 411.0, null),
  ('292740805220726', 'densidade', 'ibge_basico', 2022, 25653.09482, null),
  ('292740805220726', 'renda_media_responsavel', 'ibge_renda', 2022, 1224.69, null),
  ('292740805220726', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220726', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 97.368421, null),
  ('292740805220726', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220726', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220726', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220726', 'pct_arborizacao', 'ibge_entorno', 2022, 5.263158, null),
  ('292740805220728', 'populacao', 'ibge_basico', 2022, 1086.0, null),
  ('292740805220728', 'densidade', 'ibge_basico', 2022, 25739.599231, null),
  ('292740805220728', 'renda_media_responsavel', 'ibge_renda', 2022, 1341.92, null),
  ('292740805220728', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220728', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220728', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220728', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220728', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220728', 'pct_arborizacao', 'ibge_entorno', 2022, 0.239808, null),
  ('292740805220731', 'populacao', 'ibge_basico', 2022, 260.0, null),
  ('292740805220731', 'densidade', 'ibge_basico', 2022, 27676.149938, null),
  ('292740805220731', 'renda_media_responsavel', 'ibge_renda', 2022, 1341.39, null),
  ('292740805220731', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220731', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220731', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220731', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220731', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220731', 'pct_arborizacao', 'ibge_entorno', 2022, 19.607843, null),
  ('292740805220739', 'populacao', 'ibge_basico', 2022, 477.0, null),
  ('292740805220739', 'densidade', 'ibge_basico', 2022, 21018.426552, null),
  ('292740805220739', 'renda_media_responsavel', 'ibge_renda', 2022, 1465.31, null),
  ('292740805220739', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220739', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.930481, null),
  ('292740805220739', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220739', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220739', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220739', 'pct_arborizacao', 'ibge_entorno', 2022, 23.529412, null),
  ('292740805220740', 'populacao', 'ibge_basico', 2022, 546.0, null),
  ('292740805220740', 'densidade', 'ibge_basico', 2022, 23505.883136, null),
  ('292740805220740', 'renda_media_responsavel', 'ibge_renda', 2022, 36672.29, null),
  ('292740805220740', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220740', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.165138, null),
  ('292740805220740', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220740', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 97.706422, null),
  ('292740805220740', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220740', 'pct_arborizacao', 'ibge_entorno', 2022, 29.816514, null),
  ('292740805220755', 'populacao', 'ibge_basico', 2022, 199.0, null),
  ('292740805220755', 'densidade', 'ibge_basico', 2022, 7394.644484, null),
  ('292740805220755', 'renda_media_responsavel', 'ibge_renda', 2022, 1409.86, null),
  ('292740805220755', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1300.0, null),
  ('292740805220755', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220755', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220755', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 95.945946, null),
  ('292740805220755', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220755', 'pct_arborizacao', 'ibge_entorno', 2022, 4.054054, null),
  ('292740805220757', 'populacao', 'ibge_basico', 2022, 519.0, null),
  ('292740805220757', 'densidade', 'ibge_basico', 2022, 15517.701072, null),
  ('292740805220757', 'renda_media_responsavel', 'ibge_renda', 2022, 3101.11, null),
  ('292740805220757', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2500.0, null),
  ('292740805220757', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 97.087379, null),
  ('292740805220757', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220757', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220757', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220757', 'pct_arborizacao', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220758', 'populacao', 'ibge_basico', 2022, 732.0, null),
  ('292740805220758', 'densidade', 'ibge_basico', 2022, 13790.650135, null),
  ('292740805220758', 'renda_media_responsavel', 'ibge_renda', 2022, 3914.38, null),
  ('292740805220758', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2600.0, null),
  ('292740805220758', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220758', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220758', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220758', 'pct_via_pavimentada', 'ibge_entorno', 2022, 99.666667, null),
  ('292740805220758', 'pct_arborizacao', 'ibge_entorno', 2022, 46.0, null),
  ('292740805220761', 'populacao', 'ibge_basico', 2022, 868.0, null),
  ('292740805220761', 'densidade', 'ibge_basico', 2022, 8324.529766, null),
  ('292740805220761', 'renda_media_responsavel', 'ibge_renda', 2022, 3554.08, null),
  ('292740805220761', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2000.0, null),
  ('292740805220761', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 90.490798, null),
  ('292740805220761', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220761', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220761', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220761', 'pct_arborizacao', 'ibge_entorno', 2022, 48.159509, null),
  ('292740805220762', 'populacao', 'ibge_basico', 2022, 1269.0, null),
  ('292740805220762', 'densidade', 'ibge_basico', 2022, 13224.381905, null),
  ('292740805220762', 'renda_media_responsavel', 'ibge_renda', 2022, 1674.5, null),
  ('292740805220762', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220762', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220762', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220762', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 95.785441, null),
  ('292740805220762', 'pct_via_pavimentada', 'ibge_entorno', 2022, 95.59387, null),
  ('292740805220762', 'pct_arborizacao', 'ibge_entorno', 2022, 45.402299, null),
  ('292740805220763', 'populacao', 'ibge_basico', 2022, 620.0, null),
  ('292740805220763', 'densidade', 'ibge_basico', 2022, 10791.210052, null),
  ('292740805220763', 'renda_media_responsavel', 'ibge_renda', 2022, 2076.21, null),
  ('292740805220763', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1300.0, null),
  ('292740805220763', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.2, null),
  ('292740805220763', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220763', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220763', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220763', 'pct_arborizacao', 'ibge_entorno', 2022, 95.219124, null),
  ('292740805220764', 'populacao', 'ibge_basico', 2022, 418.0, null),
  ('292740805220764', 'densidade', 'ibge_basico', 2022, 11560.746053, null),
  ('292740805220764', 'renda_media_responsavel', 'ibge_renda', 2022, 2699.55, null),
  ('292740805220764', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2000.0, null),
  ('292740805220764', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220764', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220764', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220764', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220764', 'pct_arborizacao', 'ibge_entorno', 2022, 48.125, null),
  ('292740805220765', 'populacao', 'ibge_basico', 2022, 749.0, null),
  ('292740805220765', 'densidade', 'ibge_basico', 2022, 26996.019911, null),
  ('292740805220765', 'renda_media_responsavel', 'ibge_renda', 2022, 1239.05, null),
  ('292740805220765', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220765', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220765', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220765', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 86.531987, null),
  ('292740805220765', 'pct_via_pavimentada', 'ibge_entorno', 2022, 97.306397, null),
  ('292740805220765', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220766', 'populacao', 'ibge_basico', 2022, 504.0, null),
  ('292740805220766', 'densidade', 'ibge_basico', 2022, 21642.683577, null),
  ('292740805220766', 'renda_media_responsavel', 'ibge_renda', 2022, 1210.48, null),
  ('292740805220766', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220766', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.461538, null),
  ('292740805220766', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220766', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 80.0, null),
  ('292740805220766', 'pct_via_pavimentada', 'ibge_entorno', 2022, 88.717949, null),
  ('292740805220766', 'pct_arborizacao', 'ibge_entorno', 2022, 15.897436, null),
  ('292740805220772', 'populacao', 'ibge_basico', 2022, 227.0, null),
  ('292740805220772', 'densidade', 'ibge_basico', 2022, 23210.431162, null),
  ('292740805220772', 'renda_media_responsavel', 'ibge_renda', 2022, 1242.72, null),
  ('292740805220772', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220772', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220772', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220772', 'pct_iluminacao_publica', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220772', 'pct_via_pavimentada', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220772', 'pct_arborizacao', 'ibge_entorno', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220774', 'populacao', 'ibge_basico', 2022, 382.0, null),
  ('292740805220774', 'densidade', 'ibge_basico', 2022, 50390.248582, null),
  ('292740805220774', 'renda_media_responsavel', 'ibge_renda', 2022, 1538.51, null),
  ('292740805220774', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220774', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220774', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220774', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220774', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220774', 'pct_arborizacao', 'ibge_entorno', 2022, 24.827586, null),
  ('292740805220775', 'populacao', 'ibge_basico', 2022, 475.0, null),
  ('292740805220775', 'densidade', 'ibge_basico', 2022, 45296.471542, null),
  ('292740805220775', 'renda_media_responsavel', 'ibge_renda', 2022, 1279.01, null),
  ('292740805220775', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220775', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220775', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220775', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 97.42268, null),
  ('292740805220775', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220775', 'pct_arborizacao', 'ibge_entorno', 2022, 9.793814, null),
  ('292740805220776', 'populacao', 'ibge_basico', 2022, 298.0, null),
  ('292740805220776', 'densidade', 'ibge_basico', 2022, 38105.640013, null),
  ('292740805220776', 'renda_media_responsavel', 'ibge_renda', 2022, 1248.44, null),
  ('292740805220776', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220776', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.148148, null),
  ('292740805220776', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220776', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220776', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220776', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220780', 'populacao', 'ibge_basico', 2022, 547.0, null),
  ('292740805220780', 'densidade', 'ibge_basico', 2022, 21359.377076, null),
  ('292740805220780', 'renda_media_responsavel', 'ibge_renda', 2022, 1121.07, null),
  ('292740805220780', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220780', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220780', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220780', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220780', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220780', 'pct_arborizacao', 'ibge_entorno', 2022, 32.142857, null),
  ('292740805220786', 'populacao', 'ibge_basico', 2022, 187.0, null),
  ('292740805220786', 'densidade', 'ibge_basico', 2022, 8466.289375, null),
  ('292740805220786', 'renda_media_responsavel', 'ibge_renda', 2022, 3412.0, null),
  ('292740805220786', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2600.0, null),
  ('292740805220786', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220786', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220786', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220786', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220786', 'pct_arborizacao', 'ibge_entorno', 2022, 98.461538, null),
  ('292740805220796', 'populacao', 'ibge_basico', 2022, 340.0, null),
  ('292740805220796', 'densidade', 'ibge_basico', 2022, 32533.812982, null),
  ('292740805220796', 'renda_media_responsavel', 'ibge_renda', 2022, 1605.24, null),
  ('292740805220796', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220796', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220796', 'pct_sem_banheiro', 'ibge_domicilio', 2022, null::numeric, 'valor ausente ou sigiloso na fonte'),
  ('292740805220796', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 67.785235, null),
  ('292740805220796', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220796', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220797', 'populacao', 'ibge_basico', 2022, 553.0, null),
  ('292740805220797', 'densidade', 'ibge_basico', 2022, 32557.625745, null),
  ('292740805220797', 'renda_media_responsavel', 'ibge_renda', 2022, 1533.74, null),
  ('292740805220797', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220797', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.6, null),
  ('292740805220797', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220797', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 97.2, null),
  ('292740805220797', 'pct_via_pavimentada', 'ibge_entorno', 2022, 98.8, null),
  ('292740805220797', 'pct_arborizacao', 'ibge_entorno', 2022, 6.4, null),
  ('292740805220805', 'populacao', 'ibge_basico', 2022, 519.0, null),
  ('292740805220805', 'densidade', 'ibge_basico', 2022, 39007.34183, null),
  ('292740805220805', 'renda_media_responsavel', 'ibge_renda', 2022, 1500.92, null),
  ('292740805220805', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220805', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 99.585062, null),
  ('292740805220805', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220805', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220805', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220805', 'pct_arborizacao', 'ibge_entorno', 2022, 22.821577, null),
  ('292740805220806', 'populacao', 'ibge_basico', 2022, 43.0, null),
  ('292740805220806', 'densidade', 'ibge_basico', 2022, 1536.481948, null),
  ('292740805220806', 'renda_media_responsavel', 'ibge_renda', 2022, 1796.2, null),
  ('292740805220806', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1200.0, null),
  ('292740805220806', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220806', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220806', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220806', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220806', 'pct_arborizacao', 'ibge_entorno', 2022, 17.391304, null),
  ('292740805220811', 'populacao', 'ibge_basico', 2022, 601.0, null),
  ('292740805220811', 'densidade', 'ibge_basico', 2022, 6887.794696, null),
  ('292740805220811', 'renda_media_responsavel', 'ibge_renda', 2022, 1848.82, null),
  ('292740805220811', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1214.0, null),
  ('292740805220811', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.74477, null),
  ('292740805220811', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220811', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 98.32636, null),
  ('292740805220811', 'pct_via_pavimentada', 'ibge_entorno', 2022, 97.90795, null),
  ('292740805220811', 'pct_arborizacao', 'ibge_entorno', 2022, 54.811715, null),
  ('292740805220812', 'populacao', 'ibge_basico', 2022, 44.0, null),
  ('292740805220812', 'densidade', 'ibge_basico', 2022, 1760.436676, null),
  ('292740805220812', 'renda_media_responsavel', 'ibge_renda', 2022, 2017.05, null),
  ('292740805220812', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2000.0, null),
  ('292740805220812', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220812', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220812', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220812', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220812', 'pct_arborizacao', 'ibge_entorno', 2022, 0.0, null),
  ('292740805220813', 'populacao', 'ibge_basico', 2022, 407.0, null),
  ('292740805220813', 'densidade', 'ibge_basico', 2022, 7519.315906, null),
  ('292740805220813', 'renda_media_responsavel', 'ibge_renda', 2022, 2852.82, null),
  ('292740805220813', 'renda_mediana_responsavel', 'ibge_renda', 2022, 2000.0, null),
  ('292740805220813', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 100.0, null),
  ('292740805220813', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220813', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220813', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220813', 'pct_arborizacao', 'ibge_entorno', 2022, 3.773585, null),
  ('292740805220814', 'populacao', 'ibge_basico', 2022, 518.0, null),
  ('292740805220814', 'densidade', 'ibge_basico', 2022, 16852.973248, null),
  ('292740805220814', 'renda_media_responsavel', 'ibge_renda', 2022, 1577.27, null),
  ('292740805220814', 'renda_mediana_responsavel', 'ibge_renda', 2022, 1212.0, null),
  ('292740805220814', 'pct_esgoto_adequado', 'ibge_domicilio', 2022, 98.859316, null),
  ('292740805220814', 'pct_sem_banheiro', 'ibge_domicilio', 2022, 0.0, null),
  ('292740805220814', 'pct_iluminacao_publica', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220814', 'pct_via_pavimentada', 'ibge_entorno', 2022, 100.0, null),
  ('292740805220814', 'pct_arborizacao', 'ibge_entorno', 2022, 46.031746, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2011, 5367100.0, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2011, 4492604.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2011, 101.230546, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2011, 26.79268, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2011, 70.597983, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2011, 65.795831, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2012, 5504723.0, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2012, 4615393.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2012, 100.877985, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2012, 41.422518, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2012, 82.763818, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2012, 69.086863, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2013, 6143554.0, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2013, 4760737.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2013, 109.265029, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2013, 41.679387, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2013, 90.731191, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2013, 63.859682, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2014, 6526183.0, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2014, 4943346.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2014, 111.894378, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2014, 41.12508, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2014, 93.602011, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2014, 60.816145, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2015, 6686760.0, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2015, 5078127.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2015, 111.091577, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2015, 23.094125, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2015, 93.104092, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2015, 58.18909, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2016, 6888577.0, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2016, 5164008.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2016, 111.895843, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2016, 22.602831, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2016, 94.211134, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2016, 59.370299, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2017, 6842622.0, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2017, 5215019.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2017, 109.859754, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2017, 22.152307, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2017, 92.400498, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2017, 62.225279, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2018, 7039925.709, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2018, 5288507.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2018, 111.648217, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2018, 19.516888, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2018, 95.052525, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2018, 59.694984, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2019, 7341866.404, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2019, 5402274.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2019, 114.567807, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2019, 19.517151, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2019, 114.459665, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2019, 59.683689, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2020, 7463539.42, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2020, 5507706.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2020, 114.118609, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2020, 28.195496, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2020, 96.956895, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2020, 59.95357, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2021, 7632081.072, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2021, 5648429.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2021, 113.978722, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2021, 28.204763, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2021, 97.241832, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2021, 59.953261, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2022, 7555349.9, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2022, 5786918.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2022, 110.087745, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2022, 28.217766, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2022, 108.576865, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2022, 59.943158, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2023, 7939190.377, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2023, 5932752.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2023, 112.84041, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2023, 29.447076, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2023, 102.90919, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2023, 61.179086, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2024, 8162016.222, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2024, 6077209.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2024, 113.193417, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2024, 29.441903, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2024, 110.257798, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2024, 61.158361, null),
  ('29', 'epe_consumo_residencial', 'epe_anuario', 2025, 8048813.852, null),
  ('29', 'epe_consumidores_residenciais', 'epe_anuario', 2025, 6239343.0, null),
  ('29', 'epe_consumo_medio', 'epe_anuario', 2025, 108.83398, null),
  ('29', 'epe_pct_baixa_renda', 'epe_anuario', 2025, 32.856729, null),
  ('29', 'epe_consumo_medio_baixa_renda', 'epe_anuario', 2025, 100.134618, null),
  ('29', 'epe_pct_ate_100kwh', 'epe_anuario', 2025, 56.632713, null),
  ('2927408', 'ivs', 'ipea_ivs', 2010, 0.35, null),
  ('2927408', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.426, null),
  ('2927408', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.3, null),
  ('2927408', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.324, null),
  ('UDH-11702', 'ivs', 'ipea_ivs', 2010, 0.439, null),
  ('UDH-11702', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.438, null),
  ('UDH-11702', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.458, null),
  ('UDH-11702', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.42, null),
  ('UDH-1000', 'ivs', 'ipea_ivs', 2010, 0.231, null),
  ('UDH-1000', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.327, null),
  ('UDH-1000', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.162, null),
  ('UDH-1000', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.203, null),
  ('UDH-1001', 'ivs', 'ipea_ivs', 2010, 0.234, null),
  ('UDH-1001', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.374, null),
  ('UDH-1001', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.143, null),
  ('UDH-1001', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.185, null),
  ('UDH-1042', 'ivs', 'ipea_ivs', 2010, 0.15, null),
  ('UDH-1042', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.134, null),
  ('UDH-1042', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.203, null),
  ('UDH-1042', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.113, null),
  ('UDH-1152', 'ivs', 'ipea_ivs', 2010, 0.258, null),
  ('UDH-1152', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.405, null),
  ('UDH-1152', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.19, null),
  ('UDH-1152', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.178, null),
  ('UDH-1153', 'ivs', 'ipea_ivs', 2010, 0.368, null),
  ('UDH-1153', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.356, null),
  ('UDH-1153', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.413, null),
  ('UDH-1153', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.334, null),
  ('UDH-1154', 'ivs', 'ipea_ivs', 2010, 0.227, null),
  ('UDH-1154', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.4, null),
  ('UDH-1154', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.148, null),
  ('UDH-1154', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.133, null),
  ('UDH-1151', 'ivs', 'ipea_ivs', 2010, 0.252, null),
  ('UDH-1151', 'ivs_infraestrutura', 'ipea_ivs', 2010, 0.281, null),
  ('UDH-1151', 'ivs_capital_humano', 'ipea_ivs', 2010, 0.212, null),
  ('UDH-1151', 'ivs_renda_trabalho', 'ipea_ivs', 2010, 0.263, null)
) as v(territorio, indicador, fonte, ano, valor, observacao)
join public.territories t on t.codigo_ibge = v.territorio
join public.indicadores i on i.codigo = v.indicador
join public.fontes f on f.codigo = v.fonte;

-- Análises (desafio analítico)
insert into public.analyses (ordem, pergunta, titulo, descricao) values (1, '1. Qual é o perfil demográfico de Beiru/Tancredo Neves e Pernambués?', 'Bairros populosos, muito densos e majoritariamente negros', 'Pernambués tem 52.564 moradores e Beiru/Tancredo Neves 38.329 (Censo 2022). Os dois são muito mais densos que a média de Salvador: 23.426 hab/km² em Beiru e 16.388 hab/km² em Pernambués, contra 3.486 hab/km² no município (que inclui ilhas e áreas pouco ocupadas). A média de moradores por domicílio é parecida (2,5 e 2,4). Beiru é um pouco mais jovem (18,0% de 0 a 14 anos, contra 15,8% em Pernambués e 16,8% em Salvador). A população preta ou parda é 91,5% em Beiru e 86,6% em Pernambués, acima dos 83,3% do município.');
insert into public.analyses (ordem, pergunta, titulo, descricao) values (2, '2. Como se distribuem os indicadores de rendimento?', 'Renda concentrada em torno de um salário mínimo', 'O rendimento médio do responsável pelo domicílio é R$ 2.036 em Beiru e R$ 2.316 em Pernambués, ou 64% e 73% da média de Salvador (R$ 3.161). A mediana é exatamente R$ 1.212 (1 salário mínimo de 2022) nos dois bairros: metade dos responsáveis com rendimento ganha até 1 salário mínimo. Dentro de Beiru, a renda média por setor varia de R$ 1.025 a mais de R$ 36 mil; a mediana dos setores é R$ 1.342. Ou seja, poucos setores de renda alta (como condomínios) elevam a média do bairro. Limitação: o Censo publica só média e mediana por bairro, sem faixas de renda, e considera apenas responsáveis com rendimento.');
insert into public.analyses (ordem, pergunta, titulo, descricao) values (3, '3. Quais condições habitacionais podem representar vulnerabilidade?', 'Serviços básicos quase universais; a precariedade está na forma de ocupação', 'Água da rede geral (99,8% e 99,7%) e esgotamento adequado (98,2% e 98,8%) estão acima da média do município (99,1% e 94,9%), e quase não há domicílios sem banheiro. A vulnerabilidade habitacional aparece em outro dado: 91,0% da população de Beiru e 70,2% da de Pernambués moram em setores classificados pelo IBGE como Favela ou Comunidade Urbana, contra 42,7% em Salvador. Também há poucos apartamentos (9,5% em Beiru e 21,1% em Pernambués, contra 28,2% no município), o que indica predomínio de casas autoconstruídas em alta densidade. A coleta de lixo em Pernambués (95,4%) fica abaixo da média do município (98,1%).');
insert into public.analyses (ordem, pergunta, titulo, descricao) values (4, '4. Quais diferenças existem na infraestrutura urbana?', 'Iluminação e pavimentação altas; calçadas e árvores escassas', 'Segundo o levantamento do entorno, quase todos os domicílios estão em faces com iluminação pública (96,5% em Beiru e 98,5% em Pernambués) e via pavimentada (98,2% e 98,7%). As maiores carências são calçada (39,5% e 38,6%, contra 56,9% em Salvador) e arborização: só 24,5% dos domicílios de Beiru estão em face com ao menos uma árvore, contra 34,0% em Pernambués e 34,5% no município. Na escala de setor há bolsões críticos: em Beiru há setor com só 12,6% de iluminação pública e 22,4% de pavimentação. Iluminação pública não mede a qualidade nem a continuidade do fornecimento de energia aos domicílios.');
insert into public.analyses (ordem, pergunta, titulo, descricao) values (5, '5. Quais indicadores permitem discutir riscos de vulnerabilidade energética?', 'Só há proxies: renda, densidade, ocupação informal e falta de sombra', 'O Censo 2022 não publica nos agregados uma variável de acesso à energia elétrica no domicílio, então não há medida direta de vulnerabilidade energética por bairro. Os indicadores que permitem discutir o risco são proxies: (a) renda do responsável em torno de 1 salário mínimo, que limita o gasto com energia e com equipamentos eficientes; (b) ocupação em favela ou comunidade urbana e alta densidade, associadas a instalações elétricas improvisadas e a ligações irregulares; (c) pouca arborização e poucas calçadas, que pioram o desconforto térmico e aumentam a necessidade de ventilação mecânica. O IEVS exploratório reúne essas dimensões: Beiru fica em 85º e Pernambués em 121º entre 167 bairros de Salvador (1º = mais vulnerável). Beiru aparece como mais vulnerável que Pernambués em todos os seis cenários de pesos e normalização testados.');
insert into public.analyses (ordem, pergunta, titulo, descricao) values (6, '6. Como os dados energéticos da Bahia contextualizam os territórios?', 'Contexto estadual: consumo médio baixo e um terço dos consumidores na Tarifa Social', 'Na Bahia, a classe residencial passou de 4,5 milhões de consumidores e 5,4 TWh em 2011 para 6,2 milhões e 8,0 TWh em 2025 (EPE). O consumo médio é de cerca de 109 a 114 kWh por mês. Em 2025, 32,9% dos consumidores residenciais estavam na subclasse Baixa Renda (Tarifa Social), e 56,6% dos consumidores de baixa tensão consumiam até 100 kWh/mês. Esses números são estaduais e NÃO descrevem Beiru ou Pernambués. Eles só mostram que baixo consumo e dependência da Tarifa Social são comuns no estado; com renda mediana de 1 salário mínimo, é plausível que os dois bairros tenham perfil semelhante, mas isso precisa ser confirmado com dados locais. A série tem quebras (por exemplo, a participação da baixa renda cai de 41% para 23% entre 2014 e 2015), provavelmente por mudanças nas regras de cadastro da Tarifa Social.');
insert into public.analyses (ordem, pergunta, titulo, descricao) values (7, '7. Que informações adicionais seriam necessárias para medir vulnerabilidade energética familiar diretamente?', 'Dados por domicílio e da distribuidora', 'Seriam necessários: consumo e número de unidades consumidoras por bairro ou CEP, fornecidos pela distribuidora (Neoenergia Coelba); unidades na Tarifa Social por bairro (ANEEL e CadÚnico); inadimplência, cortes e religações; indicadores de continuidade do fornecimento (DEC e FEC) do conjunto elétrico (ANEEL); peso da conta de energia na renda familiar (POF/IBGE ou pesquisa própria); posse de equipamentos (geladeira, ventilador, ar-condicionado); ligações irregulares; e medições de temperatura e ilhas de calor. O IVS do IPEA (2010) ajuda como contexto: a UDH Arenoso / Beiru-Tancredo Neves / Engomadeira tem IVS 0,439 e a UDH Pernambués: Baixa do Manu / Alto da Ventosa tem 0,368, ambas acima de Salvador (0,350). Mas as UDHs não coincidem com os bairros e os dados são de 2010.');
insert into public.analyses (ordem, pergunta, titulo, descricao) values (8, '8. Que intervenções poderiam ser priorizadas, considerando evidências e limitações?', 'Prioridades: Tarifa Social, eficiência energética e conforto térmico nos setores críticos', '(1) Busca ativa para inscrição na Tarifa Social de Energia Elétrica, já que metade dos responsáveis ganha até 1 salário mínimo. (2) Programas de eficiência energética da distribuidora (troca de geladeiras e lâmpadas, regularização de ligações), começando pelos setores em favela ou comunidade urbana, que reúnem 91% da população de Beiru. (3) Arborização e qualificação de calçadas, sobretudo em Beiru (24,5% de faces com árvore), para reduzir o desconforto térmico. (4) Ações pontuais nos setores com falta de iluminação pública e pavimentação identificados no mapa. Limitações: os indicadores são proxies e médias de território; baixa renda não comprova pobreza energética de uma família, e os dados da EPE são estaduais. As prioridades devem ser validadas com dados da distribuidora e escuta da comunidade.');

-- Conferência: a contagem precisa bater com o CSV processado
do $$
declare n integer;
begin
  select count(*) into n from public.observacoes;
  if n <> 1765 then
    raise exception 'Esperadas 1765 observações, carregadas %', n;
  end if;
end $$;

commit;
