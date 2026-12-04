"""Etapa 1 do ETL: download reproduzível dos arquivos oficiais (IBGE, EPE e IPEA).

Uso:  python etl/01_download.py
Os arquivos vão para etl/data/raw/ (fora do Git). Arquivos já baixados são reaproveitados.
"""
import json
import sys
import urllib.request
from urllib.parse import unquote

from config import ARQUIVOS, IVS_API, IVS_ID_MUNICIPIO_SALVADOR, RAW, UDHS_IVS

HEADERS = {"User-Agent": "observatorio-socioenergetico-etl/1.0"}


def baixar(nome: str, url: str) -> None:
    extensao = unquote(url).rsplit(".", 1)[-1]
    destino = RAW / f"{nome}.{extensao}"
    if destino.exists() and destino.stat().st_size > 0:
        print(f"  [cache] {destino.name}")
        return
    print(f"  [baixando] {destino.name} <- {unquote(url)}")
    req = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(req, timeout=600) as resp, open(destino, "wb") as f:
        while bloco := resp.read(1 << 20):
            f.write(bloco)


def baixar_ivs() -> None:
    """Consulta a API pública do Atlas IVS (mesma chamada feita pela tela 'Tabela' do site)."""
    destino = RAW / "ipea_ivs.json"
    if destino.exists():
        print(f"  [cache] {destino.name}")
        return
    niveis = ["pais", "regiao", "estado", "municipio", "rm", "udh", "outros_territorios"]
    itens = {"municipio": [IVS_ID_MUNICIPIO_SALVADOR], "udh": list(UDHS_IVS)}
    corpo = {
        "indicadores": {"variaveis": [], "indices": [], "subtemas": [], "allSelected": False},
        "pagination": {"current_page": 1, "last_page": 0, "per_page": 50, "total": 0, "from": 0, "to": 0},
        "ordenation": {"default": "asc"},
        "territorios": [
            {"sigla": n, "selectedAll": False, "delete": False, "itens": itens.get(n, [-1])} for n in niveis
        ],
        "desagregacao": [],
        "ano": [],
        "multiselectTerritorio": {n: {"sigla": n, "selected": []} for n in niveis},
        "exportacao": False,
    }
    print(f"  [baixando] {destino.name} <- {IVS_API}")
    req = urllib.request.Request(
        IVS_API, data=json.dumps(corpo).encode(), method="POST",
        headers={**HEADERS, "Content-Type": "application/json"},
    )
    with urllib.request.urlopen(req, timeout=120) as resp:
        dados = json.load(resp)
    destino.write_text(json.dumps(dados, ensure_ascii=False, indent=1), encoding="utf-8")


def main() -> int:
    RAW.mkdir(parents=True, exist_ok=True)
    falhas = []
    for nome, url in ARQUIVOS.items():
        try:
            baixar(nome, url)
        except Exception as erro:  # noqa: BLE001
            falhas.append((nome, erro))
            print(f"  [ERRO] {nome}: {erro}")
    try:
        baixar_ivs()
    except Exception as erro:  # noqa: BLE001
        falhas.append(("ipea_ivs", erro))
        print(f"  [ERRO] ipea_ivs: {erro}")
    if falhas:
        print(f"\n{len(falhas)} arquivo(s) falharam.")
        return 1
    print("\nDownload concluído.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
