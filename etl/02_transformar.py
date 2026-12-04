"""Etapa 2 do ETL: leitura, padronização, validação e cálculo dos indicadores.

Uso:  python etl/02_transformar.py
Entradas: etl/data/raw/ (gerado por 01_download.py)
Saídas:   etl/data/processed/*.csv, etl/data/processed/geometrias.geojson
          docs/relatorio-qualidade.md
"""
import json
import zipfile
from datetime import date

import geopandas as gpd
import numpy as np
import pandas as pd

from config import (BAIRROS, DATA_ACESSO, MUN_SALVADOR, PROCESSED, RAW, RELATORIO_QUALIDADE,
                    SALARIO_MINIMO_2022, UDH_BAIRRO, UDHS_IVS, UF_BA, ARQUIVOS)
from indicadores import INDICADORES

ANO_CENSO = 2022
ANO_IVS = 2010
qualidade: list[str] = []  # linhas do relatório de qualidade


def log(msg: str) -> None:
    print(msg)
    qualidade.append(msg)


# ---------------------------------------------------------------------------
# Leitura
# ---------------------------------------------------------------------------
def ler_csv_zip(nome: str) -> pd.DataFrame:
    """Lê o CSV do IBGE (latin-1, ';', vírgula decimal). 'X' = valor sigiloso -> NaN."""
    with zipfile.ZipFile(RAW / f"{nome}.zip") as z:
        arquivo = [n for n in z.namelist() if n.lower().endswith(".csv")][0]
        with z.open(arquivo) as f:
            df = pd.read_csv(f, sep=";", encoding="latin-1", dtype=str)
    df.columns = [c.strip() for c in df.columns]
    chave = df.columns[0]
    df = df.rename(columns={chave: {"setor": "CD_SETOR", "CD_setor": "CD_SETOR"}.get(chave, chave)})
    chave = df.columns[0]
    df[chave] = df[chave].str.strip()
    variaveis = [c for c in df.columns if c[:1] in ("V", "v") and c[1:].isdigit()]
    sigilo = 0
    for c in variaveis:
        col = df[c].str.strip().str.replace(",", ".", regex=False)
        sigilo += col.isin(["X", "x"]).sum()
        df[c] = pd.to_numeric(col.replace({"X": None, "x": None, ".": None, "-": None}), errors="coerce")
    df = df.rename(columns={c: c.upper() for c in variaveis})
    if "AREA_KM2" in df.columns:
        df["AREA_KM2"] = pd.to_numeric(df["AREA_KM2"].str.replace(",", "."), errors="coerce")
    log(f"- `{nome}`: {len(df):,} linhas, {len(variaveis)} variáveis, {sigilo:,} células sigilosas ('X') em todo o arquivo.")
    return df


def tabela_nivel(nivel: str, chave: str, filtro) -> pd.DataFrame:
    """Une os temas do Censo em uma tabela (uma linha por território)."""
    temas = ["basico", "demografia", "alfabetizacao", "domicilio1", "domicilio2", "cor_ou_raca",
             "renda", "entorno"]
    base = None
    for tema in temas:
        df = ler_csv_zip(f"{nivel}_{tema}")
        df = df[filtro(df[chave])]
        keep = [chave] + [c for c in df.columns if (c.startswith("V") and c[1:].isdigit()) or c == "AREA_KM2"]
        df = df[keep]
        base = df if base is None else base.merge(df, on=chave, how="left", suffixes=("", "_dup"))
    return base.set_index(chave)


# ---------------------------------------------------------------------------
# Indicadores do Censo
# ---------------------------------------------------------------------------
def pct(num, den):
    return np.where(den > 0, num / den * 100, np.nan)


