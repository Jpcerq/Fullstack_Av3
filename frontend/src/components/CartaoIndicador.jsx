import { CLASSIFICACOES, formatar, sufixoUnidade } from '../lib/dados.js'

// Cartão de indicador: valor, referência de Salvador, classificação, fonte e ano.
export default function CartaoIndicador({ obs, referencia, rotuloReferencia = 'Salvador' }) {
  if (!obs) return null
  return (
    <article className="cartao">
      <h3 className="cartao__titulo">{obs.indicador}</h3>
      <p className="cartao__valor">
        {formatar(obs.valor, obs.unidade)}
        {obs.valor !== null && sufixoUnidade(obs.unidade) && (
          <span className="cartao__unidade"> {sufixoUnidade(obs.unidade)}</span>
        )}
      </p>
      {obs.valor === null && obs.observacao && <p className="cartao__nota">{obs.observacao}</p>}
      {referencia && (
        <p className="cartao__referencia">
          {rotuloReferencia}: {formatar(referencia.valor, referencia.unidade)}
          {referencia.valor !== null && sufixoUnidade(referencia.unidade) && ` ${sufixoUnidade(referencia.unidade)}`}
        </p>
      )}
      <p className="cartao__meta">
        <span className={`selo selo--${obs.classificacao}`}>{CLASSIFICACOES[obs.classificacao]}</span>
        <span>
          {obs.instituicao} · {obs.ano}
        </span>
      </p>
    </article>
  )
}
