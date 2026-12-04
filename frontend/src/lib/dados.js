import { useEffect, useState } from 'react'
import { supabase } from './supabase.js'

// Códigos IBGE dos territórios usados nas telas.
export const CODIGOS = {
  beiru: '2927408018',
  pernambues: '2927408117',
  salvador: '2927408',
  bahia: '29',
}

// Cores fixas por território (a cor acompanha o território, nunca a posição).
// Cores da paleta do site: verde e laranja para os bairros (contraste de luminosidade alto,
// legível para daltonismo) e cinza para Salvador, que aparece só como referência.
export const CORES = {
  [CODIGOS.beiru]: '#1f6b57',
  [CODIGOS.pernambues]: '#e07b39',
  [CODIGOS.salvador]: '#b3bcb6',
}

// Cores auxiliares dos gráficos.
export const GRADE = '#e4e8df'
export const REFERENCIA = '#66726e'

export const NOMES_CURTOS = {
  [CODIGOS.beiru]: 'Beiru/Tancredo Neves',
  [CODIGOS.pernambues]: 'Pernambués',
  [CODIGOS.salvador]: 'Salvador',
}

export const DIMENSOES = {
  demografica: 'Demográfica',
  economica: 'Econômica',
  social: 'Social',
  habitacional: 'Habitacional',
  urbana: 'Urbana',
  energetica: 'Energética',
  socioenergetica: 'Socioenergética',
}

export const CLASSIFICACOES = {
  observado: 'Dado observado',
  derivado: 'Indicador derivado',
  proxy: 'Proxy/estimativa',
}

const COLUNAS_OBS =
  'territorio_id, territorio, territorio_tipo, codigo_ibge, indicador_codigo, indicador, unidade, dimensao, classificacao, fonte_codigo, instituicao, fonte, ano, valor, observacao'

function exigirSupabase() {
  if (!supabase) throw new Error('Supabase não configurado. Defina as variáveis VITE_SUPABASE_* no .env.')
}

async function executar(consulta) {
  const { data, error } = await consulta
  if (error) throw new Error(error.message)
  return data ?? []
}

/** Observações filtradas por território, ano, dimensão e fonte (instituição). */
export async function buscarObservacoes({ codigos, ano, dimensao, instituicao, indicadores } = {}) {
  exigirSupabase()
  let q = supabase.from('vw_observacoes').select(COLUNAS_OBS)
  if (codigos) q = q.in('codigo_ibge', codigos)
  if (ano) q = q.eq('ano', ano)
  if (dimensao) q = q.eq('dimensao', dimensao)
  if (instituicao) q = q.eq('instituicao', instituicao)
  if (indicadores) q = q.in('indicador_codigo', indicadores)
  return executar(q.order('ano').limit(5000))
}

export async function buscarBairros() {
  exigirSupabase()
  return executar(
    supabase.from('territories').select('id, nome, codigo_ibge, nome_alternativo').eq('tipo', 'bairro').order('nome'),
  )
}

/** Bairros e setores com geometria, para o mapa. */
export async function buscarGeometrias() {
  exigirSupabase()
  return executar(
    supabase
      .from('territories')
      .select('id, nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo, geometria')
      .in('tipo', ['bairro', 'setor_censitario'])
      .not('geometria', 'is', null),
  )
}

/** Observações dos setores censitários (escala intraurbana). */
export async function buscarObservacoesSetores() {
  exigirSupabase()
  return executar(
    supabase
      .from('vw_observacoes')
      .select('territorio_id, codigo_ibge, indicador_codigo, valor, observacao')
      .eq('territorio_tipo', 'setor_censitario')
      .limit(5000),
  )
}

export async function buscarUdhs() {
  exigirSupabase()
  return executar(
    supabase
      .from('vw_observacoes')
      .select(COLUNAS_OBS + ', territorio_pai_id')
      .eq('territorio_tipo', 'udh'),
  )
}

