# Relatório comparativo — Beiru/Tancredo Neves e Pernambués

**Observatório de Vulnerabilidade Socioenergética de Salvador**
Projeto Integrador — UC Desenvolvimento Fullstack (SENAI CIMATEC, AV3) — Prof. Celso Barreto

**Equipe:** Andrei Boulhosa de Sant'Anna, João Pedro Guimarães, Gabriel Riccio Duran e Victor Marinho

**Aplicação:** https://fullstack-av3.vercel.app/ · **Repositório:** https://github.com/Jpcerq/Fullstack_Av3

---

## Sumário executivo

- **Os dois bairros são populosos, muito densos e majoritariamente negros.** Pernambués tem
  52.564 moradores e Beiru/Tancredo Neves 38.329. A densidade é de 16.388 e 23.426 hab/km²,
  respectivamente, contra 3.486 hab/km² em Salvador.
- **A renda é baixa e concentrada em torno de 1 salário mínimo.** A mediana do rendimento do
  responsável é exatamente R$ 1.212 nos dois bairros. A média é 64% (Beiru) e 73% (Pernambués) da
  média de Salvador.
- **Os serviços básicos são quase universais.** Água da rede, esgotamento adequado e iluminação
  pública superam 96%. A vulnerabilidade está na **forma de ocupação**: 91% da população de Beiru e
  70% da de Pernambués moram em setores classificados pelo IBGE como Favela ou Comunidade Urbana,
  contra 43% em Salvador.
- **As maiores carências do entorno são calçadas e arborização.** Só 24,5% dos domicílios de Beiru
  estão em face de quadra com árvore, o que pesa no conforto térmico.
- **Beiru/Tancredo Neves é mais vulnerável que Pernambués** no índice exploratório da equipe (IEVS)
  em todos os 6 cenários testados. Os dois ficam no meio da distribuição de Salvador: 85º e 121º
  entre 167 bairros.
- **Não existe medida direta de vulnerabilidade energética por bairro** nas bases oficiais. A
  discussão usa proxies, e os dados da EPE são estaduais.

## 1. Objetivo e questão norteadora

> Como integrar dados públicos do IBGE, IPEA e EPE em uma aplicação web capaz de caracterizar,
> comparar e visualizar indicadores de vulnerabilidade social e possíveis condições de
> vulnerabilidade energética nesses bairros?

O relatório compara os dois territórios com base nos dados persistidos no Supabase e exibidos no
dashboard. Também explicita a origem, a escala, o ano e as limitações de cada indicador.

## 2. Territórios

| | Beiru/Tancredo Neves | Pernambués | Salvador |
|---|---|---|---|
| Código IBGE (Censo 2022) | 2927408018 | 2927408117 | 2927408 |
| Área | 1,64 km² | 3,21 km² | 693,4 km² |
| Setores censitários | 72 | 100 | 4.545 |
| Setores em favela ou comunidade urbana | 63 (88%) | 73 (73%) | — |

**Equivalência Beiru × Tancredo Neves.** Nos agregados e na malha do Censo 2022, o IBGE registra
um único bairro, chamado "Beiru / Tancredo Neves". Os dois nomes se referem, portanto, ao mesmo
território oficial. No Atlas do IPEA (2010), o nome aparece como "Beiru-Tancredo Neves" em 3 UDHs.

## 3. Dados e método

| Fonte | Base | Escala | Ano | Uso |
|---|---|---|---|---|
| IBGE | Censo 2022: agregados básico, demografia, alfabetização, cor ou raça, domicílios, rendimento do responsável e entorno; malha de setores | Bairro, setor e município | 2022 | Eixo principal da comparação |
| IPEA | Atlas da Vulnerabilidade Social (IVS e subíndices) | Município e UDH | 2010 | Contexto social, sem converter em valor de bairro |
| EPE | Anuário Estatístico de Energia Elétrica (dados brutos) | Estado (Bahia) | 2011–2025 | Contexto energético, nunca atribuído aos bairros |

**Fluxo.** Fontes oficiais → ETL em Python (`etl/`) → PostgreSQL no Supabase → dashboard React na
Vercel.

**Escopo dos dados.** Foram 42 indicadores e 1.765 observações. Cada observação guarda território,
fonte e ano. Todo indicador é classificado como **dado observado**, **indicador derivado** ou
**proxy/estimativa**, com fórmula e limitações registradas no banco e na tela *Metodologia e
fontes*.