def indicadores_censo(t: pd.DataFrame) -> pd.DataFrame:
    s = lambda *cols: t[list(cols)].sum(axis=1, min_count=len(cols))  # noqa: E731
    dppo = t["V00001"]
    pop_idade = t["V01006"]
    i014 = s("V01031", "V01032", "V01033")
    i1559 = s("V01034", "V01035", "V01036", "V01037", "V01038", "V01039")
    i60 = s("V01040", "V01041")
    cor_total = s("V01317", "V01318", "V01319", "V01320", "V01321")
    ent = t["V05000"]
    out = pd.DataFrame(index=t.index)
    out["populacao"] = t["V0001"]
    out["domicilios_ocupados"] = t["V0007"]
    out["media_moradores"] = t["V0005"]
    out["area_km2"] = t["AREA_KM2"]
    out["densidade"] = t["V0001"] / t["AREA_KM2"]
    out["pct_0_14"] = pct(i014, pop_idade)
    out["pct_15_59"] = pct(i1559, pop_idade)
    out["pct_60_mais"] = pct(i60, pop_idade)
    out["razao_dependencia"] = pct(i014 + i60, i1559)
    out["taxa_alfabetizacao"] = pct(t["V00900"], t["V00900"] + t["V00901"])
    out["pct_pretos_pardos"] = pct(t["V01318"] + t["V01320"], cor_total)
    out["renda_media_responsavel"] = t["V06004"]
    out["renda_mediana_responsavel"] = t["V06006"]
    out["renda_mediana_sm"] = t["V06006"] / SALARIO_MINIMO_2022
    out["razao_media_mediana"] = t["V06004"] / t["V06006"]
    out["pct_agua_rede"] = pct(t["V00111"], dppo)
    out["pct_esgoto_adequado"] = pct(t["V00309"] + t["V00310"], dppo)
    out["pct_lixo_coletado"] = pct(t["V00397"] + t["V00398"], dppo)
    out["pct_sem_banheiro"] = pct(t["V00495"], dppo)
    out["pct_apartamento"] = pct(t["V00049"], dppo)
    out["pct_estrutura_degradada"] = pct(t["V00052"], dppo)
    out["pct_iluminacao_publica"] = pct(t["V05012"], ent)
    out["pct_via_pavimentada"] = pct(t["V05006"], ent)
    out["pct_calcada"] = pct(t["V05021"], ent)
    out["pct_bueiro"] = pct(t["V05009"], ent)
    out["pct_arborizacao"] = pct(t["V05031"] + t["V05032"] + t["V05033"], ent)
    return out


def validar_censo(t: pd.DataFrame, rotulo: str) -> None:
    """Checagens de consistência entre arquivos do Censo.

    O IBGE aplica procedimentos de controle de divulgação nos agregados, por isso somas de
    categorias podem diferir levemente dos totais. Reportamos a maior diferença relativa.
    """
    def checar(descricao, soma, total):
        valido = total > 0
        rel = ((soma - total).abs() / total)[valido]
        log(f"- [{rotulo}] {descricao}: maior diferença relativa {rel.max() * 100:.2f}% "
            f"(mediana {rel.median() * 100:.2f}%; {(rel <= 0.01).sum()} de {valido.sum()} territórios até 1%).")

    checar("Σ formas de abastecimento de água (V00111–V00118) vs DPPO (V00001)",
           t[[f"V0011{i}" for i in range(1, 9)]].sum(axis=1), t["V00001"])
    checar("com + sem banheiro exclusivo (V00494+V00495) vs DPPO",
           t["V00494"] + t["V00495"], t["V00001"])
    checar("Σ faixas etárias (V01031–V01041) vs moradores (V01006)",
           t[[f"V010{i}" for i in range(31, 42)]].sum(axis=1), t["V01006"])
    log(f"- [{rotulo}] moradores em DPPO (V01006) ≤ população total (V0001): "
        f"{(t['V01006'] <= t['V0001']).sum()} de {t['V0001'].notna().sum()} conferem.")
    faltantes = t.isna().any(axis=1).sum()
    log(f"- [{rotulo}] territórios com alguma variável ausente: {faltantes} de {len(t)}.")


# ---------------------------------------------------------------------------
# IEVS exploratório (bairros de Salvador)
# ---------------------------------------------------------------------------
def minmax(serie: pd.Series) -> pd.Series:
    return (serie - serie.min()) / (serie.max() - serie.min())


