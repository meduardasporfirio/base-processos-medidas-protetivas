"""Monta as tabelas das perguntas da pesquisa da Maria Eduarda a partir da tabulação agregada.

Baixa controle/analises/tabulacao_<execucao>.json (notebook 70_tabulacao_perguntas), guarda uma
cópia em maria_eduarda/resultados/ e grava maria_eduarda/resultados/tabelas.md: por pergunta, a
situação das respostas, a frequência de cada valor e a qualidade medida na validação do LegalAnno
(acurácia no teste e no treino, concordância entre anotadoras).

Uso: cd python && uv run python scripts/tabelas_maria_eduarda.py [--execucao producao_gpt6luna_v3] [--amostra amostra_2025]
"""

import argparse
import csv
import json
import os
from pathlib import Path

import httpx
from dotenv import load_dotenv

from status_coleta import CONTROLE, ONELAKE, cabecalhos

RAIZ = Path(__file__).resolve().parents[2]
SAIDA = RAIZ / "maria_eduarda" / "resultados"
AGREGADOS = RAIZ / "docs" / "legalanno" / "03_resultados_agregados"
SITUACOES = {"respondida": "respondida", "sem_informacao": "sem informação", "nao_se_aplica": "não se aplica",
             "erro_interpretacao": "erro de interpretação"}


def perguntas_da_pesquisa() -> list[int]:
    linhas = (RAIZ / "maria_eduarda" / "perguntas.md").read_text(encoding="utf-8").splitlines()
    return [int(l.split()[0][1:]) for l in linhas if l.startswith("Q")]


def ler_csv(nome: str) -> dict[int, dict[str, str]]:
    with open(AGREGADOS / nome, encoding="utf-8") as f:
        return {int(r["q"]): r for r in csv.DictReader(f, delimiter=";")}


def num(v: int | str) -> int | None:
    return v if isinstance(v, int) else None


def pct(v: int | str, total: int) -> str:
    return f"{100 * v / total:.1f}".replace(".", ",") if isinstance(v, int) and total else "–"


def fmt(v: int | str) -> str:
    return f"{v:,}".replace(",", ".") if isinstance(v, int) else str(v)


def decimal(v: str | None) -> str:
    return v.replace(".", ",") if v and v not in ("", "n<5") else (v or "–")


def baixar(h: dict, nome: str) -> dict:
    r = httpx.get(f"{ONELAKE}/{CONTROLE}/analises/{nome}", headers=h, timeout=60)
    r.raise_for_status()
    return r.json()


def acc(v: dict | None) -> str:
    if not v:
        return "sem par"
    return f"{v['acuracia']:.3f}".replace(".", ",") + f" ({v['n_pares']} pares)"


def qualidade(n: int, teste: dict, iaa1: dict, iaa2: dict, aceite: dict, modelo: str) -> str:
    t = teste.get(n)
    a = aceite.get(modelo, {}).get(str(n), {})
    if not t and not a:
        return "Sem métrica na validação (texto livre)."
    partes = []
    if a:  # modelo em produção, nos 148 processos com gold (teste de aceite)
        partes.append(f"acurácia do modelo em produção no aceite: teste {acc(a.get('test'))}, treino {acc(a.get('train'))}")
    if t:
        partes.append(f"na validação original: teste {decimal(t['acuracia_teste_combinado'])} ({t['pares_teste_combinado']} "
                      f"pares; IC 95% {decimal(t['ic95_inf'])} a {decimal(t['ic95_sup'])}), "
                      f"treino {decimal(t['acuracia_treino_combinado'])} ({t['pares_treino_combinado']} pares)")
    alfas = [decimal(d[n]["alfa_krippendorff"]) for d in (iaa1, iaa2) if n in d and d[n]["alfa_krippendorff"]]
    if alfas:
        partes.append(f"alfa entre anotadoras {' e '.join(alfas)} (G1 e G2)")
    return "Validação: " + "; ".join(partes) + "."


def tabela_valores(p: dict, base: int) -> list[str]:
    linhas = ["| Valor | Processos | % |", "|---|---:|---:|"]
    for v in p.get("valores", []):
        marca = " ¹" if v.get("fora_das_opcoes") else ""
        linhas.append(f"| {v['valor']}{marca} | {fmt(v['processos'])} | {pct(v['processos'], base)} |")
    return linhas


def tabela_dict(titulo: str, d: dict, base: int) -> list[str]:
    linhas = [f"| {titulo} | Processos | % |", "|---|---:|---:|"]
    linhas += [f"| {k} | {fmt(v)} | {pct(v, base)} |" for k, v in d.items()]
    return linhas


def exec_modelo(dados: dict) -> str:
    e = (dados.get("execucao_instrumento_modelo") or [{}])[0]
    return f"instrumento {e.get('versao_instrumento', dados['instrumento'])}, modelo {e.get('modelo', '?')}"


