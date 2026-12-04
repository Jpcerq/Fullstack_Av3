"""Etapa 3 do ETL: gera supabase/seed.sql a partir de etl/data/processed/.

Uso:  python etl/03_gerar_seed.py
Depois, rode as migrations e o seed no Supabase (SQL Editor ou `psql -f`).
O script é idempotente: apaga e recarrega os dados do observatório.
"""
import json
import math

import pandas as pd

from analises import ANALISES
from config import PROCESSED, SEED_SQL


def q(v) -> str:
    """Literal SQL seguro."""
    if v is None or (isinstance(v, float) and math.isnan(v)):
        return "null"
    if isinstance(v, (int, float)):
        return repr(float(v)) if isinstance(v, float) else str(v)
    return "'" + str(v).replace("'", "''") + "'"


def main() -> None:
    terr = pd.read_csv(PROCESSED / "territorios.csv", dtype=str, keep_default_na=False)
    fontes = pd.read_csv(PROCESSED / "fontes.csv", dtype=str, keep_default_na=False)
    ind = pd.read_csv(PROCESSED / "indicadores.csv", dtype=str, keep_default_na=False)
    obs = pd.read_csv(PROCESSED / "observacoes.csv", dtype={"territorio_codigo": str})
    geo = json.loads((PROCESSED / "geometrias.geojson").read_text(encoding="utf-8"))

    nz = lambda s: s if s != "" else None  # noqa: E731
    linhas = [
        "-- Carga do Observatório de Vulnerabilidade Socioenergética de Salvador",
        "-- Gerado por etl/03_gerar_seed.py — NÃO editar à mão. Rode depois das migrations.",
        "begin;",
        "",
        "delete from public.observacoes;",
        "delete from public.analyses;",
        "delete from public.territories;",
        "delete from public.indicadores;",
        "delete from public.fontes;",
        "",
        "-- Fontes",
    ]
    for _, f in fontes.iterrows():
        linhas.append(
            "insert into public.fontes (codigo, instituicao, titulo, url, arquivo, data_acesso) values "
            f"({q(f.codigo)}, {q(f.instituicao)}, {q(f.titulo)}, {q(f.url)}, {q(nz(f.arquivo))}, {q(f.data_acesso)});")

    linhas += ["", "-- Indicadores"]
    for _, i in ind.iterrows():
        linhas.append(
            "insert into public.indicadores (codigo, nome, descricao, unidade, metodologia, dimensao, "
            "classificacao, formula, limitacoes) values "
            f"({q(i.codigo)}, {q(i.nome)}, {q(nz(i.descricao))}, {q(i.unidade)}, {q(nz(i.descricao))}, "
            f"{q(i.dimensao)}, {q(i.classificacao)}, {q(nz(i.formula))}, {q(nz(i.limitacoes))});")

    linhas += ["", "-- Territórios (em ordem hierárquica: estado → município → bairro → setor/UDH)"]
    ordem = {"estado": 0, "municipio": 1, "bairro": 2, "setor_censitario": 3, "udh": 3}
    terr = terr.assign(_o=terr.tipo.map(ordem)).sort_values(["_o", "codigo_ibge"])
    for _, t in terr.iterrows():
        pai = (f"(select id from public.territories where codigo_ibge = {q(t.pai)})" if t.pai else "null")
        linhas.append(
            "insert into public.territories (nome, codigo_ibge, tipo, territorio_pai_id, nome_alternativo) values "
            f"({q(t.nome)}, {q(t.codigo_ibge)}, {q(t.tipo)}, {pai}, {q(nz(t.nome_alternativo))});")

    linhas += ["", "-- Geometrias (GeoJSON)"]
    for feat in geo["features"]:
        g = json.dumps(feat["geometry"], separators=(",", ":"))
        linhas.append(f"update public.territories set geometria = {q(g)}::jsonb "
                      f"where codigo_ibge = {q(feat['properties']['codigo_ibge'])};")

    linhas += ["", "-- Observações",
               "insert into public.observacoes (territorio_id, indicador_id, fonte_id, ano, valor, observacao)",
               "select t.id, i.id, f.id, v.ano, v.valor, v.observacao",
               "from (values"]
    valores = []
    for _, o in obs.iterrows():
        valor = "null::numeric" if pd.isna(o.valor) else repr(round(float(o.valor), 6))
        observacao = None if pd.isna(o.observacao) else o.observacao
        valores.append(f"  ({q(o.territorio_codigo)}, {q(o.indicador_codigo)}, {q(o.fonte_codigo)}, "
                       f"{int(o.ano)}, {valor}, {q(observacao)})")
    linhas.append(",\n".join(valores))
    linhas += [
        ") as v(territorio, indicador, fonte, ano, valor, observacao)",
        "join public.territories t on t.codigo_ibge = v.territorio",
        "join public.indicadores i on i.codigo = v.indicador",
        "join public.fontes f on f.codigo = v.fonte;",
        "",
        "-- Análises (desafio analítico)",
    ]
    for n, a in enumerate(ANALISES, start=1):
        linhas.append("insert into public.analyses (ordem, pergunta, titulo, descricao) values "
                      f"({n}, {q(a['pergunta'])}, {q(a['titulo'])}, {q(a['descricao'])});")

    linhas += [
        "",
        "-- Conferência: a contagem precisa bater com o CSV processado",
        "do $$",
        "declare n integer;",
        "begin",
        "  select count(*) into n from public.observacoes;",
        f"  if n <> {len(obs)} then",
        f"    raise exception 'Esperadas {len(obs)} observações, carregadas %', n;",
        "  end if;",
        "end $$;",
        "",
        "commit;",
    ]
    SEED_SQL.write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(f"{SEED_SQL} gerado: {len(fontes)} fontes, {len(ind)} indicadores, {len(terr)} territórios, "
          f"{len(obs)} observações, {len(ANALISES)} análises ({SEED_SQL.stat().st_size / 1024:.0f} KB).")


if __name__ == "__main__":
    main()
