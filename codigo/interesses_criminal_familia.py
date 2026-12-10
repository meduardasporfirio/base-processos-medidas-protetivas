"""Interesse em processar criminalmente (Q151) x interesse em demanda de família (Q154 ou Q157).

Lê a tabulação agregada (campo `interesses`, gerado pelo notebook 70) e grava a tabela em
maria_eduarda/resultados/interesses_criminal_familia.md, com intervalo de Wilson de 95%.
"""

import json
from math import sqrt
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
ENTRADA = RAIZ / "maria_eduarda/resultados/tabulacao_producao_gpt6luna_v3_amostra_2025.json"
SAIDA = RAIZ / "maria_eduarda/resultados/interesses_criminal_familia.md"


def wilson(k: int, n: int, z: float = 1.96) -> tuple[float, float]:
    p = k / n
    c = (p + z * z / (2 * n)) / (1 + z * z / n)
    h = z * sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / (1 + z * z / n)
    return 100 * (c - h), 100 * (c + h)


def pct(k: int | str, n: int) -> str:
    if not isinstance(k, int):
        return "menos de 5"
    lo, hi = wilson(k, n)
    return f"{k} ({100 * k / n:.1f}%; IC95% {lo:.1f} a {hi:.1f})".replace(".", ",")


def main() -> None:
    d = json.loads(ENTRADA.read_text(encoding="utf-8"))["interesses"]
    n = d["processos_no_escopo"]
    saida = [f"# Interesse em processar criminalmente e em demanda de família\n",
             f"Base: {n} processos no escopo da amostra aleatória de 2025. Criminal = Q151 (a vítima manifestou "
             "interesse em representar criminalmente). Família = Q157 (interesse em demandas de família fora da MPU) "
             "ou Q154 (solicitação de MPU envolvendo direito de família). \"Sem registro\" = sem resposta ou "
             "\"não informado\" na pergunta.\n"]
    nomes = {"familia_q154_ou_q157": "Família = Q154 ou Q157 (definição principal)",
             "familia_so_q157": "Família = só Q157", "familia_so_q154": "Família = só Q154"}
    for chave, titulo in nomes.items():
        saida += [f"\n## {titulo}\n", "| Criminal | Família | Processos |", "|---|---|---|"]
        saida += [f"| {c['criminal']} | {c['familia']} | {pct(c['processos'], n)} |" for c in d[chave]]
    SAIDA.write_text("\n".join(saida) + "\n", encoding="utf-8")
    print(SAIDA)


if __name__ == "__main__":
    main()
