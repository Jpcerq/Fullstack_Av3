"""Respostas ao desafio analítico (seção 9 da Situação de Aprendizagem).

Os números citados vêm de etl/data/processed/observacoes.csv (Censo 2022, EPE e IPEA).
Se o ETL for rodado de novo com dados atualizados, revise os textos.
"""

ANALISES = [
    dict(
        pergunta="1. Qual é o perfil demográfico de Beiru/Tancredo Neves e Pernambués?",
        titulo="Bairros populosos, muito densos e majoritariamente negros",
        descricao=(
            "Pernambués tem 52.564 moradores e Beiru/Tancredo Neves 38.329 (Censo 2022). Os dois são "
            "muito mais densos que a média de Salvador: 23.426 hab/km² em Beiru e 16.388 hab/km² em "
            "Pernambués, contra 3.486 hab/km² no município (que inclui ilhas e áreas pouco ocupadas). "
            "A média de moradores por domicílio é parecida (2,5 e 2,4). Beiru é um pouco mais jovem "
            "(18,0% de 0 a 14 anos, contra 15,8% em Pernambués e 16,8% em Salvador). A população preta "
            "ou parda é 91,5% em Beiru e 86,6% em Pernambués, acima dos 83,3% do município."
        ),
    ),
    dict(
        pergunta="2. Como se distribuem os indicadores de rendimento?",
        titulo="Renda concentrada em torno de um salário mínimo",
        descricao=(
            "O rendimento médio do responsável pelo domicílio é R$ 2.036 em Beiru e R$ 2.316 em "
            "Pernambués, ou 64% e 73% da média de Salvador (R$ 3.161). A mediana é exatamente "
            "R$ 1.212 (1 salário mínimo de 2022) nos dois bairros: metade dos responsáveis com "
            "rendimento ganha até 1 salário mínimo. Dentro de Beiru, a renda média por setor varia de "
            "R$ 1.025 a mais de R$ 36 mil; a mediana dos setores é R$ 1.342. Ou seja, poucos setores "
            "de renda alta (como condomínios) elevam a média do bairro. Limitação: o Censo publica só "
            "média e mediana por bairro, sem faixas de renda, e considera apenas responsáveis com "
            "rendimento."
        ),
    ),
    dict(
        pergunta="3. Quais condições habitacionais podem representar vulnerabilidade?",
        titulo="Serviços básicos quase universais; a precariedade está na forma de ocupação",
        descricao=(
            "Água da rede geral (99,8% e 99,7%) e esgotamento adequado (98,2% e 98,8%) estão acima "
            "da média do município (99,1% e 94,9%), e quase não há domicílios sem banheiro. A "
            "vulnerabilidade habitacional aparece em outro dado: 91,0% da população de Beiru e "
            "70,2% da de Pernambués moram em setores classificados pelo IBGE como Favela ou "
            "Comunidade Urbana, contra 42,7% em Salvador. Também há poucos apartamentos (9,5% em Beiru "
            "e 21,1% em Pernambués, contra 28,2% no município), o que indica predomínio de casas "
            "autoconstruídas em alta densidade. A coleta de lixo em Pernambués (95,4%) fica abaixo "
            "da média do município (98,1%)."
        ),
    ),
    dict(
        pergunta="4. Quais diferenças existem na infraestrutura urbana?",
        titulo="Iluminação e pavimentação altas; calçadas e árvores escassas",
        descricao=(
            "Segundo o levantamento do entorno, quase todos os domicílios estão em faces com "
            "iluminação pública (96,5% em Beiru e 98,5% em Pernambués) e via pavimentada (98,2% e "
            "98,7%). As maiores carências são calçada (39,5% e 38,6%, contra 56,9% em Salvador) e "
            "arborização: só 24,5% dos domicílios de Beiru estão em face com ao menos uma árvore, "
            "contra 34,0% em Pernambués e 34,5% no município. Na escala de setor há bolsões "
            "críticos: em Beiru há setor com só 12,6% de iluminação pública e 22,4% de pavimentação. "
            "Iluminação pública não mede a qualidade nem a continuidade do fornecimento de energia "
            "aos domicílios."
        ),
    ),
    dict(
        pergunta="5. Quais indicadores permitem discutir riscos de vulnerabilidade energética?",
        titulo="Só há proxies: renda, densidade, ocupação informal e falta de sombra",
        descricao=(
            "O Censo 2022 não publica nos agregados uma variável de acesso à energia elétrica no "
            "domicílio, então não há medida direta de vulnerabilidade energética por bairro. Os "
            "indicadores que permitem discutir o risco são proxies: (a) renda do responsável em torno "
            "de 1 salário mínimo, que limita o gasto com energia e com equipamentos eficientes; "
            "(b) ocupação em favela ou comunidade urbana e alta densidade, associadas a instalações "
            "elétricas improvisadas e a ligações irregulares; (c) pouca arborização e poucas "
            "calçadas, que pioram o desconforto térmico e aumentam a necessidade de ventilação "
            "mecânica. O IEVS exploratório reúne essas dimensões: Beiru fica em 85º e Pernambués em "
            "121º entre 167 bairros de Salvador (1º = mais vulnerável). Beiru aparece como mais "
            "vulnerável que Pernambués em todos os seis cenários de pesos e normalização testados."
        ),
    ),
    dict(
        pergunta="6. Como os dados energéticos da Bahia contextualizam os territórios?",
        titulo="Contexto estadual: consumo médio baixo e um terço dos consumidores na Tarifa Social",
        descricao=(
            "Na Bahia, a classe residencial passou de 4,5 milhões de consumidores e 5,4 TWh em 2011 "
            "para 6,2 milhões e 8,0 TWh em 2025 (EPE). O consumo médio é de cerca de 109 a 114 kWh "
            "por mês. Em 2025, 32,9% dos consumidores residenciais estavam na subclasse Baixa Renda "
            "(Tarifa Social), e 56,6% dos consumidores de baixa tensão consumiam até 100 kWh/mês. "
            "Esses números são estaduais e NÃO descrevem Beiru ou Pernambués. Eles só mostram que "
            "baixo consumo e dependência da Tarifa Social são comuns no estado; com renda mediana de "
            "1 salário mínimo, é plausível que os dois bairros tenham perfil semelhante, mas isso "
            "precisa ser confirmado com dados locais. A série tem quebras (por exemplo, a "
            "participação da baixa renda cai de 41% para 23% entre 2014 e 2015), provavelmente por "
            "mudanças nas regras de cadastro da Tarifa Social."
        ),
    ),
    dict(
        pergunta="7. Que informações adicionais seriam necessárias para medir vulnerabilidade energética familiar diretamente?",
        titulo="Dados por domicílio e da distribuidora",
        descricao=(
            "Seriam necessários: consumo e número de unidades consumidoras por bairro ou CEP, "
            "fornecidos pela distribuidora (Neoenergia Coelba); unidades na Tarifa Social por bairro "
            "(ANEEL e CadÚnico); inadimplência, cortes e religações; indicadores de continuidade do "
            "fornecimento (DEC e FEC) do conjunto elétrico (ANEEL); peso da conta de energia na renda "
            "familiar (POF/IBGE ou pesquisa própria); posse de equipamentos (geladeira, ventilador, "
            "ar-condicionado); ligações irregulares; e medições de temperatura e ilhas de calor. O "
            "IVS do IPEA (2010) ajuda como contexto: a UDH Arenoso / Beiru-Tancredo Neves / "
            "Engomadeira tem IVS 0,439 e a UDH Pernambués: Baixa do Manu / Alto da Ventosa tem "
            "0,368, ambas acima de Salvador (0,350). Mas as UDHs não coincidem com os bairros e os "
            "dados são de 2010."
        ),
    ),
    dict(
        pergunta="8. Que intervenções poderiam ser priorizadas, considerando evidências e limitações?",
        titulo="Prioridades: Tarifa Social, eficiência energética e conforto térmico nos setores críticos",
        descricao=(
            "(1) Busca ativa para inscrição na Tarifa Social de Energia Elétrica, já que metade dos "
            "responsáveis ganha até 1 salário mínimo. (2) Programas de eficiência energética da "
            "distribuidora (troca de geladeiras e lâmpadas, regularização de ligações), começando "
            "pelos setores em favela ou comunidade urbana, que reúnem 91% da população de Beiru. "
            "(3) Arborização e qualificação de calçadas, sobretudo em Beiru (24,5% de faces com "
            "árvore), para reduzir o desconforto térmico. (4) Ações pontuais nos setores com falta de "
            "iluminação pública e pavimentação identificados no mapa. Limitações: os indicadores são "
            "proxies e médias de território; baixa renda não comprova pobreza energética de uma "
            "família, e os dados da EPE são estaduais. As prioridades devem ser validadas com dados "
            "da distribuidora e escuta da comunidade."
        ),
    ),
]
