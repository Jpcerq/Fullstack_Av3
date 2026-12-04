import CabecalhoTela from '../components/CabecalhoTela.jsx'
import Estado from '../components/Estado.jsx'
import { buscarAnalises, useConsulta } from '../lib/dados.js'

// Respostas ao desafio analítico, lidas da tabela "analyses" do Supabase.
export default function Analises() {
  const analises = useConsulta(buscarAnalises)
  return (
    <>
      <CabecalhoTela
        titulo="Análise territorial"
        descricao="Respostas da equipe às oito perguntas do desafio analítico, com base nos dados do observatório e nas suas limitações."
        fonte="IBGE (Censo 2022), IPEA (IVS 2010) e EPE (Anuário Estatístico)"
      />
      <Estado carregando={analises.carregando} erro={analises.erro} vazio={!analises.dados?.length}>
        <div className="analises">
          {analises.dados?.map((a) => (
            <article key={a.id} className="analise">
              <p className="analise__pergunta">{a.pergunta}</p>
              <h2>{a.titulo}</h2>
              <p>{a.descricao}</p>
            </article>
          ))}
        </div>
      </Estado>
    </>
  )
}
