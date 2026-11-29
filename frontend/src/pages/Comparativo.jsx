import CabecalhoTela from '../components/CabecalhoTela.jsx'
import EmConstrucao from '../components/EmConstrucao.jsx'

export default function Comparativo() {
  return (
    <>
      <CabecalhoTela
        titulo="Comparativo territorial"
        descricao="Comparação entre Beiru/Tancredo Neves e Pernambués com diferenças absolutas e percentuais quando os indicadores forem comparáveis."
        fonte="IBGE — Censo Demográfico 2022"
        ano="2022"
      />
      <EmConstrucao
        itens={[
          'Gráficos de barras por dimensão',
          'Tabela comparativa dos indicadores',
          'Diferenças absolutas e percentuais',
        ]}
      />
    </>
  )
}