def calcular_ievs(ind: pd.DataFrame) -> tuple[pd.DataFrame, pd.DataFrame]:
    base = ind[ind["populacao"] >= 500].copy()  # evita bairros quase sem moradores
    v = pd.DataFrame(index=base.index)
    v["renda"] = 1 - minmax(np.log(base["renda_media_responsavel"]))  # log reduz o peso dos bairros mais ricos
    v["sem_esgoto"] = minmax(100 - base["pct_esgoto_adequado"])
    v["sem_banheiro"] = minmax(base["pct_sem_banheiro"])
    v["adensamento"] = minmax(base["media_moradores"])
    v["sem_iluminacao"] = minmax(100 - base["pct_iluminacao_publica"])
    v["sem_pavimento"] = minmax(100 - base["pct_via_pavimentada"])
    v["sem_arvores"] = minmax(100 - base["pct_arborizacao"])
    v = v.dropna()
    dims = pd.DataFrame(index=v.index)
    dims["ievs_renda"] = v["renda"]
    dims["ievs_habitacao"] = v[["sem_esgoto", "sem_banheiro", "adensamento"]].mean(axis=1)
    dims["ievs_urbano"] = v[["sem_iluminacao", "sem_pavimento", "sem_arvores"]].mean(axis=1)

    cenarios = {
        "Base (pesos iguais 1/3)": (1 / 3, 1 / 3, 1 / 3),
        "Renda 50%": (0.5, 0.25, 0.25),
        "Habitação 50%": (0.25, 0.5, 0.25),
        "Entorno 50%": (0.25, 0.25, 0.5),
        "Sem entorno (renda e habitação)": (0.5, 0.5, 0.0),
    }
    sens = []
    for nome, (pr, ph, pu) in cenarios.items():
        valor = dims["ievs_renda"] * pr + dims["ievs_habitacao"] * ph + dims["ievs_urbano"] * pu
        rank = valor.rank(ascending=False, method="min")
        if nome.startswith("Base"):
            dims["ievs"] = valor
            dims["ievs_posicao"] = rank
        for cod in BAIRROS:
            sens.append({"cenario": nome, "codigo_ibge": cod, "bairro": BAIRROS[cod]["nome"],
                         "ievs": round(valor[cod], 4), "posicao": int(rank[cod]), "total_bairros": len(valor)})
    # Normalização alternativa: posição percentual (rank) em vez de min–máx
    alt = v.rank(pct=True)
    alt_val = (alt["renda"] + alt[["sem_esgoto", "sem_banheiro", "adensamento"]].mean(axis=1)
               + alt[["sem_iluminacao", "sem_pavimento", "sem_arvores"]].mean(axis=1)) / 3
    alt_rank = alt_val.rank(ascending=False, method="min")
    for cod in BAIRROS:
        sens.append({"cenario": "Normalização por percentil (pesos iguais)", "codigo_ibge": cod,
                     "bairro": BAIRROS[cod]["nome"], "ievs": round(alt_val[cod], 4),
                     "posicao": int(alt_rank[cod]), "total_bairros": len(alt_val)})
    log(f"- IEVS calculado para {len(dims)} bairros de Salvador (população ≥ 500 e sem dados ausentes).")
    return dims, pd.DataFrame(sens)