**Qualidade dos dados** (`docs/relatorio-qualidade.md`):
- Valores sigilosos (`X`) foram tratados como ausentes, nunca como zero.
- A soma da população dos 170 bairros confere exatamente com a do município (2.417.678).
- As somas de categorias diferem dos totais em até 0,2% nos bairros estudados. Isso é efeito do
  controle de divulgação do IBGE.

## 4. Resultados comparativos

### 4.1 Perfil demográfico

| Indicador | Beiru/Tancredo Neves | Pernambués | Salvador |
|---|---|---|---|
| População residente | 38.329 | 52.564 | 2.417.678 |
| Domicílios particulares ocupados | 15.458 | 21.568 | 959.423 |
| Média de moradores por domicílio | 2,5 | 2,4 | 2,5 |
| Densidade (hab/km²) | 23.426 | 16.388 | 3.486 |
| População de 0 a 14 anos | 18,0% | 15,8% | 16,8% |
| População de 60 anos ou mais | 15,0% | 15,0% | 16,5% |
| Razão de dependência | 49,2 | 44,6 | 50,0 |
| População preta ou parda | 91,5% | 86,6% | 83,3% |
| Taxa de alfabetização (15+) | 95,0% | 96,8% | 96,6% |

Beiru é mais denso e mais jovem, e tem a menor taxa de alfabetização entre os três territórios.
Em Pernambués a densidade média é menor porque o bairro inclui áreas pouco habitadas, como a
região da Estação Rodoviária. Mesmo assim, **27 dos seus 100 setores passam de 40 mil hab/km²**;
em Beiru são 4 dos 72.

### 4.2 Rendimento

| Indicador | Beiru/Tancredo Neves | Pernambués | Salvador |
|---|---|---|---|
| Rendimento médio do responsável | R$ 2.036 | R$ 2.316 | R$ 3.161 |
| Rendimento mediano do responsável | R$ 1.212 | R$ 1.212 | R$ 1.230 |
| Mediana em salários mínimos (2022) | 1,0 | 1,0 | 1,0 |
| Razão média ÷ mediana | 1,68 | 1,91 | 2,57 |

**Metade dos responsáveis com rendimento ganha até 1 salário mínimo** nos dois bairros. A razão
entre média e mediana é menor que a de Salvador, o que indica menos desigualdade interna. Ainda
assim, há setores de renda alta (condomínios) que puxam a média para cima. Em Beiru, a renda
média por setor vai de R$ 1.025 a mais de R$ 36 mil, e a mediana entre os setores é de R$ 1.342.
Têm renda média abaixo de R$ 1.300 **24 setores de Beiru e 26 de Pernambués**.

### 4.3 Condições habitacionais

| Indicador | Beiru/Tancredo Neves | Pernambués | Salvador |
|---|---|---|---|
| Água da rede geral | 99,8% | 99,7% | 99,1% |
| Esgotamento adequado | 98,2% | 98,8% | 94,9% |
| Lixo coletado | 97,3% | 95,4% | 98,1% |
| Sem banheiro de uso exclusivo | 0,03% | 0,0% | 0,05% |
| Apartamentos | 9,5% | 21,1% | 28,2% |
| População em favela ou comunidade urbana | 91,0% | 70,2% | 42,7% |

O saneamento dos dois bairros é **melhor que a média de Salvador**. A exceção é a coleta de lixo
em Pernambués. A vulnerabilidade habitacional aparece em três características:
- predominância de **favelas e comunidades urbanas** (setores em Baixa da Babilônia, Beiru/Tancredo
  Neves e Cabula, no primeiro bairro; Travessa Bom Jesus e Rua Duarte Coelho, no segundo);
- **poucos apartamentos**, ou seja, predominância de casas autoconstruídas;
- **alta densidade**.

Essas características se associam a instalações elétricas improvisadas e a pior ventilação dos
domicílios. O Censo, porém, não mede isso diretamente.

### 4.4 Infraestrutura urbana (entorno dos domicílios)

| Indicador | Beiru/Tancredo Neves | Pernambués | Salvador |
|---|---|---|---|
| Iluminação pública | 96,5% | 98,5% | 98,2% |
| Via pavimentada | 98,2% | 98,7% | 97,9% |
| Calçada | 39,5% | 38,6% | 56,9% |
| Bueiro | 60,9% | 68,9% | 55,6% |
| Arborização (ao menos 1 árvore na face) | 24,5% | 34,0% | 34,5% |

