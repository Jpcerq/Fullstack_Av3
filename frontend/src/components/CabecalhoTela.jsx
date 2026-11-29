export default function CabecalhoTela({ titulo, descricao, fonte, ano }) {
  return (
    <section className="cabecalho-tela">
      <h1>{titulo}</h1>
      {descricao && <p>{descricao}</p>}
      {(fonte || ano) && (
        <p className="cabecalho-tela__fonte">
          {fonte && <span>Fonte: {fonte}</span>}
          {ano && <span>Ano de referência: {ano}</span>}
        </p>
      )}
    </section>
  )
}
