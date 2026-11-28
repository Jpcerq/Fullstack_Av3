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
- [ ] Levantar arquivos do Censo 2022 (agregados por bairro e por setor)
- [ ] Verificar disponibilidade do IVS (IPEA) e a escala publicada
- [ ] Verificar dados do Anuário Estatístico de Energia Elétrica (EPE)
- [ ] Confirmar equivalência geográfica Beiru × Tancredo Neves nas malhas oficiais
- [ ] Catálogo com pelo menos 12 indicadores candidatos

## Etapa 3 — ETL
- [ ] Download reproduzível dos arquivos oficiais
- [ ] Leitura de CSV/XLSX e padronização de variáveis
- [ ] Tratamento de ausências e sigilo (valores suprimidos)
- [ ] Validação dos códigos IBGE dos territórios
- [ ] Geração das saídas processadas
- [ ] Relatório de qualidade dos dados

## Etapa 4 — Supabase
- [ ] Modelar tabelas (territórios, fontes, indicadores, observações, análises)
- [ ] Criar esquema SQL / migrations
- [ ] Configurar políticas de acesso (RLS)
- [ ] Importar dados reais
- [ ] Consultas SQL por bairro, ano, fonte e dimensão

## Etapa 5 — Frontend
- [ ] Projeto React + Vite
- [ ] Conexão com o Supabase (somente chave pública)
- [ ] Navegação entre as 5 telas
- [ ] Filtros e componentes reutilizáveis
- [ ] Layout responsivo

## Etapa 6 — Gráficos e mapa
- [ ] Tela 1 — Visão geral
- [ ] Tela 2 — Comparativo territorial
- [ ] Tela 3 — Mapa de vulnerabilidade (Leaflet)
- [ ] Tela 4 — Análise energética
- [ ] Tela 5 — Metodologia e fontes
- [ ] Pelo menos 6 visualizações funcionais

## Etapa 7 — Deploy
- [ ] Conectar GitHub à Vercel
- [ ] Configurar variáveis de ambiente
- [ ] Testar build e atualização por commit

## Etapa 8 — Análise e apresentação
- [ ] Responder ao desafio analítico (8 perguntas)
- [ ] IEVS exploratório (opcional)
- [ ] Relatório comparativo dos dois bairros
- [ ] Apresentação e demonstração
