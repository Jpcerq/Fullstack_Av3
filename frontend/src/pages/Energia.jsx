import CabecalhoTela from '../components/CabecalhoTela.jsx'
import EmConstrucao from '../components/EmConstrucao.jsx'

export default function Energia() {
  return (
    <>
      <CabecalhoTela
        titulo="Análise energética"
        descricao="Consumo e consumidores de energia elétrica da Bahia como contexto para os bairros."
        fonte="EPE — Anuário Estatístico de Energia Elétrica"
      />
      <p className="aviso">
        Os dados da EPE são estaduais (Bahia) e não representam o consumo dos bairros
        estudados.
      </p>
      <EmConstrucao
        itens={[
          'Série de consumo residencial da Bahia',
          'Número de consumidores residenciais',
          'Separação entre indicadores estaduais e dados locais',
        ]}
      />
    </>
  )
}
