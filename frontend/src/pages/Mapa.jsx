import { useEffect, useMemo, useState } from 'react'
import L from 'leaflet'
import { GeoJSON, MapContainer, TileLayer, useMap } from 'react-leaflet'
import 'leaflet/dist/leaflet.css'
import CabecalhoTela from '../components/CabecalhoTela.jsx'
import Estado from '../components/Estado.jsx'
import { buscarGeometrias, buscarObservacoesSetores, formatar, useConsulta } from '../lib/dados.js'

// Camadas temáticas por setor censitário. "inverter" = valores baixos indicam mais vulnerabilidade.
const CAMADAS = [
  { codigo: 'renda_media_responsavel', rotulo: 'Rendimento médio do responsável', unidade: 'R$/mês', inverter: true },
  { codigo: 'pct_esgoto_adequado', rotulo: 'Domicílios com esgotamento adequado', unidade: '%', inverter: true },
  { codigo: 'pct_iluminacao_publica', rotulo: 'Domicílios em face com iluminação pública', unidade: '%', inverter: true },
  { codigo: 'pct_via_pavimentada', rotulo: 'Domicílios em face com via pavimentada', unidade: '%', inverter: true },
  { codigo: 'pct_arborizacao', rotulo: 'Domicílios em face com arborização', unidade: '%', inverter: true },
  { codigo: 'densidade', rotulo: 'Densidade demográfica', unidade: 'hab/km²', inverter: false },
  { codigo: 'populacao', rotulo: 'População residente', unidade: 'pessoas', inverter: false },
]

// Rampa sequencial de um só tom (azul), do claro ao escuro. Escuro = mais vulnerável/maior.
const RAMPA = ['#cce3fd', '#84b9f3', '#338ced', '#2370cd', '#0e3d7e']
const SEM_DADO = '#e4e7eb'

// Enquadra o mapa nos limites dos dois bairros.
function Enquadrar({ colecao }) {
  const mapa = useMap()
  useEffect(() => {
    if (colecao.features.length) mapa.fitBounds(L.geoJSON(colecao).getBounds(), { padding: [20, 20] })
  }, [mapa, colecao])
  return null
}

function quantis(valores, n = 5) {
  const v = [...valores].sort((a, b) => a - b)
  return Array.from({ length: n - 1 }, (_, i) => v[Math.floor(((i + 1) * v.length) / n)])
}

