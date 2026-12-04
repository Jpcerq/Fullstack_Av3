import { Suspense, lazy } from 'react'
import { Navigate, Route, Routes } from 'react-router-dom'
import Layout from './components/Layout.jsx'

// Cada tela é carregada sob demanda (o mapa e os gráficos não pesam nas outras telas).
const VisaoGeral = lazy(() => import('./pages/VisaoGeral.jsx'))
const Comparativo = lazy(() => import('./pages/Comparativo.jsx'))
const Mapa = lazy(() => import('./pages/Mapa.jsx'))
const Energia = lazy(() => import('./pages/Energia.jsx'))
const Analises = lazy(() => import('./pages/Analises.jsx'))
const Metodologia = lazy(() => import('./pages/Metodologia.jsx'))

const carregando = <p className="estado estado--carregando">Carregando tela…</p>

export default function App() {
  return (
    <Routes>
      <Route element={<Layout />}>
        <Route index element={<Suspense fallback={carregando}><VisaoGeral /></Suspense>} />
        <Route path="comparativo" element={<Suspense fallback={carregando}><Comparativo /></Suspense>} />
        <Route path="mapa" element={<Suspense fallback={carregando}><Mapa /></Suspense>} />
        <Route path="energia" element={<Suspense fallback={carregando}><Energia /></Suspense>} />
        <Route path="analises" element={<Suspense fallback={carregando}><Analises /></Suspense>} />
        <Route path="metodologia" element={<Suspense fallback={carregando}><Metodologia /></Suspense>} />
        <Route path="*" element={<Navigate to="/" replace />} />
      </Route>
    </Routes>
  )
}
