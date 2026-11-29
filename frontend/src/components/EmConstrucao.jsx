export default function EmConstrucao({ itens }) {
  return (
    <div className="em-construcao">
      <strong>Em construção</strong>
      <ul>
        {itens.map((item) => (
          <li key={item}>{item}</li>
        ))}
      </ul>
    </div>
  )
}