# ---------------------------------------------------------------------------
# EPE
# ---------------------------------------------------------------------------
def indicadores_epe() -> pd.DataFrame:
    df = pd.read_excel(RAW / "epe_dados_brutos.xlsx")
    log(f"- `epe_dados_brutos.xlsx`: {len(df):,} linhas, período {df['Data'].min()}–{df['Data'].max()}.")
    ba = df[(df["UF"] == "BA") & (df["Setor Econômico - N1"] == "Residencial")].copy()
    log(f"- EPE Bahia residencial: {len(ba):,} linhas; tipos de consumidor: {sorted(ba['TipoConsumidor'].unique())}.")
    ba["ano"] = ba["Data"] // 10000
    ba["mes"] = (ba["Data"] // 100) % 100
    meses = ba.groupby("ano")["mes"].nunique()
    completos = meses[meses == 12].index
    incompletos = meses[meses < 12]
    if len(incompletos):
        log(f"- EPE: anos incompletos descartados: {dict(incompletos)}.")
    ba = ba[ba["ano"].isin(completos)]
    br = ba["Setor Econômico - N2"] == "Baixa Renda"
    dez = ba["mes"] == 12
    bt = ba["Tipo Tensão - N1"] == "B - Baixa Tensão"
    ate100 = ba["Faixa de Consumo N2"].isin(["0-30 kWh", "31-100 kWh"])
    g = lambda m, col: ba[m].groupby("ano")[col].sum()  # noqa: E731
    out = pd.DataFrame(index=sorted(completos))
    tudo = pd.Series(True, index=ba.index)
    out["epe_consumo_residencial"] = g(tudo, "Consumo")
    out["epe_consumidores_residenciais"] = g(dez, "Consumidores")
    out["epe_consumo_medio"] = g(tudo, "Consumo") * 1000 / g(tudo, "Consumidores")
    out["epe_pct_baixa_renda"] = g(dez & br, "Consumidores") / g(dez, "Consumidores") * 100
    out["epe_consumo_medio_baixa_renda"] = g(br, "Consumo") * 1000 / g(br, "Consumidores")
    out["epe_pct_ate_100kwh"] = g(dez & bt & ate100, "Consumidores") / g(dez & bt, "Consumidores") * 100
    if out.isna().any().any():
        log("- EPE: há anos com indicadores ausentes.")
    return out


# ---------------------------------------------------------------------------
# IPEA (IVS)
# ---------------------------------------------------------------------------
def indicadores_ivs() -> pd.DataFrame:
    dados = json.loads((RAW / "ipea_ivs.json").read_text(encoding="utf-8"))
    colunas = {"z_1_14": "ivs", "z_2_14": "ivs_infraestrutura", "z_3_14": "ivs_capital_humano",
               "z_4_14": "ivs_renda_trabalho"}
    linhas = []
    for linha in dados["data"]:
        nome = linha["espacialidade"]
        territorio = "municipio" if nome.startswith("Salvador (BA)") else nome.split(" (Salvador")[0]
        reg = {"territorio": territorio}
        for col, cod in colunas.items():
            val = linha.get(col)
            reg[cod] = float(val.replace(",", ".")) if val not in (None, "", "-") else np.nan
        linhas.append(reg)
    df = pd.DataFrame(linhas)
    log(f"- IPEA IVS: {len(df)} territórios retornados pela API (Salvador + {len(df) - 1} UDHs), ano {ANO_IVS}.")
    return df


# ---------------------------------------------------------------------------
# Setores censitários e geometrias
# ---------------------------------------------------------------------------
def setores_e_geometrias():
    setores = gpd.read_file(RAW / "malha_setores.gpkg",
                            where=f"CD_MUN = '{MUN_SALVADOR}'")
    setores["CD_SETOR"] = setores["CD_SETOR"].astype(str)
    log(f"- Malha de setores: {len(setores)} setores em Salvador.")
    em_fcu = setores["CD_FCU"].fillna(".").astype(str) != "."
    fcu = (setores.assign(pop_fcu=np.where(em_fcu, setores["v0001"], 0))
           .groupby("CD_BAIRRO")[["pop_fcu", "v0001"]].sum())
    pct_fcu = fcu["pop_fcu"] / fcu["v0001"] * 100
    pct_fcu_mun = setores.loc[em_fcu, "v0001"].sum() / setores["v0001"].sum() * 100

    alvo = setores[setores["CD_BAIRRO"].astype(str).isin(BAIRROS)].copy()
    log(f"- Setores dos dois bairros: {len(alvo)} "
        f"({', '.join(f'{BAIRROS[c]['nome']}: {n}' for c, n in alvo['CD_BAIRRO'].value_counts().items())}).")
    codigos = set(alvo["CD_SETOR"])
    renda = ler_csv_zip("setor_renda").set_index("CD_SETOR")
    dom2 = ler_csv_zip("setor_domicilio2").set_index("CD_SETOR")
    ent = ler_csv_zip("setor_entorno").set_index("CD_SETOR")
    renda, dom2, ent = (x[x.index.isin(codigos)] for x in (renda, dom2, ent))
    # Os agregados por setor de "domicílio 2" não trazem o total de DPPO (V00001 está na parte 1).
    # Usa-se o maior entre dois totais de categorias exaustivas (água e banheiro), e percentuais
    # acima de 100 por efeito do controle de divulgação são limitados a 100.
    dppo = pd.concat([dom2[[f"V0011{i}" for i in range(1, 9)]].sum(axis=1, min_count=1),
                      dom2["V00494"] + dom2["V00495"]], axis=1).max(axis=1)
    ind = pd.DataFrame(index=alvo["CD_SETOR"])
    ind["populacao"] = alvo.set_index("CD_SETOR")["v0001"]
    ind["densidade"] = ind["populacao"] / alvo.set_index("CD_SETOR")["AREA_KM2"]
    ind["renda_media_responsavel"] = renda["V06004"]
    ind["renda_mediana_responsavel"] = renda["V06006"]
    ind["pct_esgoto_adequado"] = pd.Series(pct(dom2["V00309"] + dom2["V00310"], dppo), index=dom2.index)
    ind["pct_sem_banheiro"] = pd.Series(pct(dom2["V00495"], dppo), index=dom2.index)
    ind["pct_iluminacao_publica"] = pd.Series(pct(ent["V05012"], ent["V05000"]), index=ent.index)
    ind["pct_via_pavimentada"] = pd.Series(pct(ent["V05006"], ent["V05000"]), index=ent.index)
    ind["pct_arborizacao"] = pd.Series(pct(ent["V05031"] + ent["V05032"] + ent["V05033"], ent["V05000"]), index=ent.index)
    acima = (ind.filter(like="pct_") > 100).sum().sum()
    ind[ind.filter(like="pct_").columns] = ind.filter(like="pct_").clip(upper=100)
    log(f"- Setores: {acima} percentuais acima de 100% (controle de divulgação) limitados a 100%.")
    ausentes = ind.isna().sum()
    log("- Setores — valores ausentes/sigilosos por indicador: "
        + ", ".join(f"{k}: {v}" for k, v in ausentes.items()) + ".")

    # Geometrias simplificadas (≈ 3 m) para o mapa
    bairros_geo = gpd.read_file(RAW / "malha_bairros.gpkg", where=f"CD_MUN = '{MUN_SALVADOR}'")
    bairros_geo = bairros_geo[bairros_geo["CD_BAIRRO"].astype(str).isin(BAIRROS)]
    geos = {}
    for _, r in bairros_geo.iterrows():
        geos[str(r["CD_BAIRRO"])] = r.geometry.simplify(0.00003, preserve_topology=True)
    alvo_fcu = {}
    for _, r in alvo.iterrows():
        geos[r["CD_SETOR"]] = r.geometry.simplify(0.00003, preserve_topology=True)
        alvo_fcu[r["CD_SETOR"]] = r["NM_FCU"] if isinstance(r["NM_FCU"], str) else None
    return alvo, ind, pct_fcu, pct_fcu_mun, geos, alvo_fcu


def geojson_arredondado(geom) -> dict:
    def r(c):
        if isinstance(c, (list, tuple)) and c and isinstance(c[0], (int, float)):
            return [round(c[0], 6), round(c[1], 6)]
        return [r(x) for x in c]
    g = geom.__geo_interface__
    return {"type": g["type"], "coordinates": r(g["coordinates"])}


# ---------------------------------------------------------------------------
# Principal
# ---------------------------------------------------------------------------
def main() -> None:
    PROCESSED.mkdir(parents=True, exist_ok=True)
    log("## Leitura dos arquivos\n")

    bairros = tabela_nivel("bairro", "CD_BAIRRO", lambda c: c.str.startswith(MUN_SALVADOR))
    municipio = tabela_nivel("municipio", "CD_MUN", lambda c: c == MUN_SALVADOR)

    log("\n## Validação de códigos e consistência\n")
    faltando = [c for c in BAIRROS if c not in bairros.index]
    if faltando:
        raise SystemExit(f"Códigos de bairro não encontrados no Censo: {faltando}")
    log(f"- Códigos IBGE dos bairros encontrados nos arquivos: {', '.join(BAIRROS)} ✔")
    log(f"- Bairros de Salvador nos agregados: {len(bairros)}.")
    validar_censo(bairros.loc[list(BAIRROS)], "bairros-alvo")
    validar_censo(bairros, "todos os bairros de Salvador")
    validar_censo(municipio, "município de Salvador")
    soma_pop = bairros["V0001"].sum()
    log(f"- Σ população dos bairros de Salvador = {soma_pop:,.0f}; população do município = "
        f"{municipio['V0001'].iloc[0]:,.0f} (diferença {soma_pop - municipio['V0001'].iloc[0]:,.0f}).")

    log("\n## Indicadores calculados\n")
    ind_bairros = indicadores_censo(bairros)
    ind_mun = indicadores_censo(municipio)
    ievs, sens = calcular_ievs(ind_bairros)
    epe = indicadores_epe()
    ivs = indicadores_ivs()
    alvo_setores, ind_setores, pct_fcu, pct_fcu_mun, geos, setor_fcu = setores_e_geometrias()

    # ---------------- territórios
    terr = [
        dict(codigo_ibge=UF_BA, nome="Bahia", tipo="estado", pai=None, nome_alternativo=None),
        dict(codigo_ibge=MUN_SALVADOR, nome="Salvador", tipo="municipio", pai=UF_BA, nome_alternativo=None),
    ]
    for cod, b in BAIRROS.items():
        terr.append(dict(codigo_ibge=cod, nome=b["nome"], tipo="bairro", pai=MUN_SALVADOR,
                         nome_alternativo=b["nome_alternativo"] or (b["nome_ibge"] if b["nome_ibge"] != b["nome"] else None)))
    for _, r in alvo_setores.sort_values("CD_SETOR").iterrows():
        terr.append(dict(codigo_ibge=r["CD_SETOR"], nome=f"Setor {r['CD_SETOR']}", tipo="setor_censitario",
                         pai=str(r["CD_BAIRRO"]), nome_alternativo=setor_fcu[r["CD_SETOR"]]))
    udh_codigo = {}
    for id_udh, nome in UDHS_IVS.items():
        cod = f"UDH-{id_udh}"
        udh_codigo[nome] = cod
        terr.append(dict(codigo_ibge=cod, nome=nome, tipo="udh", pai=UDH_BAIRRO[id_udh], nome_alternativo=None))
    territorios = pd.DataFrame(terr)

    # ---------------- fontes
    def url(chave):
        return ARQUIVOS[chave]
    fontes = pd.DataFrame([
        dict(codigo="ibge_basico", instituicao="IBGE", titulo="Censo 2022 — Agregados por bairro/setor: Básico",
             url=url("bairro_basico"), arquivo="Agregados_por_bairros_basico_BR_20260520.zip; malha_com_atributos (AREA_KM2)"),
        dict(codigo="ibge_demografia", instituicao="IBGE", titulo="Censo 2022 — Agregados: Demografia (sexo e idade)",
             url=url("bairro_demografia"), arquivo="Agregados_por_bairros_demografia_BR.zip"),
        dict(codigo="ibge_alfabetizacao", instituicao="IBGE", titulo="Censo 2022 — Agregados: Alfabetização",
             url=url("bairro_alfabetizacao"), arquivo="Agregados_por_bairros_alfabetizacao_BR.zip"),
        dict(codigo="ibge_cor_raca", instituicao="IBGE", titulo="Censo 2022 — Agregados: Cor ou raça",
             url=url("bairro_cor_ou_raca"), arquivo="Agregados_por_bairros_cor_ou_raca_BR.zip"),
        dict(codigo="ibge_domicilio", instituicao="IBGE", titulo="Censo 2022 — Agregados: Características dos domicílios (partes 1 e 2)",
             url=url("bairro_domicilio2"), arquivo="Agregados_por_*_caracteristicas_domicilio1/2_BR.zip"),
        dict(codigo="ibge_renda", instituicao="IBGE", titulo="Censo 2022 — Agregados: Rendimento do responsável",
             url=url("bairro_renda"), arquivo="Agregados_por_*_renda_responsavel_BR_20260508_csv.zip"),
        dict(codigo="ibge_entorno", instituicao="IBGE", titulo="Censo 2022 — Agregados: Características urbanísticas do entorno dos domicílios",
             url=url("bairro_entorno"), arquivo="Agregados_por_*_entorno_domicílios_BR.zip"),
        dict(codigo="ibge_malha", instituicao="IBGE", titulo="Censo 2022 — Malha de setores censitários (favelas e comunidades urbanas)",
             url=url("malha_setores"), arquivo="BA_setores_CD2022.gpkg"),
        dict(codigo="epe_anuario", instituicao="EPE", titulo="Anuário Estatístico de Energia Elétrica — Dados brutos (consumo e consumidores por UF e classe)",
             url=url("epe_dados_brutos"), arquivo="Dados brutos.xlsx"),
        dict(codigo="ipea_ivs", instituicao="IPEA", titulo="Atlas da Vulnerabilidade Social — IVS por município e UDH (Censo 2010)",
             url="https://ivs.ipea.gov.br/#/consulta-tabela", arquivo="API getgrid (ipea_ivs.json)"),
    ])
    fontes["data_acesso"] = DATA_ACESSO
    fonte_de = {
        "populacao": "ibge_basico", "domicilios_ocupados": "ibge_basico", "media_moradores": "ibge_basico",
        "area_km2": "ibge_basico", "densidade": "ibge_basico", "pct_0_14": "ibge_demografia",
        "pct_15_59": "ibge_demografia", "pct_60_mais": "ibge_demografia", "razao_dependencia": "ibge_demografia",
        "taxa_alfabetizacao": "ibge_alfabetizacao", "pct_pretos_pardos": "ibge_cor_raca", "pct_pop_fcu": "ibge_malha",
        "renda_media_responsavel": "ibge_renda", "renda_mediana_responsavel": "ibge_renda",
        "renda_mediana_sm": "ibge_renda", "razao_media_mediana": "ibge_renda",
        "pct_agua_rede": "ibge_domicilio", "pct_esgoto_adequado": "ibge_domicilio", "pct_lixo_coletado": "ibge_domicilio",
        "pct_sem_banheiro": "ibge_domicilio", "pct_apartamento": "ibge_domicilio", "pct_estrutura_degradada": "ibge_domicilio",
        "pct_iluminacao_publica": "ibge_entorno", "pct_via_pavimentada": "ibge_entorno", "pct_calcada": "ibge_entorno",
        "pct_bueiro": "ibge_entorno", "pct_arborizacao": "ibge_entorno",
    }
    for cod in ["ievs", "ievs_renda", "ievs_habitacao", "ievs_urbano", "ievs_posicao"]:
        fonte_de[cod] = "ibge_renda"  # fonte principal; derivado de vários arquivos IBGE
    for cod in epe.columns:
        fonte_de[cod] = "epe_anuario"
    for cod in ["ivs", "ivs_infraestrutura", "ivs_capital_humano", "ivs_renda_trabalho"]:
        fonte_de[cod] = "ipea_ivs"

    # ---------------- observações
    obs = []

    def add(territorio, indicador, ano, valor, observacao=None):
        if valor is None or (isinstance(valor, float) and np.isnan(valor)):
            obs.append((territorio, indicador, fonte_de[indicador], ano, None,
                        observacao or "valor ausente ou sigiloso na fonte"))
        else:
            obs.append((territorio, indicador, fonte_de[indicador], ano, float(valor), observacao))

    for cod in list(BAIRROS):
        for col in ind_bairros.columns:
            add(cod, col, ANO_CENSO, ind_bairros.at[cod, col])
        add(cod, "pct_pop_fcu", ANO_CENSO, pct_fcu.get(cod, 0.0))
        for col in ievs.columns:
            add(cod, col, ANO_CENSO, ievs.at[cod, col],
                f"entre {len(ievs)} bairros de Salvador" if col == "ievs_posicao" else None)
    for col in ind_mun.columns:
        add(MUN_SALVADOR, col, ANO_CENSO, ind_mun.at[MUN_SALVADOR, col])
    add(MUN_SALVADOR, "pct_pop_fcu", ANO_CENSO, pct_fcu_mun)
    for setor in ind_setores.index:
        for col in ind_setores.columns:
            add(setor, col, ANO_CENSO, ind_setores.at[setor, col])
    for ano in epe.index:
        for col in epe.columns:
            add(UF_BA, col, int(ano), epe.at[ano, col])
    for _, r in ivs.iterrows():
        terr_cod = MUN_SALVADOR if r["territorio"] == "municipio" else udh_codigo.get(r["territorio"])
        if terr_cod is None:
            log(f"- [aviso] UDH sem correspondência na configuração: {r['territorio']}")
            continue
        for cod in ["ivs", "ivs_infraestrutura", "ivs_capital_humano", "ivs_renda_trabalho"]:
            add(terr_cod, cod, ANO_IVS, r[cod])
    observacoes = pd.DataFrame(obs, columns=["territorio_codigo", "indicador_codigo", "fonte_codigo", "ano",
                                             "valor", "observacao"])
    dup = observacoes.duplicated(["territorio_codigo", "indicador_codigo", "fonte_codigo", "ano"]).sum()
    log(f"\n## Saídas\n\n- Observações geradas: {len(observacoes):,} (duplicadas: {dup}); "
        f"nulas: {observacoes['valor'].isna().sum()}.")
    # Faixas plausíveis
    pcts = observacoes[observacoes["indicador_codigo"].str.startswith(("pct_", "taxa_", "epe_pct"))]
    fora = pcts[(pcts["valor"] < 0) | (pcts["valor"] > 100)]
    log(f"- Percentuais fora de 0–100: {len(fora)}.")

    indicadores = pd.DataFrame(INDICADORES)
    sem_def = set(observacoes["indicador_codigo"]) - set(indicadores["codigo"])
    if sem_def:
        raise SystemExit(f"Indicadores sem definição: {sem_def}")

    # ---------------- gravação
    territorios.to_csv(PROCESSED / "territorios.csv", index=False)
    fontes.to_csv(PROCESSED / "fontes.csv", index=False)
    indicadores.to_csv(PROCESSED / "indicadores.csv", index=False)
    observacoes.to_csv(PROCESSED / "observacoes.csv", index=False)
    sens.to_csv(PROCESSED / "ievs_sensibilidade.csv", index=False)
    ievs_todos = ievs.join(bairros_nomes()).sort_values("ievs", ascending=False)
    ievs_todos.round(4).to_csv(PROCESSED / "ievs_bairros_salvador.csv")
    geo = {"type": "FeatureCollection", "features": [
        {"type": "Feature", "properties": {"codigo_ibge": k}, "geometry": geojson_arredondado(g)}
        for k, g in geos.items()]}
    (PROCESSED / "geometrias.geojson").write_text(json.dumps(geo, separators=(",", ":")), encoding="utf-8")
    log(f"- Geometrias: {len(geos)} polígonos (2 bairros + setores), simplificados com tolerância de ~3 m.")
    escrever_relatorio()


def bairros_nomes() -> pd.Series:
    df = ler_csv_zip("bairro_basico")
    df = df[df["CD_BAIRRO"].str.startswith(MUN_SALVADOR)]
    return df.set_index("CD_BAIRRO")["NM_BAIRRO"].rename("bairro")


def escrever_relatorio() -> None:
    cabecalho = [
        "# Relatório de qualidade dos dados (ETL)",
        "",
        f"Gerado automaticamente por `etl/02_transformar.py` em {date.today().isoformat()}.",
        "",
        "Tratamentos aplicados:",
        "",
        "- CSVs do IBGE lidos com codificação latin-1, separador `;` e vírgula decimal.",
        "- Células com `X` (sigilo estatístico) e `.` convertidas para nulo; observações nulas são",
        "  gravadas com o campo `observacao` explicando a ausência (não são substituídas por zero).",
        "- Chaves de setor padronizadas (`setor`, `CD_setor` → `CD_SETOR`).",
        "- Dados da EPE: apenas anos com 12 meses; consumidores medidos em dezembro.",
        "- Dados estaduais (EPE) gravados somente no território **Bahia**; nunca replicados nos bairros.",
        "- IVS (IPEA) gravado no município e nas UDHs, nunca como valor de bairro.",
        "",
    ]
    RELATORIO_QUALIDADE.write_text("\n".join(cabecalho + qualidade) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
