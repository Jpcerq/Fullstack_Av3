// Mensagens padronizadas de carregamento, erro e ausência de dados.
export default function Estado({ carregando, erro, vazio, children }) {
  if (carregando) return <p className="estado estado--carregando">Carregando dados do Supabase…</p>
  if (erro)
    return (
      <div className="estado estado--erro" role="alert">
        <strong>Não foi possível consultar o banco.</strong>
        <p>{erro}</p>
        <p>
          Confira se as migrations e o <code>supabase/seed.sql</code> foram executados e se o arquivo
          <code> .env</code> aponta para o projeto correto.
        </p>
      </div>
    )
  if (vazio)
    return (
      <p className="estado estado--vazio">
        O banco respondeu, mas não há dados. Execute o <code>supabase/seed.sql</code> no SQL Editor do Supabase.
      </p>
    )
  return children
}
