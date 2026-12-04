import { useMemo, useState } from 'react'
import {
  Bar,
  BarChart,
  CartesianGrid,
  Legend,
  ReferenceLine,
  ResponsiveContainer,
  Tooltip,
  XAxis,
  YAxis,
} from 'recharts'
import CabecalhoTela from '../components/CabecalhoTela.jsx'
import Estado from '../components/Estado.jsx'
import {
  CLASSIFICACOES,
  CODIGOS,
  CORES,
  DIMENSOES,
  NOMES_CURTOS,
  buscarObservacoes,
  buscarUdhs,
  formatar,
  formatarNumero,
  indexar,
  useConsulta,
} from '../lib/dados.js'

const TERRITORIOS = [CODIGOS.beiru, CODIGOS.pernambues, CODIGOS.salvador]
const DIMENSOES_CENSO = ['demografica', 'economica', 'social', 'habitacional', 'urbana', 'socioenergetica']

// Diferenças só fazem sentido entre valores da mesma unidade e escala.
function diferencas(a, b, unidade) {
  if (a == null || b == null) return { abs: null, pct: null }
  const abs = a - b
  if (unidade === '%') return { abs, pct: null, pp: true } // diferença em pontos percentuais
  return { abs, pct: b !== 0 ? (a / b - 1) * 100 : null }
}

const consultarComparativo = () => buscarObservacoes({ codigos: TERRITORIOS })

