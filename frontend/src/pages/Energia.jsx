import { useMemo, useState } from 'react'
import { CartesianGrid, Legend, Line, LineChart, ResponsiveContainer, Tooltip, XAxis, YAxis } from 'recharts'
import CabecalhoTela from '../components/CabecalhoTela.jsx'
import CartaoIndicador from '../components/CartaoIndicador.jsx'
import Estado from '../components/Estado.jsx'
import { CODIGOS, GRADE, buscarObservacoes, formatar, formatarNumero, useConsulta } from '../lib/dados.js'

const VERDE = '#1f6b57'
const LARANJA = '#e07b39'

function serie(obs, codigos) {
  const anos = {}
  for (const o of obs) {
    if (!codigos.includes(o.indicador_codigo)) continue
    anos[o.ano] ??= { ano: o.ano }
    anos[o.ano][o.indicador_codigo] = o.valor
  }
  return Object.values(anos).sort((a, b) => a.ano - b.ano)
}

function Grafico({ titulo, legenda, dados, linhas, unidade, formatoEixo }) {
  return (
    <section className="bloco painel">
      <h2>{titulo}</h2>
      {legenda && <p className="painel__legenda">{legenda}</p>}
      <ResponsiveContainer width="100%" height={280}>
        <LineChart data={dados} margin={{ top: 10, right: 20, left: 10, bottom: 0 }}>
          <CartesianGrid vertical={false} stroke={GRADE} />
          <XAxis dataKey="ano" tickLine={false} tick={{ fontSize: 12 }} />
          <YAxis tickLine={false} axisLine={false} tickFormatter={formatoEixo} width={70} tick={{ fontSize: 12 }} />
          <Tooltip formatter={(v) => formatar(v, unidade)} labelFormatter={(a) => `Ano ${a}`} />
          {linhas.length > 1 && <Legend />}
          {linhas.map((l) => (
            <Line key={l.chave} dataKey={l.chave} name={l.nome} stroke={l.cor} strokeWidth={2} dot={{ r: 3 }} activeDot={{ r: 5 }} />
          ))}
        </LineChart>
      </ResponsiveContainer>
      <p className="fonte-grafico">Fonte: EPE — Anuário Estatístico de Energia Elétrica (dados brutos). Escala: Bahia.</p>
    </section>
  )
}

const consultarEpe = () => buscarObservacoes({ codigos: [CODIGOS.bahia], instituicao: 'EPE' })

export default function Energia() {
  const obs = useConsulta(consultarEpe)
  const anos = useMemo(() => [...new Set((obs.dados ?? []).map((o) => o.ano))].sort(), [obs.dados])
  const [anoEscolhido, setAno] = useState(null)
  const ano = anoEscolhido ?? anos.at(-1)
  const doAno = Object.fromEntries((obs.dados ?? []).filter((o) => o.ano === ano).map((o) => [o.indicador_codigo, o]))
  const dados = obs.dados ?? []

  return (
    <>
      <CabecalhoTela
        titulo="Análise energética"
        descricao="Consumo e consumidores residenciais de energia elétrica na Bahia, como contexto para os bairros."
        fonte="EPE — Anuário Estatístico de Energia Elétrica"
        ano={anos.length ? `${anos[0]}–${anos.at(-1)}` : ''}
      />

      <div className="aviso" role="note">
        <strong>Dados estaduais, não dos bairros.</strong> A EPE publica consumo e consumidores por estado. Estes valores
        contextualizam Beiru/Tancredo Neves e Pernambués, mas <strong>não</strong> podem ser atribuídos a eles. No banco, eles
        estão gravados somente no território “Bahia”. Para a escala local, veja os indicadores de renda e entorno do Censo
        nas outras telas.
      </div>

      <Estado carregando={obs.carregando} erro={obs.erro} vazio={!dados.length}>
        <div className="filtros">
          <label className="filtro">
            Ano dos cartões
            <select value={ano ?? ''} onChange={(e) => setAno(Number(e.target.value))}>
              {anos.map((a) => (
                <option key={a}>{a}</option>
              ))}
            </select>
          </label>
        </div>

        <div className="grade-cartoes">
          {['epe_consumidores_residenciais', 'epe_consumo_residencial', 'epe_consumo_medio', 'epe_pct_baixa_renda'].map((c) => (
            <CartaoIndicador key={c} obs={doAno[c]} />
          ))}
        </div>

        <Grafico
          titulo="Consumo médio mensal por unidade consumidora residencial"
          legenda="Comparação entre todos os consumidores residenciais e os da subclasse Baixa Renda (Tarifa Social)."
          dados={serie(dados, ['epe_consumo_medio', 'epe_consumo_medio_baixa_renda'])}
          unidade="kWh/mês"
          formatoEixo={(v) => `${v} kWh`}
          linhas={[
            { chave: 'epe_consumo_medio', nome: 'Todos os residenciais', cor: VERDE },
            { chave: 'epe_consumo_medio_baixa_renda', nome: 'Baixa Renda (Tarifa Social)', cor: LARANJA },
          ]}
        />

        <Grafico
          titulo="Participação de consumidores vulneráveis"
          legenda="% de consumidores na Tarifa Social e % com consumo até 100 kWh/mês (proxy de baixo consumo, não de privação). Quebras na série podem refletir mudanças nas regras de cadastro."
          dados={serie(dados, ['epe_pct_baixa_renda', 'epe_pct_ate_100kwh'])}
          unidade="%"
          formatoEixo={(v) => `${v}%`}
          linhas={[
            { chave: 'epe_pct_baixa_renda', nome: 'Na Tarifa Social', cor: VERDE },
            { chave: 'epe_pct_ate_100kwh', nome: 'Consomem até 100 kWh/mês', cor: LARANJA },
          ]}
        />

        <Grafico
          titulo="Unidades consumidoras residenciais"
          dados={serie(dados, ['epe_consumidores_residenciais'])}
          unidade="unidades"
          formatoEixo={(v) => `${formatarNumero(v / 1e6)} mi`}
          linhas={[{ chave: 'epe_consumidores_residenciais', nome: 'Consumidores', cor: VERDE }]}
        />
      </Estado>
    </>
  )
}
