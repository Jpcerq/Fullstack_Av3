"""Configuração do ETL: territórios, arquivos oficiais e data de acesso.

Todos os caminhos são relativos à pasta `etl/`.
"""
from pathlib import Path

BASE = Path(__file__).resolve().parent
RAW = BASE / "data" / "raw"
PROCESSED = BASE / "data" / "processed"
SEED_SQL = BASE.parent / "supabase" / "seed.sql"
RELATORIO_QUALIDADE = BASE.parent / "docs" / "relatorio-qualidade.md"

DATA_ACESSO = "2026-12-04"

# ---------------------------------------------------------------------------
# Territórios analisados (códigos IBGE verificados na malha de bairros do Censo 2022)
# ---------------------------------------------------------------------------
UF_BA = "29"
MUN_SALVADOR = "2927408"
BAIRROS = {
    "2927408018": {"nome": "Beiru/Tancredo Neves", "nome_ibge": "Beiru / Tancredo Neves",
                   "nome_alternativo": "Beiru"},
    "2927408117": {"nome": "Pernambués", "nome_ibge": "Pernambués", "nome_alternativo": None},
}

# UDHs do Atlas IVS (IPEA, Censo 2010) cujo nome cita os bairros. UDHs NÃO coincidem
# com bairros do IBGE: servem apenas como contexto aproximado.
UDHS_IVS = {
    11702: "Arenoso / Beiru-Tancredo Neves / Engomadeira",
    1000: "Beiru-Tancredo Neves : Condominio Arvoredo 1",
    1001: "Beiru-Tancredo Neves : Condominio Arvoredo 2",
    1042: "Caminho das Árvores / Pernambués : Estação Rodoviária / Vivendas do Iguatemi",
    1151: "Pernambués / Resgate : Centro Social Urbano de Pernambués",
    1152: "Pernambués : 1ª Cipm",
    1153: "Pernambués : Baixa do Manu / Alto da Ventosa",
    1154: "Pernambués : Horto Bela Vista",
}
UDH_BAIRRO = {  # associação nominal UDH -> bairro (aproximação documentada)
    11702: "2927408018", 1000: "2927408018", 1001: "2927408018",
    1042: "2927408117", 1151: "2927408117", 1152: "2927408117",
    1153: "2927408117", 1154: "2927408117",
}
IVS_ID_MUNICIPIO_SALVADOR = 926  # id interno da API do Atlas IVS

# ---------------------------------------------------------------------------
# Arquivos oficiais
# ---------------------------------------------------------------------------
_CENSO = "https://ftp.ibge.gov.br/Censos/Censo_Demografico_2022"
_AGR = f"{_CENSO}/Agregados_por_Setores_Censitarios"
_REN = f"{_CENSO}/Agregados_por_Setores_Censitarios_Rendimento_do_Responsavel"
_ENT = f"{_CENSO}/Agregados_por_Setores_Censitarios_Caracteristicas_urbanisticas_do_entorno_dos_domicilios"

TEMAS_CENSO = {
    # tema: (pasta bairro, pasta município, nome do arquivo sem o nível)
    "basico": "basico_BR_20260520",
    "demografia": "demografia_BR",
    "alfabetizacao": "alfabetizacao_BR",
    "domicilio1": "caracteristicas_domicilio1_BR_20261021",
    "domicilio2": "caracteristicas_domicilio2_BR_20250417",
    "cor_ou_raca": "cor_ou_raca_BR",
}

ARQUIVOS = {}
for tema, sufixo in TEMAS_CENSO.items():
    ARQUIVOS[f"bairro_{tema}"] = f"{_AGR}/Agregados_por_Bairro_csv/Agregados_por_bairros_{sufixo}.zip"
    ARQUIVOS[f"municipio_{tema}"] = f"{_AGR}/Agregados_por_Municipio_csv/Agregados_por_municipios_{sufixo}.zip"
ARQUIVOS.update({
    "setor_domicilio2": f"{_AGR}/Agregados_por_Setor_csv/Agregados_por_setores_caracteristicas_domicilio2_BR_20250417.zip",
    "bairro_renda": f"{_REN}/Agregados_por_bairros_renda_responsavel_BR_20260508_csv.zip",
    "municipio_renda": f"{_REN}/Agregados_por_municipios_renda_responsavel_BR_20260508_csv.zip",
    "setor_renda": f"{_REN}/Agregados_por_setores_renda_responsavel_BR_20260508_csv.zip",
    "bairro_entorno": f"{_ENT}/Agregados_por_Bairro_csv/Agregados_por_bairros_entorno_domic%c3%adlios_BR.zip",
    "municipio_entorno": f"{_ENT}/Agregados_por_Municipio_csv/Agregados_por_municipios_entorno_domic%c3%adlios_BR.zip",
    "setor_entorno": f"{_ENT}/Agregados_por_Setor_csv/Agregados_por_setores_entorno_domic%c3%adlios_BR.zip",
    "malha_bairros": f"{_AGR}/malha_com_atributos/bairros/gpkg/UF/BA/BA_bairros_CD2022.gpkg",
    "malha_setores": f"{_AGR}/malha_com_atributos/setores/gpkg/UF/BA/BA_setores_CD2022.gpkg",
    "dicionario_censo": f"{_AGR}/dicionario_de_dados_agregados_por_setores_censitarios_20261113.xlsx",
    "dicionario_renda": f"{_REN}/dicionario_de_dados_renda_responsavel_20260508.xlsx",
    "dicionario_entorno": f"{_ENT}/dicionarios_de_dados_entorno.zip",
    "epe_dados_brutos": "https://www.epe.gov.br/sites-pt/publicacoes-dados-abertos/dados-abertos/Documents/Dados%20brutos.xlsx",
})

IVS_API = "https://ivs.ipea.gov.br/api/api/getgrid"

SALARIO_MINIMO_2022 = 1212.00  # R$ — Lei 14.358/2022, referência de julho/2022 (data do Censo)
