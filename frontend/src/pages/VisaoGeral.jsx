import { useState } from 'react'
import CabecalhoTela from '../components/CabecalhoTela.jsx'
import EmConstrucao from '../components/EmConstrucao.jsx'
import StatusConexao from '../components/StatusConexao.jsx'

const bairros = ['Beiru/Tancredo Neves', 'Pernambués']

export default function VisaoGeral() {
  const [bairro, setBairro] = useState(bairros[0])

  return (
    <>
      <CabecalhoTela
        titulo="Visão geral"
        descricao="Indicadores de população, domicílios, rendimento e infraestrutura do bairro selecionado."
        fonte="IBGE — Censo Demográfico 2022"
        ano="2022"
      />

      <label className="filtro">
        Bairro
        <select value={bairro} onChange={(e) => setBairro(e.target.value)}>
          {bairros.map((b) => (
            <option key={b}>{b}</option>
          ))}
        </select>
      </label>

      <StatusConexao />

      <EmConstrucao
        itens={[
          'Cartões com população, domicílios e média de moradores',
          'Indicadores de rendimento',
          'Indicadores de infraestrutura (água, esgoto e lixo)',
        ]}
      />
    </>
  )
}
