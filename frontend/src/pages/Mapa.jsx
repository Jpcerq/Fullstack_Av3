import CabecalhoTela from '../components/CabecalhoTela.jsx'
import EmConstrucao from '../components/EmConstrucao.jsx'

export default function Mapa() {
  return (
    <>
      <CabecalhoTela
        titulo="Mapa de vulnerabilidade"
        descricao="Limites oficiais dos bairros e setores censitários com camadas temáticas e legendas."
        fonte="IBGE — Malha de bairros e setores do Censo 2022"
        ano="2022"
      />
      <EmConstrucao
        itens={[
          'Mapa com os limites oficiais (Leaflet)',
          'Camadas temáticas por indicador',
          'Legendas e uso de setores censitários quando compatíveis',
        ]}
      />
    </>
  )
}
