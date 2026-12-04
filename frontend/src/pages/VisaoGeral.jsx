import { useState } from 'react'
import { Bar, BarChart, CartesianGrid, Legend, ResponsiveContainer, Tooltip, XAxis, YAxis } from 'recharts'
import CabecalhoTela from '../components/CabecalhoTela.jsx'
import CartaoIndicador from '../components/CartaoIndicador.jsx'
import Estado from '../components/Estado.jsx'
import { CODIGOS, CORES, GRADE, buscarBairros, buscarObservacoes, formatarNumero, indexar, useConsulta } from '../lib/dados.js'

const GRUPOS = [
  { titulo: 'População e domicílios', codigos: ['populacao', 'domicilios_ocupados', 'media_moradores', 'densidade'] },
  { titulo: 'Rendimento', codigos: ['renda_media_responsavel', 'renda_mediana_responsavel', 'renda_mediana_sm'] },
  { titulo: 'Saneamento e moradia', codigos: ['pct_agua_rede', 'pct_esgoto_adequado', 'pct_lixo_coletado', 'pct_pop_fcu'] },
  { titulo: 'Infraestrutura do entorno', codigos: ['pct_iluminacao_publica', 'pct_via_pavimentada', 'pct_calcada', 'pct_arborizacao'] },
]

const FAIXAS = [
  { codigo: 'pct_0_14', rotulo: '0 a 14 anos' },
  { codigo: 'pct_15_59', rotulo: '15 a 59 anos' },
  { codigo: 'pct_60_mais', rotulo: '60 anos ou mais' },
]

const consultarVisao = () =>
  buscarObservacoes({ codigos: [CODIGOS.beiru, CODIGOS.pernambues, CODIGOS.salvador], ano: 2022 })

export default function VisaoGeral() {
  const [bairro, setBairro] = useState(CODIGOS.beiru)
  const bairros = useConsulta(buscarBairros)
  const obs = useConsulta(consultarVisao)
  const idx = indexar(obs.dados)
  const nomeBairro = bairros.dados?.find((b) => b.codigo_ibge === bairro)?.nome ?? ''

  const etaria = FAIXAS.map((f) => ({
    faixa: f.rotulo,
    [nomeBairro]: idx[bairro]?.[f.codigo]?.valor,
    Salvador: idx[CODIGOS.salvador]?.[f.codigo]?.valor,
  }))

  return (
    <>
      <CabecalhoTela
        titulo="Visão geral"
        descricao="Indicadores de população, domicílios, rendimento e infraestrutura do bairro selecionado, com Salvador como referência."
        fonte="IBGE — Censo Demográfico 2022 (agregados por bairro)"
        ano="2022"
      />

      <div className="filtros">
        <label className="filtro">
          Bairro
          <select value={bairro} onChange={(e) => setBairro(e.target.value)}>
            {(bairros.dados ?? []).map((b) => (
              <option key={b.codigo_ibge} value={b.codigo_ibge}>
                {b.nome}
              </option>
            ))}
          </select>
        </label>
      </div>

      <Estado carregando={obs.carregando || bairros.carregando} erro={obs.erro || bairros.erro} vazio={!obs.dados?.length}>
        {GRUPOS.map((g) => (
          <section key={g.titulo} className="bloco">
            <h2>{g.titulo}</h2>
            <div className="grade-cartoes">
              {g.codigos.map((c) => (
                <CartaoIndicador key={c} obs={idx[bairro]?.[c]} referencia={idx[CODIGOS.salvador]?.[c]} />
              ))}
            </div>
          </section>
        ))}

        <section className="bloco painel">
          <h2>Composição etária</h2>
          <p className="painel__legenda">Percentual da população por faixa de idade — {nomeBairro} e Salvador.</p>
          <ResponsiveContainer width="100%" height={280}>
            <BarChart data={etaria} barGap={2} margin={{ top: 10, right: 10, left: 0, bottom: 0 }}>
              <CartesianGrid vertical={false} stroke={GRADE} />
              <XAxis dataKey="faixa" tickLine={false} />
              <YAxis unit="%" tickLine={false} axisLine={false} />
              <Tooltip formatter={(v) => `${formatarNumero(v)}%`} />
              <Legend />
              <Bar dataKey={nomeBairro} fill={CORES[bairro]} radius={[4, 4, 0, 0]} maxBarSize={48} />
              <Bar dataKey="Salvador" fill={CORES[CODIGOS.salvador]} radius={[4, 4, 0, 0]} maxBarSize={48} />
            </BarChart>
          </ResponsiveContainer>
          <p className="fonte-grafico">Fonte: IBGE, Censo 2022 — Agregados por bairro: Demografia. Indicador derivado.</p>
        </section>
      </Estado>
    </>
  )
}
