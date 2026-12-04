# Backlog do projeto

Organizado pelas 8 etapas do roteiro de desenvolvimento.
Legenda: `[ ]` pendente · `[~]` em andamento · `[x]` concluído

## Etapa 1 — Planejamento e Git/GitHub
- [x] Criar repositório no GitHub
- [x] README inicial
- [x] Backlog do projeto
- [x] Branches `main`, `develop` e `feature/*`
- [x] Padrão de commits e fluxo de contribuição

## Etapa 2 — Investigação das bases
- [x] Levantar arquivos do Censo 2022 (agregados por bairro e por setor)
- [x] Verificar disponibilidade do IVS (IPEA) e a escala publicada (município e UDH, base 2010)
- [x] Verificar dados do Anuário Estatístico de Energia Elétrica (EPE)
- [x] Confirmar equivalência geográfica Beiru × Tancredo Neves nas malhas oficiais (bairro único `Beiru / Tancredo Neves`, código 2927408018)
- [x] Catálogo com pelo menos 12 indicadores candidatos

## Etapa 3 — ETL
- [x] Download reproduzível dos arquivos oficiais
- [x] Leitura de CSV/XLSX e padronização de variáveis
- [x] Tratamento de ausências e sigilo (valores suprimidos)
- [x] Validação dos códigos IBGE dos territórios
- [x] Geração das saídas processadas
- [x] Relatório de qualidade dos dados

## Etapa 4 — Supabase
- [x] Modelar tabelas (territórios, fontes, indicadores, observações, análises)
- [x] Criar esquema SQL / migrations
- [x] Configurar políticas de acesso (RLS)
- [x] Importar dados reais (`supabase/seed.sql` executado no projeto `jntrggdltcmydgkgupzs`: 1.765 observações)
- [x] Consultas SQL por bairro, ano, fonte e dimensão (`supabase/consultas.sql`)

## Etapa 5 — Frontend
- [x] Projeto React + Vite
- [x] Conexão com o Supabase (somente chave pública)
- [x] Navegação entre as telas (5 obrigatórias + análise territorial)
- [x] Filtros e componentes reutilizáveis
- [x] Layout responsivo

## Etapa 6 — Gráficos e mapa
- [x] Tela 1 — Visão geral
- [x] Tela 2 — Comparativo territorial
- [x] Tela 3 — Mapa de vulnerabilidade (Leaflet)
- [x] Tela 4 — Análise energética
- [x] Tela 5 — Metodologia e fontes
- [x] Pelo menos 6 visualizações funcionais (9 gráficos + mapa)

## Etapa 7 — Deploy
- [x] Conectar GitHub à Vercel (https://fullstack-av3.vercel.app/)
- [x] Configurar variáveis de ambiente (`VITE_SUPABASE_URL` e `VITE_SUPABASE_PUBLISHABLE_KEY`, somente chave pública)
- [x] Testar build e atualização por commit (merge do PR #6 na `main` publicado automaticamente)

## Etapa 8 — Análise e apresentação
- [x] Responder ao desafio analítico (8 perguntas)
- [x] IEVS exploratório (com testes de sensibilidade)
- [x] Relatório comparativo dos dois bairros (`docs/relatorio-comparativo.md`)
- [ ] Apresentação e demonstração
