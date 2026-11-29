import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseKey = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY

export const supabaseConfigurado = Boolean(supabaseUrl && supabaseKey)

if (!supabaseConfigurado) {
  console.warn(
    'Variáveis VITE_SUPABASE_URL e VITE_SUPABASE_PUBLISHABLE_KEY não definidas. ' +
      'Copie frontend/.env.example para frontend/.env.',
  )
}

// Cliente somente leitura: usa a chave pública, protegida pelas políticas RLS do banco.
export const supabase = supabaseConfigurado ? createClient(supabaseUrl, supabaseKey) : null
