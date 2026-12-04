import { useState } from 'react'
import CabecalhoTela from '../components/CabecalhoTela.jsx'
import Estado from '../components/Estado.jsx'
import { CLASSIFICACOES, DIMENSOES, buscarFontes, buscarIndicadores, useConsulta } from '../lib/dados.js'

const ESCALA = {
  IBGE: 'Bairro, município e setor censitário',
  EPE: 'Estado (Bahia)',
  IPEA: 'Município e UDH',
}

export default function Metodologia() {
  const [dimensao, setDimensao] = useState('')
  const [classificacao, setClassificacao] = useState('')
  const indicadores = useConsulta(buscarIndicadores)
  const fontes = useConsulta(buscarFontes)

  const lista = (indicadores.dados ?? []).filter(
    (i) => (!dimensao || i.dimensao === dimensao) && (!classificacao || i.classificacao === classificacao),
  )

  return (
    <>
      <CabecalhoTela
        titulo="Metodologia e fontes"
        descricao="Dicionário de indicadores (fórmula, classificação e limitações) e catálogo das fontes oficiais com arquivo e data de acesso."
      />

      <section className="bloco">
        <h2>Classificação dos indicadores</h2>
        <ul className="lista-classificacao">
          <li>
            <span className="selo selo--observado">Dado observado</span> valor publicado diretamente pela fonte oficial para o
            território e o período.
          </li>
          <li>
            <span className="selo selo--derivado">Indicador derivado</span> cálculo sobre variáveis oficiais, com fórmula
            documentada.
          </li>
          <li>
            <span className="selo selo--proxy">Proxy/estimativa</span> aproximação de um fenômeno não medido diretamente; tem
            justificativa e limitações.
          </li>
        </ul>
        <p>
          Baixa renda não comprova pobreza energética de uma família, e iluminação pública não mede a continuidade nem a
          qualidade do fornecimento residencial. Dados estaduais (EPE) nunca são replicados como observações de bairro.
        </p>
      </section>

      <section className="bloco">
        <h2>Fontes oficiais</h2>
        <Estado carregando={fontes.carregando} erro={fontes.erro} vazio={!fontes.dados?.length}>
          <div className="tabela-rolagem">
            <table className="tabela">
              <thead>
                <tr>
                  <th>Instituição</th>
                  <th>Base</th>
                  <th>Escala</th>
                  <th>Arquivo</th>
                  <th>Acesso</th>
                </tr>
              </thead>
              <tbody>
                {(fontes.dados ?? []).map((f) => (
                  <tr key={f.id}>
                    <td>{f.instituicao}</td>
                    <td>
                      <a href={f.url} target="_blank" rel="noreferrer">
                        {f.titulo}
                      </a>
                    </td>
                    <td>{ESCALA[f.instituicao]}</td>
                    <td className="tabela__arquivo">{f.arquivo}</td>
                    <td>{new Date(`${f.data_acesso}T12:00:00`).toLocaleDateString('pt-BR')}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </Estado>
      </section>

      <section className="bloco">
        <h2>Dicionário de indicadores</h2>
        <div className="filtros">
          <label className="filtro">
            Dimensão
            <select value={dimensao} onChange={(e) => setDimensao(e.target.value)}>
              <option value="">Todas</option>
              {Object.entries(DIMENSOES).map(([k, v]) => (
                <option key={k} value={k}>
                  {v}
                </option>
              ))}
            </select>
          </label>
          <label className="filtro">
            Classificação
            <select value={classificacao} onChange={(e) => setClassificacao(e.target.value)}>
              <option value="">Todas</option>
              {Object.entries(CLASSIFICACOES).map(([k, v]) => (
                <option key={k} value={k}>
                  {v}
                </option>
              ))}
            </select>
          </label>
        </div>
        <Estado carregando={indicadores.carregando} erro={indicadores.erro} vazio={!indicadores.dados?.length}>
          <p>{lista.length} indicador(es).</p>
          <div className="dicionario">
            {lista.map((i) => (
              <details key={i.id} className="dicionario__item">
                <summary>
                  <strong>{i.nome}</strong> <span className="tabela__unidade">{i.unidade}</span>{' '}
                  <span className={`selo selo--${i.classificacao}`}>{CLASSIFICACOES[i.classificacao]}</span>
                </summary>
                <dl>
                  <dt>Dimensão</dt>
                  <dd>{DIMENSOES[i.dimensao]}</dd>
                  <dt>Descrição</dt>
                  <dd>{i.descricao}</dd>
                  <dt>Fórmula</dt>
                  <dd>
                    <code>{i.formula}</code>
                  </dd>
                  <dt>Limitações</dt>
                  <dd>{i.limitacoes}</dd>
                </dl>
              </details>
            ))}
          </div>
        </Estado>
      </section>
    </>
  )
}