export default function Mapa() {
  const [camada, setCamada] = useState(CAMADAS[0].codigo)
  const [destacarFcu, setDestacarFcu] = useState(true)
  const geo = useConsulta(buscarGeometrias)
  const obs = useConsulta(buscarObservacoesSetores)
  const def = CAMADAS.find((c) => c.codigo === camada)

  const valores = useMemo(() => {
    const m = {}
    for (const o of obs.dados ?? []) if (o.indicador_codigo === camada) m[o.territorio_id] = o.valor
    return m
  }, [obs.dados, camada])

  const limites = useMemo(() => quantis(Object.values(valores).filter((v) => v != null)), [valores])

  const classe = (v) => {
    if (v == null) return -1
    let c = limites.findIndex((l) => v < l)
    if (c === -1) c = limites.length
    return def.inverter ? limites.length - c : c
  }

  const bairros = (geo.dados ?? []).filter((t) => t.tipo === 'bairro')
  const setores = (geo.dados ?? []).filter((t) => t.tipo === 'setor_censitario')
  const nomeBairro = Object.fromEntries(bairros.map((b) => [b.id, b.nome]))

  const colecaoSetores = useMemo(
    () => ({
      type: 'FeatureCollection',
      features: setores.map((s) => ({
        type: 'Feature',
        geometry: s.geometria,
        properties: { id: s.id, codigo: s.codigo_ibge, fcu: s.nome_alternativo, bairro: s.territorio_pai_id },
      })),
    }),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [geo.dados],
  )
  const colecaoBairros = useMemo(
    () => ({
      type: 'FeatureCollection',
      features: bairros.map((b) => ({ type: 'Feature', geometry: b.geometria, properties: { nome: b.nome } })),
    }),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [geo.dados],
  )

  const estilo = (f) => {
    const c = classe(valores[f.properties.id])
    const fcu = destacarFcu && f.properties.fcu
    return {
      fillColor: c < 0 ? SEM_DADO : RAMPA[c],
      fillOpacity: 0.85,
      color: fcu ? '#191919' : '#ffffff',
      weight: fcu ? 1.5 : 0.8,
      dashArray: fcu ? '3 3' : null,
    }
  }

  const aoCriar = (f, layer) => {
    const v = valores[f.properties.id]
    layer.bindTooltip(
      `<strong>Setor ${f.properties.codigo}</strong><br/>${nomeBairro[f.properties.bairro] ?? ''}` +
        (f.properties.fcu ? `<br/>Favela/comunidade urbana: ${f.properties.fcu}` : '') +
        `<br/>${def.rotulo}: <strong>${v == null ? 'sem dado (sigilo ou não levantado)' : formatar(v, def.unidade)}</strong>`,
      { sticky: true },
    )
  }

  const faixas = [null, ...limites].map((ini, i) => ({ ini, fim: limites[i] ?? null }))

  return (
    <>
      <CabecalhoTela
        titulo="Mapa de vulnerabilidade"
        descricao="Limites oficiais dos dois bairros e camadas temáticas por setor censitário (a menor unidade publicada pelo Censo)."
        fonte="IBGE — Malha de setores e agregados do Censo 2022"
        ano="2022"
      />

      <div className="filtros">
        <label className="filtro">
          Camada temática
          <select value={camada} onChange={(e) => setCamada(e.target.value)}>
            {CAMADAS.map((c) => (
              <option key={c.codigo} value={c.codigo}>
                {c.rotulo}
              </option>
            ))}
          </select>
        </label>
        <label className="filtro filtro--checkbox">
          <input type="checkbox" checked={destacarFcu} onChange={(e) => setDestacarFcu(e.target.checked)} />
          Contornar setores em favela ou comunidade urbana
        </label>
      </div>

      <Estado carregando={geo.carregando || obs.carregando} erro={geo.erro || obs.erro} vazio={!setores.length}>
        <div className="mapa-layout">
          <div className="mapa">
            <MapContainer center={[-12.965, -38.458]} zoom={14} scrollWheelZoom style={{ height: '100%', width: '100%' }}>
              <TileLayer
                attribution='&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>'
                url="https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png"
              />
              <GeoJSON key={`${camada}-${destacarFcu}`} data={colecaoSetores} style={estilo} onEachFeature={aoCriar} />
              <GeoJSON
                data={colecaoBairros}
                style={{ fill: false, color: '#191919', weight: 3 }}
                onEachFeature={(f, l) => l.bindTooltip(f.properties.nome, { permanent: true, direction: 'center', className: 'rotulo-bairro' })}
                interactive={false}
              />
              <Enquadrar colecao={colecaoBairros} />
            </MapContainer>
          </div>
          <aside className="legenda-mapa" aria-label="Legenda">
            <h3>{def.rotulo}</h3>
            <p className="legenda-mapa__nota">Quintis entre os setores dos dois bairros. Mais escuro = {def.inverter ? 'menor valor (mais vulnerável)' : 'maior valor'}.</p>
            <ul>
              {faixas.map((f, i) => {
                const c = def.inverter ? limites.length - i : i
                return (
                  <li key={i}>
                    <span className="legenda-mapa__cor" style={{ background: RAMPA[c] }} />
                    {f.ini == null ? `até ${formatar(f.fim, def.unidade)}` : f.fim == null ? `${formatar(f.ini, def.unidade)} ou mais` : `${formatar(f.ini, def.unidade)} a ${formatar(f.fim, def.unidade)}`}
                  </li>
                )
              })}
              <li>
                <span className="legenda-mapa__cor" style={{ background: SEM_DADO }} />
                Sem dado (sigilo ou setor fora do levantamento)
              </li>
              {destacarFcu && (
                <li>
                  <span className="legenda-mapa__cor legenda-mapa__cor--fcu" />
                  Setor em favela ou comunidade urbana
                </li>
              )}
            </ul>
            <p className="legenda-mapa__nota">
              Fonte: IBGE, Censo 2022 (agregados por setor). Indicadores do entorno não medem qualidade nem continuidade dos
              serviços.
            </p>
          </aside>
        </div>
      </Estado>
    </>
  )
}
