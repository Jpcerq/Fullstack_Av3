# Como contribuir

## Branches

| Branch | Uso |
|---|---|
| `main` | Versão estável, publicada na Vercel. Recebe apenas merges de `develop` em marcos do projeto. |
| `develop` | Integração das funcionalidades em andamento. |
| `feature/<nome>` | Uma branch por funcionalidade ou entrega, criada a partir de `develop`. |

Fluxo:

1. Atualize a `develop`: `git checkout develop && git pull`
2. Crie a branch: `git checkout -b feature/<nome>`
3. Faça commits pequenos e frequentes
4. Envie a branch e abra um Pull Request para `develop`
5. Após revisão, faça o merge
6. Em marcos do projeto, abra um Pull Request de `develop` para `main`

## Padrão de commits

Seguimos o [Conventional Commits](https://www.conventionalcommits.org/pt-br/), com a descrição
em português:

```
<tipo>: <descrição curta>
```

| Tipo | Quando usar |
|---|---|
| `feat` | Nova funcionalidade |
| `fix` | Correção de erro |
| `docs` | Documentação |
| `style` | Estilo/formatação, sem mudar lógica |
| `refactor` | Refatoração sem mudar comportamento |
| `test` | Testes |
| `chore` | Configuração, dependências, tarefas de manutenção |

Exemplos:

```
feat: adiciona filtro por bairro na visão geral
fix: corrige cálculo da densidade demográfica
docs: atualiza catálogo de indicadores
```

## Segurança

- Nunca versionar o arquivo `.env`.
- No frontend usar **somente** a chave pública (`anon`/publishable) do Supabase.
- A chave `service_role` só pode ser usada localmente nos scripts de ETL.
