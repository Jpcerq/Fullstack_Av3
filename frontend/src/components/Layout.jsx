import { NavLink, Outlet } from 'react-router-dom'
import StatusConexao from './StatusConexao.jsx'

const telas = [
  { to: '/', label: 'Visão geral', icon: 'grid', end: true },
  { to: '/comparativo', label: 'Comparar territórios', icon: 'compare' },
  { to: '/mapa', label: 'Mapa territorial', icon: 'map' },
  { to: '/energia', label: 'Energia na Bahia', icon: 'bolt' },
  { to: '/analises', label: 'Análises', icon: 'chart' },
  { to: '/metodologia', label: 'Fontes e método', icon: 'book' },
]

function Icon({ name }) {
  const paths = {
    grid: <><rect x="3" y="3" width="7" height="7" rx="1" /><rect x="14" y="3" width="7" height="7" rx="1" /><rect x="3" y="14" width="7" height="7" rx="1" /><rect x="14" y="14" width="7" height="7" rx="1" /></>,
    compare: <><path d="M4 19V5" /><path d="M4 19h16" /><path d="m7 15 3-4 3 2 5-7" /></>,
    map: <><path d="m3 6 6-3 6 3 6-3v15l-6 3-6-3-6 3V6Z" /><path d="M9 3v15M15 6v15" /></>,
    bolt: <path d="m13 2-9 12h7l-1 8 9-12h-7l1-8Z" />,
    chart: <><path d="M14 3H6a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V9Z" /><path d="M14 3v6h6" /><path d="M8 13h8M8 17h5" /></>,
    book: <><path d="M4 5.5A2.5 2.5 0 0 1 6.5 3H20v17H6.5A2.5 2.5 0 0 0 4 22V5.5Z" /><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" /></>,
    arrow: <path d="m9 18 6-6-6-6" />,
  }
  return <svg className="icone" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">{paths[name]}</svg>
}

export default function Layout() {
  return (
    <div className="app">
      <aside className="barra-lateral">
        <a className="marca" href="/" aria-label="Ir para a visão geral">
          <span className="marca__simbolo">OS</span>
          <span className="marca__texto"><strong>Observatório</strong><small>Socioenergético</small></span>
        </a>

        <div className="barra-lateral__contexto">
          <span className="sinal-online" />
          <span>Salvador, Bahia</span>
        </div>

        <nav className="navegacao" aria-label="Navegação principal">
          <span className="navegacao__titulo">Explorar</span>
          {telas.map((tela) => (
            <NavLink key={tela.to} to={tela.to} end={tela.end}>
              <Icon name={tela.icon} />
              <span>{tela.label}</span>
              <Icon name="arrow" />
            </NavLink>
          ))}
        </nav>

        <div className="barra-lateral__rodape">
          <span className="barra-lateral__ano">Base de dados</span>
          <strong>Censo Demográfico 2022</strong>
          <small>IBGE · IPEA · EPE</small>
        </div>
      </aside>

      <div className="conteudo-app">
        <header className="barra-superior">
          <div className="migalhas"><span>Painel territorial</span><i>/</i><strong>Salvador · BA</strong></div>
          <div className="barra-superior__acoes">
            <span className="tag-ano">Dados de 2022</span>
            <StatusConexao compacto />
          </div>
        </header>
        <main className="conteudo"><Outlet /></main>
        <footer className="rodape">Dados públicos para leitura do território <span>·</span> IBGE, IPEA e EPE</footer>
      </div>
    </div>
  )
}