Iluminação e pavimentação são quase universais. Há, porém, bolsões na escala de setor: em Beiru,
5 setores têm menos de 90% de iluminação pública, e um deles tem só 12,6%. **Calçadas e
arborização** são as maiores carências dos dois bairros, ambas abaixo de Salvador. Os setores
**sem nenhuma árvore** nas faces de quadra são 21 em Beiru e 17 em Pernambués. Em Salvador, a
ausência de sombra aumenta a carga térmica dos domicílios e, com ela, a demanda por ventiladores.

### 4.5 Contexto social do IPEA (IVS, 2010)

| Território (UDH) | IVS | Infraestrutura | Capital humano | Renda e trabalho |
|---|---|---|---|---|
| Salvador (município) | 0,350 | 0,426 | 0,300 | 0,324 |
| Arenoso / Beiru-Tancredo Neves / Engomadeira | 0,439 | 0,438 | 0,458 | 0,420 |
| Beiru-Tancredo Neves : Condomínio Arvoredo 1 | 0,231 | 0,327 | 0,162 | 0,203 |
| Pernambués : Baixa do Manu / Alto da Ventosa | 0,368 | 0,356 | 0,413 | 0,334 |
| Pernambués : 1ª Cipm | 0,258 | 0,405 | 0,190 | 0,178 |
| Caminho das Árvores / Pernambués : Estação Rodoviária | 0,150 | 0,134 | 0,203 | 0,113 |

O IVS reforça a **heterogeneidade interna** dos bairros. A UDH popular de Beiru (0,439) e a de
Baixa do Manu, em Pernambués (0,368), ficam acima de Salvador. As UDHs de condomínios ficam bem
abaixo. **Limitação:** as UDHs não coincidem com os bairros do IBGE e os dados são de 2010.

### 4.6 Contexto energético da Bahia (EPE)

| Indicador (Bahia) | 2011 | 2022 | 2025 |
|---|---|---|---|
| Consumidores residenciais | 4,49 mi | 5,79 mi | 6,24 mi |
| Consumo residencial | 5,4 TWh | 7,6 TWh | 8,0 TWh |
| Consumo médio por consumidor | 101 kWh/mês | 110 kWh/mês | 109 kWh/mês |
| Consumidores na Tarifa Social (baixa renda) | 26,8% | 28,2% | 32,9% |
| Consumidores com até 100 kWh/mês | 65,8% | 59,9% | 56,6% |

Na Bahia, o consumo residencial é baixo, e um terço dos consumidores está na Tarifa Social.
**Esses valores são estaduais e não descrevem os bairros.** Eles mostram apenas que baixo consumo
e dependência da tarifa social são comuns no estado. Com renda mediana de 1 salário mínimo, é
plausível que os dois bairros tenham perfil semelhante, mas isso só pode ser confirmado com dados
locais da distribuidora. A série tem quebras (de 41% para 23% de baixa renda entre 2014 e 2015),
provavelmente por mudanças nas regras de cadastro.

### 4.7 IEVS exploratório

O Índice Exploratório de Vulnerabilidade Socioenergética combina três dimensões:
- **renda:** renda média do responsável, em escala logarítmica e invertida;
- **habitação:** % sem esgoto adequado, % sem banheiro exclusivo e média de moradores;
- **entorno:** % sem iluminação pública, % sem pavimentação e % sem arborização.

Cada variável é normalizada (min–máx) entre os **167 bairros de Salvador**, de modo que 0 = menos
vulnerável e 1 = mais vulnerável.

| Dimensão | Beiru/Tancredo Neves | Pernambués |
|---|---|---|
| Renda | 0,777 | 0,736 |
| Habitação | 0,184 | 0,138 |
| Entorno urbano | 0,356 | 0,267 |
| **IEVS** | **0,439** | **0,380** |
| Posição em Salvador (1º = mais vulnerável) | 85º | 121º |

**Teste de sensibilidade** (posição entre 167 bairros):

| Cenário | Beiru/Tancredo Neves | Pernambués |
|---|---|---|
| Pesos iguais (base) | 85º | 121º |
| Renda 50% | 96º | 117º |
| Habitação 50% | 90º | 123º |
| Entorno 50% | 72º | 123º |
| Sem a dimensão entorno | 102º | 116º |
| Normalização por percentil | 78º | 120º |

O resultado é **robusto quanto à ordem**: Beiru fica sempre à frente de Pernambués. A posição
absoluta, por outro lado, varia com as escolhas metodológicas. A renda é a dimensão que mais pesa
nos dois bairros. O IEVS **não é um índice oficial** nem uma medida validada de pobreza
energética.

