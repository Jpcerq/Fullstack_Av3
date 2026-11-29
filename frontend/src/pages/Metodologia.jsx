import CabecalhoTela from '../components/CabecalhoTela.jsx'
import EmConstrucao from '../components/EmConstrucao.jsx'

const classificacoes = [
  ['Dado observado', 'Valor publicado diretamente pela fonte oficial para o território e período.'],
  ['Indicador derivado', 'Cálculo sobre variáveis oficiais com fórmula documentada.'],
  ['Proxy/estimativa', 'Aproximação de fenômeno não medido diretamente; exige justificativa e limitações.'],
]

export default function Metodologia() {
  return (
    <>
      <CabecalhoTela
        titulo="Metodologia e fontes"
        descricao="Dicionário de indicadores, fórmulas, datas, escala geográfica, arquivos e limitações."
      />

      <h2>Classificação dos indicadores</h2>
      <dl className="lista-definicoes">
        {classificacoes.map(([termo, definicao]) => (
          <div key={termo}>
            <dt>{termo}</dt>
            <dd>{definicao}</dd>
          </div>
        ))}
      </dl>

      <EmConstrucao
        itens={[
          'Dicionário de indicadores carregado do banco',
          'Catálogo de fontes com URL e data de acesso',
          'Limitações de cada indicador',
        ]}
      />
    </>
  )
}
