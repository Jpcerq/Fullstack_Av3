import { NavLink, Outlet } from 'react-router-dom'

const telas = [
  { to: '/', label: 'Visão geral', end: true },
  { to: '/comparativo', label: 'Comparativo' },
  { to: '/mapa', label: 'Mapa' },
  { to: '/energia', label: 'Análise energética' },
  { to: '/analises', label: 'Análise territorial' },
  { to: '/metodologia', label: 'Metodologia e fontes' },
]

export default function Layout() {
  return (
    <div className="app">
      <header className="cabecalho">
        <div className="cabecalho__titulo">
          <strong>Observatório Socioenergético</strong>
          <span>Beiru/Tancredo Neves e Pernambués · Salvador/BA</span>
        </div>
        <nav className="navegacao" aria-label="Telas do observatório">
          {telas.map((tela) => (
            <NavLink key={tela.to} to={tela.to} end={tela.end}>
              {tela.label}
            </NavLink>
          ))}
        </nav>
      </header>

      <main className="conteudo">
        <Outlet />
      </main>

      <footer className="rodape">
        Fontes: IBGE (Censo 2022), IPEA (Atlas da Vulnerabilidade Social) e EPE (Anuário
        Estatístico de Energia Elétrica).
      </footer>
    </div>
  )
}