## 5. Respostas ao desafio analítico

1. **Perfil demográfico.** Os bairros são populosos e muito densos (Beiru: 23 mil hab/km²), com
   mais de 86% de pessoas pretas ou pardas. Beiru é mais jovem e tem menor alfabetização.
2. **Rendimento.** A mediana é de 1 salário mínimo nos dois bairros, e a média fica entre 64% e
   73% da de Salvador. Há forte heterogeneidade entre setores.
3. **Condições habitacionais.** O saneamento é quase universal. A vulnerabilidade está na ocupação
   em favelas ou comunidades urbanas (91% e 70% da população), no predomínio de casas e na alta
   densidade.
4. **Infraestrutura urbana.** Iluminação e pavimentação são altas. Calçadas (cerca de 39%) e
   arborização (24,5% em Beiru) estão abaixo de Salvador, e há setores críticos isolados.
5. **Indicadores para discutir risco energético.** Só existem proxies: renda em torno de 1 salário
   mínimo, ocupação informal, densidade e falta de arborização (calor). Esses fatores estão
   reunidos no IEVS.
6. **Contexto da Bahia.** Consumo médio de cerca de 110 kWh/mês e 33% dos consumidores na Tarifa
   Social. É apenas um contexto estadual, que não pode ser atribuído aos bairros.
7. **Informações que faltam** para medir a vulnerabilidade energética familiar:
   - consumo e número de consumidores por bairro ou CEP (Neoenergia Coelba);
   - consumidores na Tarifa Social por bairro (ANEEL e CadÚnico);
   - inadimplência e cortes de fornecimento;
   - continuidade do fornecimento (indicadores DEC/FEC da ANEEL);
   - peso da conta de energia na renda familiar (POF);
   - posse de eletrodomésticos;
   - ligações irregulares;
   - temperatura interna dos domicílios.
8. **Intervenções prioritárias:**
   - busca ativa para a Tarifa Social;
   - eficiência energética (troca de geladeiras e lâmpadas) e regularização de ligações nos setores
     em favela ou comunidade urbana;
   - arborização e calçadas, com prioridade para Beiru;
   - ações pontuais nos setores sem iluminação ou pavimentação identificados no mapa.

## 6. Limitações

- **Não há medida direta** de vulnerabilidade energética por domicílio ou bairro. Baixa renda não
  comprova pobreza energética de uma família.
- **Entorno:** a iluminação pública e os demais itens indicam se o item existe na face de quadra.
  Não medem qualidade nem continuidade do serviço, nem o fornecimento residencial.
- **Rendimento:** o Censo publica só média e mediana do responsável por bairro, sem faixas de
  renda e sem renda per capita.
- **EPE:** os dados são estaduais e restritos ao mercado cativo. Estão gravados apenas no território
  Bahia.
- **IPEA:** o IVS é de 2010 e está na escala de UDH, que não coincide com os bairros.
- **IEVS:** o índice é exploratório e relativo aos bairros de Salvador. Ele depende das variáveis e
  dos pesos escolhidos (ver sensibilidade).
- **Diferenças entre os bairros:** as diferenças em pontos percentuais são pequenas em vários
  indicadores e podem não ser relevantes na prática.

## 7. Conclusões

1. **Beiru/Tancredo Neves é o território mais vulnerável dos dois.** Ele tem menor renda média,
   maior densidade, mais população em favela ou comunidade urbana, menos arborização e menor
   alfabetização. Esse resultado se mantém em todos os cenários do IEVS.
2. **A vulnerabilidade dos dois bairros não está no acesso aos serviços básicos**, que é quase
   universal. Ela está na **renda baixa** e na **forma de ocupação**: comunidades densas, casas
   autoconstruídas e pouca sombra. Esses são justamente os fatores associados a riscos
   energéticos, como gasto proporcionalmente alto com energia, instalações precárias e desconforto
   térmico.
3. **A heterogeneidade interna é grande.** Setores de condomínios e setores de comunidade convivem
   no mesmo bairro. Por isso, o **mapa por setor censitário** é a escala mais útil para focalizar
   as intervenções.
4. **Para medir a vulnerabilidade energética de fato**, é preciso cruzar estes resultados com
   dados locais da distribuidora e da Tarifa Social e com pesquisa domiciliar. O observatório já
   tem o modelo de dados preparado para receber essas informações.

---

*Dados acessados em 25/11/2026. Reprodução: `etl/README.md`. Fórmulas e limitações de cada
indicador: tela "Metodologia e fontes" do dashboard.*
