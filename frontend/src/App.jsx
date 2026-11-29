import { Navigate, Route, Routes } from 'react-router-dom'
import Layout from './components/Layout.jsx'
import VisaoGeral from './pages/VisaoGeral.jsx'
import Comparativo from './pages/Comparativo.jsx'
import Mapa from './pages/Mapa.jsx'
import Energia from './pages/Energia.jsx'
import Metodologia from './pages/Metodologia.jsx'

export default function App() {
  return (
    <Routes>
      <Route element={<Layout />}>
        <Route index element={<VisaoGeral />} />
        <Route path="comparativo" element={<Comparativo />} />
        <Route path="mapa" element={<Mapa />} />
        <Route path="energia" element={<Energia />} />
        <Route path="metodologia" element={<Metodologia />} />
        <Route path="*" element={<Navigate to="/" replace />} />
      </Route>
    </Routes>
  )
}