def montar(dados: dict, alvo: list[int], aceite: dict, modelo: str) -> str:
    teste = ler_csv("teste_metricas_por_pergunta.csv")
    iaa1, iaa2 = ler_csv("iaa_por_pergunta_G1.csv"), ler_csv("iaa_por_pergunta_G2.csv")
    ctx = dados["contexto"]
    escopo = ctx["processos_no_escopo"]
    out = [f"# Tabelas: perguntas da pesquisa (execução `{dados['execucao']}`)", "",
           f"Gerado de `tabulacao_{dados['execucao']}.json` ({dados['fim']}); {exec_modelo(dados)}. "
           f"Amostra `{ctx['amostra']['tabela']}`: {fmt(ctx['amostra']['processos_sorteados'] or 0)} processos sorteados, "
           f"{fmt(ctx['processos_avaliados'])} já avaliados, {fmt(escopo)} no escopo (Q1 = Sim), "
           f"ajuizados de {ctx['ajuizamento']['de']} a {ctx['ajuizamento']['ate']}. "
           f"Contagens abaixo de {dados['minimo']} aparecem como \"n<{dados['minimo']}\".", "",
           "Percentuais sobre os processos com a pergunta aplicável (respondida ou sem informação). Nas perguntas "
           "de múltipla escolha um processo pode marcar várias opções, e os percentuais somam mais de 100%. "
           "¹ valor que não é opção do instrumento (texto agrupado como '(fora das opções)', ou 'Não informado' escrito pelo modelo).", ""]
    out += ["## Contexto", ""] + tabela_dict("Ano de ajuizamento", dict(sorted(ctx["por_ano"].items())),
                                              escopo) + [""]
    for n in alvo:
        p = dados["perguntas"].get(str(n))
        if not p:
            continue
        s = p["situacoes"]
        base = sum(num(s.get(k, 0)) or 0 for k in ("respondida", "sem_informacao"))
        out += [f"## Q{n}. {p['rotulo']}", "", f"*{p['secao']}; {p['tipo']}.* {qualidade(n, teste, iaa1, iaa2, aceite, modelo)}", "",
                "Situação: " + "; ".join(f"{SITUACOES[k]} {fmt(v)}" for k, v in s.items()) + "."]
        if "listas" in p:
            out.append(f"Respostas com mais de um valor numa pergunta de opção única: {fmt(p['listas'])} "
                       "(cada valor contado).")
        out.append("")
        if p.get("valores"):
            out += tabela_valores(p, base) + [""]
        if p.get("opcoes_por_processo"):
            out += tabela_dict("Opções marcadas por processo", p["opcoes_por_processo"], base) + [""]
        if d := p.get("datas"):
            out += tabela_dict("Ano do fato", d["por_ano"], base) + [""]
            out += tabela_dict("Dia da semana do fato", d["por_dia_da_semana"], base) + [""]
            out += tabela_dict("Dias do fato ao ajuizamento", d["dias_ate_o_ajuizamento"], base) + [""]
            q = d["dias_ate_o_ajuizamento_quantis"]
            out += ["Quantis dos dias até o ajuizamento: " + "; ".join(f"{k} {v:g}" for k, v in q.items()) + ".", ""]
    rotulo = {int(k): v["rotulo"] for k, v in dados["perguntas"].items()}
    out += ["## Cruzamentos", ""]
    for c in dados["cruzamentos"]:
        a, b = c["linhas"], c["colunas"]
        colunas = sorted({x["b"] for x in c["celulas"]})
        out += [f"### Q{a} ({rotulo[a]}) × Q{b} ({rotulo[b]})", "",
                "| Q" + str(a) + " \\ Q" + str(b) + " | " + " | ".join(colunas) + " |",
                "|---|" + "---:|" * len(colunas)]
        cel = {(x["a"], x["b"]): x["processos"] for x in c["celulas"]}
        for ra in sorted({x["a"] for x in c["celulas"]}):
            out.append(f"| {ra} | " + " | ".join(fmt(cel.get((ra, cb), 0)) for cb in colunas) + " |")
        out.append("")
    return "\n".join(out)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--execucao", default="producao_gpt6luna_v3")
    parser.add_argument("--amostra", default="amostra_2025")
    parser.add_argument("--modelo-aceite", default="aceite_gpt6luna_v3", help="execução do aceite com o modelo em produção")
    args = parser.parse_args()
    load_dotenv(RAIZ / ".env")
    h = cabecalhos()
    nome = f"tabulacao_{args.execucao}{'_' + args.amostra if args.amostra else ''}.json"
    dados = baixar(h, nome)
    aceite = baixar(h, "validacao_perguntas.json")
    SAIDA.mkdir(parents=True, exist_ok=True)
    (SAIDA / nome).write_text(json.dumps(dados, ensure_ascii=False, indent=1), encoding="utf-8")
    (SAIDA / "validacao_perguntas.json").write_text(json.dumps(aceite, ensure_ascii=False, indent=1), encoding="utf-8")
    (SAIDA / "tabelas.md").write_text(
        montar(dados, sorted(set(perguntas_da_pesquisa()) | {123}), aceite, args.modelo_aceite), encoding="utf-8")
    print(SAIDA / "tabelas.md", os.path.getsize(SAIDA / "tabelas.md"), "bytes")


if __name__ == "__main__":
    main()