export async function buscarIndicadores() {
  exigirSupabase()
  return executar(supabase.from('indicadores').select('*').order('dimensao').order('nome'))
}

export async function buscarFontes() {
  exigirSupabase()
  return executar(supabase.from('fontes').select('*').order('instituicao').order('titulo'))
}

export async function buscarAnalises() {
  exigirSupabase()
  return executar(supabase.from('analyses').select('*').order('ordem'))
}

/** Hook genérico: executa a consulta uma vez e devolve { dados, erro, carregando }. */
export function useConsulta(funcao) {
  const [estado, setEstado] = useState({ dados: null, erro: null, carregando: true })
  useEffect(() => {
    let ativo = true
    funcao()
      .then((dados) => ativo && setEstado({ dados, erro: null, carregando: false }))
      .catch((erro) => ativo && setEstado({ dados: null, erro: erro.message, carregando: false }))
    return () => {
      ativo = false
    }
  }, [funcao])
  return estado
}

/** Índice: valores[codigo_ibge][indicador_codigo] = observação. */
export function indexar(observacoes) {
  const idx = {}
  for (const o of observacoes ?? []) {
    idx[o.codigo_ibge] ??= {}
    idx[o.codigo_ibge][o.indicador_codigo] = o
  }
  return idx
}

const fmtInteiro = new Intl.NumberFormat('pt-BR', { maximumFractionDigits: 0 })
const fmt1 = new Intl.NumberFormat('pt-BR', { minimumFractionDigits: 1, maximumFractionDigits: 1 })
const fmt3 = new Intl.NumberFormat('pt-BR', { minimumFractionDigits: 3, maximumFractionDigits: 3 })
const fmtReal = new Intl.NumberFormat('pt-BR', { style: 'currency', currency: 'BRL', maximumFractionDigits: 0 })

/** Formata um valor conforme a unidade do indicador. */
export function formatar(valor, unidade = '') {
  if (valor === null || valor === undefined || Number.isNaN(Number(valor))) return '—'
  const v = Number(valor)
  if (unidade.startsWith('R$')) return fmtReal.format(v)
  // Valores positivos abaixo de 0,05% arredondariam para "0,0%" e esconderiam que existem.
  if (unidade === '%') return v > 0 && v < 0.05 ? '<0,1%' : `${fmt1.format(v)}%`
  if (unidade.startsWith('índice')) return fmt3.format(v)
  if (unidade.startsWith('posição')) return `${fmtInteiro.format(v)}º`
  if (Math.abs(v) >= 1000 || ['pessoas', 'domicílios', 'unidades consumidoras'].includes(unidade)) return fmtInteiro.format(v)
  return fmt1.format(v)
}

// Unidade exibida ao lado do valor nos cartões. Vazia quando o formato já deixa a unidade clara
// (%, R$, índice, posição) ou quando é uma contagem simples.
const UNIDADES_IMPLICITAS = ['%', 'pessoas', 'domicílios', 'unidades consumidoras', 'razão']
export function sufixoUnidade(unidade = '') {
  if (!unidade || UNIDADES_IMPLICITAS.includes(unidade)) return ''
  if (unidade.startsWith('R$') || unidade.startsWith('índice') || unidade.startsWith('posição')) return ''
  if (unidade.startsWith('kWh/mês')) return 'kWh/mês'
  return unidade
}

export function formatarNumero(v, casas = 1) {
  return new Intl.NumberFormat('pt-BR', { maximumFractionDigits: casas }).format(v)
}

/** Diferença com sinal: 1 casa decimal, ou 2 quando é menor que 0,1 (para não virar "+0,0"). */
export function formatarDiferenca(v) {
  const casas = Math.abs(v) < 0.1 ? 2 : 1
  const texto = new Intl.NumberFormat('pt-BR', { minimumFractionDigits: casas, maximumFractionDigits: casas }).format(v)
  return v > 0 ? `+${texto}` : texto
}