export default function Comparativo() {
  const [dimensao, setDimensao] = useState('habitacional')
  const obs = useConsulta(consultarComparativo)
  const udhs = useConsulta(buscarUdhs)

  const idx = useMemo(() => indexar(obs.dados), [obs.dados])
  const indicadores = useMemo(() => {
    const vistos = new Map()
    for (const o of obs.dados ?? []) {
      if (o.dimensao === dimensao && !vistos.has(o.indicador_codigo)) vistos.set(o.indicador_codigo, o)
    }
    return [...vistos.values()]
  }, [obs.dados, dimensao])

  const percentuais = indicadores.filter((i) => i.unidade === '%')
  const dadosBarras = percentuais.map((i) => ({
    indicador: i.indicador.replace('Domicílios ', '').replace('População ', ''),
    ...Object.fromEntries(TERRITORIOS.map((t) => [NOMES_CURTOS[t], idx[t]?.[i.indicador_codigo]?.valor])),
  }))

  const ievs = ['ievs_renda', 'ievs_habitacao', 'ievs_urbano', 'ievs'].map((c) => ({
    dimensao: idx[CODIGOS.beiru]?.[c]?.indicador.replace('IEVS — dimensão ', '').replace('IEVS exploratório', 'IEVS (total)'),
    [NOMES_CURTOS[CODIGOS.beiru]]: idx[CODIGOS.beiru]?.[c]?.valor,
    [NOMES_CURTOS[CODIGOS.pernambues]]: idx[CODIGOS.pernambues]?.[c]?.valor,
  }))

  const ivsSalvador = idx[CODIGOS.salvador]?.ivs?.valor
  const dadosUdh = (udhs.dados ?? [])
    .filter((o) => o.indicador_codigo === 'ivs')
    .map((o) => ({
      udh: o.territorio,
      bairro: o.territorio_pai_id,
      ivs: o.valor,
      cor:
        obs.dados?.find((x) => x.territorio_id === o.territorio_pai_id)?.codigo_ibge === CODIGOS.pernambues
          ? CORES[CODIGOS.pernambues]
          : CORES[CODIGOS.beiru],
    }))
    .sort((a, b) => b.ivs - a.ivs)

  return (
    <>
      <CabecalhoTela
        titulo="Comparativo territorial"
        descricao="Beiru/Tancredo Neves × Pernambués, com Salvador como referência. Diferenças são calculadas só entre valores comparáveis (mesma unidade, fonte e ano)."
        fonte="IBGE — Censo 2022; IPEA — Atlas da Vulnerabilidade Social (2010)"
        ano="2022 (Censo) e 2010 (IVS)"
      />

      <div className="filtros">
        <label className="filtro">
          Dimensão
          <select value={dimensao} onChange={(e) => setDimensao(e.target.value)}>
            {DIMENSOES_CENSO.map((d) => (
              <option key={d} value={d}>
                {DIMENSOES[d]}
              </option>
            ))}
          </select>
        </label>
      </div>

      <Estado carregando={obs.carregando} erro={obs.erro} vazio={!obs.dados?.length}>
        {dadosBarras.length > 0 && (
          <section className="bloco painel">
            <h2>Indicadores percentuais — {DIMENSOES[dimensao]}</h2>
            <ResponsiveContainer width="100%" height={Math.max(260, dadosBarras.length * 70)}>
              <BarChart data={dadosBarras} layout="vertical" barGap={2} margin={{ left: 10, right: 20 }}>
                <CartesianGrid horizontal={false} stroke="#e4e7eb" />
                <XAxis type="number" domain={[0, 100]} unit="%" tickLine={false} />
                <YAxis type="category" dataKey="indicador" width={200} tickLine={false} tick={{ fontSize: 12 }} />
                <Tooltip formatter={(v) => `${formatarNumero(v)}%`} />
                <Legend />
                {TERRITORIOS.map((t) => (
                  <Bar key={t} dataKey={NOMES_CURTOS[t]} fill={CORES[t]} radius={[0, 4, 4, 0]} barSize={12} />
                ))}
              </BarChart>
            </ResponsiveContainer>
            <p className="fonte-grafico">Fonte: IBGE, Censo 2022. Passe o mouse sobre as barras para ver os valores.</p>
          </section>
        )}

        {dimensao === 'socioenergetica' && (
          <section className="bloco painel">
            <h2>IEVS exploratório por dimensão</h2>
            <p className="painel__legenda">
              0 = menos vulnerável e 1 = mais vulnerável entre os bairros de Salvador. Índice exploratório da equipe,
              não oficial. Posição no ranking: Beiru {formatar(idx[CODIGOS.beiru]?.ievs_posicao?.valor, 'posição')}, Pernambués{' '}
              {formatar(idx[CODIGOS.pernambues]?.ievs_posicao?.valor, 'posição')} ({idx[CODIGOS.beiru]?.ievs_posicao?.observacao}).
            </p>
            <ResponsiveContainer width="100%" height={280}>
              <BarChart data={ievs} barGap={2}>
                <CartesianGrid vertical={false} stroke="#e4e7eb" />
                <XAxis dataKey="dimensao" tickLine={false} />
                <YAxis domain={[0, 1]} tickLine={false} axisLine={false} />
                <Tooltip formatter={(v) => formatar(v, 'índice')} />
                <Legend />
                {[CODIGOS.beiru, CODIGOS.pernambues].map((t) => (
                  <Bar key={t} dataKey={NOMES_CURTOS[t]} fill={CORES[t]} radius={[4, 4, 0, 0]} maxBarSize={48} />
                ))}
              </BarChart>
            </ResponsiveContainer>
          </section>
        )}

        <section className="bloco">
          <h2>Tabela comparativa — {DIMENSOES[dimensao]}</h2>
          <div className="tabela-rolagem">
            <table className="tabela">
              <thead>
                <tr>
                  <th>Indicador</th>
                  <th>Classificação</th>
                  {TERRITORIOS.map((t) => (
                    <th key={t} className="num">
                      {NOMES_CURTOS[t]}
                    </th>
                  ))}
                  <th className="num">Beiru − Pernambués</th>
                  <th className="num">Diferença %</th>
                </tr>
              </thead>
              <tbody>
                {indicadores.map((i) => {
                  const a = idx[CODIGOS.beiru]?.[i.indicador_codigo]?.valor
                  const b = idx[CODIGOS.pernambues]?.[i.indicador_codigo]?.valor
                  const d = diferencas(a, b, i.unidade)
                  const posicao = i.unidade.startsWith('posição')
                  return (
                    <tr key={i.indicador_codigo}>
                      <td>
                        {i.indicador}
                        <span className="tabela__unidade">{i.unidade}</span>
                      </td>
                      <td>
                        <span className={`selo selo--${i.classificacao}`}>{CLASSIFICACOES[i.classificacao]}</span>
                      </td>
                      {TERRITORIOS.map((t) => (
                        <td key={t} className="num">
                          {formatar(idx[t]?.[i.indicador_codigo]?.valor, i.unidade)}
                        </td>
                      ))}
                      <td className="num">
                        {d.abs == null || posicao ? '—' : `${d.abs > 0 ? '+' : ''}${formatarNumero(d.abs, 2)}${d.pp ? ' p.p.' : ''}`}
                      </td>
                      <td className="num">
                        {d.pct == null || posicao ? '—' : `${d.pct > 0 ? '+' : ''}${formatarNumero(d.pct)}%`}
                      </td>
                    </tr>
                  )
                })}
              </tbody>
            </table>
          </div>
          <p className="fonte-grafico">
            Para indicadores em %, a diferença é dada em pontos percentuais (p.p.) e a diferença relativa não é calculada.
          </p>
        </section>
      </Estado>

      <section className="bloco painel">
        <h2>IVS do IPEA nas UDHs que citam os bairros (2010)</h2>
        <p className="painel__legenda">
          UDHs (Unidades de Desenvolvimento Humano) não coincidem com os bairros do IBGE: a associação é feita pelo nome e
          serve só como contexto. A linha tracejada é o IVS de Salvador ({formatar(ivsSalvador, 'índice')}). Barras azuis:
          UDHs de Beiru/Tancredo Neves; laranjas: UDHs de Pernambués.
        </p>
        <Estado carregando={udhs.carregando} erro={udhs.erro} vazio={!dadosUdh.length}>
          <ResponsiveContainer width="100%" height={Math.max(300, dadosUdh.length * 40)}>
            <BarChart data={dadosUdh} layout="vertical" margin={{ left: 10, right: 30 }}>
              <CartesianGrid horizontal={false} stroke="#e4e7eb" />
              <XAxis type="number" domain={[0, 0.6]} tickLine={false} />
              <YAxis type="category" dataKey="udh" width={300} tickLine={false} tick={{ fontSize: 11 }} />
              <Tooltip formatter={(v) => formatar(v, 'índice')} />
              {ivsSalvador != null && (
                <ReferenceLine x={ivsSalvador} stroke="#52606d" strokeDasharray="4 4" label={{ value: 'Salvador', position: 'top', fontSize: 11 }} />
              )}
              <Bar dataKey="ivs" name="IVS" radius={[0, 4, 4, 0]} barSize={14} shape={(p) => <rect x={p.x} y={p.y} width={p.width} height={p.height} rx={3} fill={p.payload.cor} />} />
            </BarChart>
          </ResponsiveContainer>
          <p className="fonte-grafico">Fonte: IPEA, Atlas da Vulnerabilidade Social, base Censo 2010. Dado observado na escala UDH.</p>
        </Estado>
      </section>
    </>
  )
}
