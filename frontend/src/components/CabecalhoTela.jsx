export default function CabecalhoTela({ titulo, descricao, fonte, ano, etiqueta = 'Leitura territorial' }) {
  return (
    <section className="cabecalho-tela">
      <div className="cabecalho-tela__etiqueta"><span />{etiqueta}</div>
      <h1>{titulo}</h1>
      {descricao && <p>{descricao}</p>}
      {(fonte || ano) && (
        <div className="cabecalho-tela__fonte">
          {fonte && <span><b>Fonte</b>{fonte}</span>}
          {ano && <span><b>Ano de referência</b>{ano}</span>}
        </div>
      )}
    </section>
  )
}
