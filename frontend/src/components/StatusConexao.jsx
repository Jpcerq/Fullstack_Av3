import { useEffect, useState } from 'react'
import { supabase, supabaseConfigurado } from '../lib/supabase.js'

export default function StatusConexao({ compacto = false }) {
  const [status, setStatus] = useState(supabaseConfigurado ? 'verificando' : 'sem-config')

  useEffect(() => {
    if (!supabase) return
    supabase.from('territories').select('id', { count: 'exact', head: true })
      .then(({ error }) => setStatus(error ? 'sem-dados' : 'ok'))
  }, [])

  const mensagens = {
    'sem-config': 'Supabase não configurado',
    verificando: 'Verificando dados',
    'sem-dados': 'Banco indisponível',
    ok: 'Banco conectado',
  }

  return <span className={`status-conexao status-conexao--${status} ${compacto ? 'status-conexao--compacto' : ''}`}><i />{mensagens[status]}</span>
}
