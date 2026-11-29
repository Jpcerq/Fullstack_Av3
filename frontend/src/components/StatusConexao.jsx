import { useEffect, useState } from 'react'
import { supabase, supabaseConfigurado } from '../lib/supabase.js'

// Verifica se o frontend consegue consultar a tabela de territórios no Supabase.
export default function StatusConexao() {
  const [status, setStatus] = useState(supabaseConfigurado ? 'verificando' : 'sem-config')

  useEffect(() => {
    if (!supabase) return
    supabase
      .from('territories')
      .select('id', { count: 'exact', head: true })
      .then(({ error }) => setStatus(error ? 'sem-dados' : 'ok'))
  }, [])

  const mensagens = {
    'sem-config': 'Supabase não configurado (verifique o arquivo .env).',
    verificando: 'Verificando conexão com o banco...',
    'sem-dados': 'Conectado ao Supabase, mas as tabelas ainda não estão disponíveis.',
    ok: 'Conectado ao banco de dados.',
  }

  return <p className={`status-conexao status-conexao--${status}`}>{mensagens[status]}</p>
}
