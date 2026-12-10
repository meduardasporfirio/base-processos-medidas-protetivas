"""Gera maria_eduarda/analise/analise_descritiva.md com os números da tabulação e os testes de estatisticas.md.

Rodar depois de analise_descritiva.R (que grava figuras e estatisticas.md):
    Rscript maria_eduarda/analise/analise_descritiva.R && python3 maria_eduarda/analise/montar_relatorio.py
"""

import json
import re
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
RES = RAIZ / "maria_eduarda" / "resultados"
ANA = RAIZ / "maria_eduarda" / "analise"

d = json.loads((RES / "tabulacao_producao_gpt6luna_v3_amostra_2025.json").read_text(encoding="utf-8"))
val_aceite = json.loads((RES / "validacao_perguntas.json").read_text(encoding="utf-8"))["aceite_gpt6luna_v3"]
P, ctx = d["perguntas"], d["contexto"]
E, AV = ctx["processos_no_escopo"], ctx["processos_avaliados"]
SORT = ctx["amostra"]["processos_sorteados"]
est = (ANA / "estatisticas.md").read_text(encoding="utf-8")


def n(x):
    return x if isinstance(x, int) else 0


def fmt(x):
    return f"{x:,}".replace(",", ".")


def pc(x, b, dec=1):
    return f"{100 * x / b:.{dec}f}".replace(".", ",") + "%"


def val(q):
    return {k["valor"]: k["processos"] for k in P[str(q)]["valores"]}


def sit(q):
    return {k: n(v) for k, v in P[str(q)]["situacoes"].items()}


def cnt(q, chave):
    return n(val(q).get(chave, 0))


def informados(q, excl=("Não informado", "(fora das opções)")):
    return sum(n(x) for k, x in val(q).items() if k not in excl)


def pi(q, chave):
    return pc(cnt(q, chave), informados(q))


def sem(q):
    s = sit(q)
    return pc(s.get("sem_informacao", 0), s.get("respondida", 0) + s.get("sem_informacao", 0))


def negros(q):
    return pc(cnt(q, "Preta") + cnt(q, "Parda"), informados(q))


def esc(q):
    inf = informados(q)
    return (pc(cnt(q, "Analfabeto") + cnt(q, "1º Grau incompleto"), inf),
            pc(cnt(q, "Superior completo") + cnt(q, "Pós-graduação"), inf))


def cruz(a, b, por_coluna=False):
    c = next(x for x in d["cruzamentos"] if x["linhas"] == a and x["colunas"] == b)
    t = {}
    for x in c["celulas"]:
        l, k = (x["b"], x["a"]) if por_coluna else (x["a"], x["b"])
        t.setdefault(l, {})[k] = n(x["processos"])
    return t


def teste(inicio):
    """Linha de resultado de estatisticas.md que começa com o texto dado (sem o marcador de lista)."""
    m = re.search(r"^- (" + re.escape(inicio) + r".*)$", est, re.M)
    assert m, inicio
    return m.group(1).rstrip(".")


def so_teste(inicio):
    """A parte estatística (depois dos dois-pontos) de uma linha de resultado."""
    return teste(inicio).split(": ", 1)[1]



# ---- interesse criminal x família (Q151 x Q154 ou Q157) --------------------------------------------
_int = {(c["criminal"], c["familia"]): c["processos"] for c in d["interesses"]["familia_q154_ou_q157"]}


def ci(c, f):
    return pc(n(_int[(c, f)]), E)


# ---- números ---------------------------------------------------------------------------------------
dt = P["5"]["datas"]
dias = dt["dias_ate_o_ajuizamento"]
tot_d = sum(n(x) for x in dias.values())
sem7 = sum(n(dias[k]) for k in ("0 (mesmo dia)", "1 a 2", "3 a 7"))
mais30 = sum(n(dias[k]) for k in ("31 a 90", "91 a 365", "mais de 365"))
dow = dt["por_dia_da_semana"]
fds = dow["sábado"] + dow["domingo"]
ev, ea = esc(41), esc(61)
idade = cruz(31, 53)
tot_adulta = sum(idade["Adulta (18–59 anos)"].values())
tot_idosa = sum(idade["Idosa (60 anos ou mais)"].values())
s82 = sit(82)
b82 = s82["respondida"] + s82["sem_informacao"]
conf82 = s82["respondida"] - cnt(82, "Não")
dec = cruz(123, 117, por_coluna=True)
varas = {"Especializada": "Especializada de Violência Doméstica e Familiar contra a Mulher", "Criminal comum": "Criminal comum",
         "Competência cumulativa": "Vara de Competência Cumulativa", "Vara única": "Vara única"}
dv = {}
for rot, ch in varas.items():
    t = dec[ch]
    dv[rot] = (t.get("Deferiu as MPUs solicitadas", 0), t.get("Deferiu parcialmente as MPUs solicitas", 0), t.get("Indeferiu o pedido", 0))
medv = cruz(134, 117, por_coluna=True)


def mv(rot, pref):
    i, p, x = dv[rot]
    return pc(sum(v_ for k, v_ in medv[varas[rot]].items() if k.startswith(pref)), i + p, 0)


b134 = sit(134)["respondida"]


def med(pref):
    return pc(sum(n(x) for k, x in val(134).items() if k.startswith(pref)), b134)


k134 = P["134"]["opcoes_por_processo"]
sit154 = sit(154)
b154 = sit154["respondida"] + sit154["sem_informacao"]
ped154 = d["mpu_familia"]["total"]["pedido"]
b157 = sit(157)["respondida"]
alg157 = b157 - cnt(157, "Não")
c154 = cruz(154, 82)


def conflito(row):
    return sum(x for k, x in row.items() if k.startswith("Sim")), sum(row.values())


vs, vt = conflito(c154["Restrição ou suspensão de visitas"])
ns, nt = conflito(c154["Não"])
teste_acc = {int(q): m["test"]["acuracia"] for q, m in val_aceite.items() if "test" in m}
nomes29 = {5, 31, 32, 34, 35, 41, 44, 45, 46, 47, 53, 54, 56, 57, 61, 62, 63, 64, 65, 73, 75, 82, 117, 123, 134, 151, 154, 156, 157}
acc = {q: a for q, a in teste_acc.items() if q in nomes29}
cem = sum(a >= 0.9995 for a in acc.values())
baixas = sorted((a, q) for q, a in acc.items() if a < 0.90)
pares_t = [m["test"]["n_pares"] for q, m in val_aceite.items() if int(q) in nomes29 and "test" in m]

txt = f"""---
title: "Análise descritiva das respostas do questionário"
subtitle: "Medidas protetivas de urgência no TJSP: amostra aleatória de 2025"
lang: pt-BR
---

Este documento reúne as estatísticas descritivas das 29 perguntas da pesquisa (e da Q123, decisão), com gráficos feitos em R (tidyverse e ggplot2) a partir da tabulação agregada. A base são {fmt(E)} processos no escopo da amostra aleatória de 2025 ({fmt(AV)} avaliados dos {fmt(SORT)} sorteados), avaliados com o `gpt-6-luna` (instrumento v3). Todas as proporções vêm com intervalo de confiança de 95% de Wilson (tabela completa em `proporcoes_ic.csv`) e os testes estão em `estatisticas.md`. O código é `analise_descritiva.R`, que se refaz com um comando quando a amostra for concluída.

Antes de ler os números, duas cautelas. Primeiro, as respostas são classificações do modelo, e a acurácia dele varia por pergunta (figura 8); os intervalos de confiança medem só o erro de amostragem, não o erro de classificação. Segundo, contagens abaixo de 5 foram suprimidas por sigilo e aparecem como "menos de 5".

# 1. Quem são a vítima e o autor

![Perfil da vítima e do autor entre os processos com a informação](figuras/fig1_perfil.png)

A vítima e o autor são, em quase todos os casos, adultos ({pi(31, 'Adulta (18–59 anos)')} e {pi(53, 'Adulta (18–59 anos)')}). Idosas são {pi(31, 'Idosa (60 anos ou mais)')} das vítimas e idosos {pi(53, 'Idosa (60 anos ou mais)')} dos autores; as crianças e adolescentes são vítimas em {pc(cnt(31, 'Criança (0–11 anos)') + cnt(31, 'Adolescente (12–17 anos)'), informados(31))} dos processos. Em raça/cor, a distribuição é parecida nos dois papéis: entre os com informação, {negros(34)} das vítimas e {negros(56)} dos autores são negros (pretos ou pardos). A diferença aparece na escolaridade: {ea[0]} dos autores não passaram do fundamental incompleto, contra {ev[0]} das vítimas, e só {ea[1]} dos autores têm ensino superior completo, contra {ev[1]} das vítimas.

![Informação ausente nos autos, por variável](figuras/fig2_informacao_ausente.png)

A leitura dos perfis depende de quanto falta. A moradia do autor não consta em {sem(57)} dos processos, e a da vítima, em {sem(35)}; a escolaridade falta em {sem(41)} (vítimas) e {sem(61)} (autores); raça/cor do autor, em {sem(56)}. Deficiência da vítima ({sem(47)}) e dificuldade financeira do autor ({sem(65)}) faltam em cerca de 30% cada. Como a informação ausente não é aleatória (o pedido parte da narrativa da vítima), os percentuais da figura 1 valem para os processos em que o dado aparece.

Cruzando os dois papéis, há associação entre as raças da vítima e do autor ({so_teste('Raça/cor da vítima × do autor')}) e entre as faixas etárias ({so_teste('Faixa etária da vítima × do autor')}): vítimas idosas têm autores idosos com mais frequência ({pc(idade['Idosa (60 anos ou mais)'].get('Idosa (60 anos ou mais)', 0), tot_idosa, 0)}) do que vítimas adultas ({pc(idade['Adulta (18–59 anos)'].get('Idosa (60 anos ou mais)', 0), tot_adulta, 0)}). Esses V de Cramér indicam associação fraca a moderada.

# 2. Quando ocorre e quando chega ao Judiciário

![Tempo do fato ao ajuizamento e dia da semana](figuras/fig3_tempo.png)

O pedido chega depressa: {pc(n(dias['0 (mesmo dia)']), tot_d)} dos processos são ajuizados no mesmo dia do fato, {pc(n(dias['1 a 2']), tot_d)} em 1 ou 2 dias, e {pc(sem7, tot_d)} dentro de uma semana. Só {pc(mais30, tot_d)} passam de 30 dias. Quanto ao dia da semana, a distribuição não é uniforme ({so_teste('Aderência à distribuição uniforme')}): {teste('Fins de semana').replace('Fins de semana: ', 'sábado e domingo reúnem ')}.

# 3. A relação entre as partes

![Vínculo, conflito prévio e respostas "sim"](figuras/fig4_relacao.png)

O vínculo é romântico ou sexual em {pc(cnt(73, 'Romântico/sexual'), sit(73)['respondida'])} dos processos e de parentesco em {pc(cnt(73, 'Parentesco'), sit(73)['respondida'])}. Entre os {fmt(b82)} processos com filhos, {pc(conf82, b82)} têm algum conflito prévio de guarda, visita ou pensão ({pc(cnt(82, 'Não'), b82)} não têm e {pc(s82['sem_informacao'], b82)} não informam). A vítima manifesta interesse em representar criminalmente em {pc(cnt(151, 'Sim'), sit(151)['respondida'])} dos casos e há informação de ação de separação em {pc(cnt(156, 'Sim'), sit(156)['respondida'])}.

# 4. Vara e decisão

![Decisão sobre o primeiro pedido, por tipo de vara](figuras/fig5_vara_decisao.png)

A decisão varia com o tipo de vara ({so_teste('Decisão × tipo de vara')}), embora o efeito seja pequeno. As varas especializadas indeferem mais: {so_teste('Indeferimento, vara especializada contra as demais três')}. As varas únicas deferem integralmente com mais frequência: {so_teste('Deferimento integral, vara única contra as demais três')}; mas são só {sum(dv['Vara única'])} processos e o intervalo é largo.

Duas cautelas valem para essa figura. O modelo tende a classificar como "deferiu em parte" decisões que o gold considera deferimento integral (a Q123 tem acurácia de {str(round(teste_acc[123], 2)).replace('.', ',')} no teste), de modo que a barra laranja provavelmente está superestimada. E as diferenças entre varas podem refletir o tipo de caso que chega a cada uma, não o comportamento do juízo: não controlamos por comarca nem por tipo de violência.

# 5. Medidas concedidas

![Medidas concedidas e variação entre varas](figuras/fig6_medidas.png)

Nos {fmt(b134)} processos com deferimento, a proibição de contato ({med('Proibição de contato')}) e a de aproximação ({med('Proibição de aproximação')}) estão em quase todas as decisões; a proibição de frequentar lugares aparece em {med('Proibição do agressor de frequentar')} e o afastamento do lar em {med('Afastamento do agressor')}. Todas as demais medidas ficam abaixo de 6%. A moda é de três medidas por decisão ({pc(n(k134['3']), b134)}). A proibição de frequentar lugares e o afastamento do lar variam entre as varas: a primeira vai de {mv('Criminal comum', 'Proibição do agressor de frequentar')} nas criminais comuns a {mv('Especializada', 'Proibição do agressor de frequentar')} nas especializadas ({so_teste('Proibição de frequentar lugares × vara')}), e o afastamento do lar, de {mv('Criminal comum', 'Afastamento do agressor')} a {mv('Vara única', 'Afastamento do agressor')} ({so_teste('Afastamento do lar × vara')}).

# 6. Direito de família

![Pedidos e interesse em demandas de família; conflito prévio](figuras/fig7_familia.png)

Em {pc(ped154, b154)} dos processos o pedido de MPU envolve direito de família, sobretudo restrição de visitas ({pc(cnt(154, 'Restrição ou suspensão de visitas'), b154)}) e guarda dos filhos ({pc(cnt(154, 'Guarda do(s) filho(s)'), b154)}). O interesse da vítima em demandas de família fora da MPU é maior, {pc(alg157, b157)}, com divórcio ({pc(cnt(157, 'Divórcio'), b157)}) e guarda ({pc(cnt(157, 'Guarda'), b157)}) à frente. Entre os processos com filhos, quem pede restrição de visitas tem mais conflito prévio registrado: {so_teste('Conflito prévio (Q82), pedido de restrição de visitas contra sem pedido de família')}. A Q157 (interesse em demandas de família) é a pergunta menos confiável do conjunto, com acurácia de {str(round(teste_acc[157], 2)).replace('.', ',')} no teste e concordância humana de 0,22 a 0,30, e deve ser lida como indicativa.

Cruzando o interesse em processar criminalmente o autor (Q151) com o interesse em demanda de família (Q157) ou o pedido de MPU de direito de família (Q154), {ci('sim', 'sim')} dos processos têm os dois, {ci('sim', 'não')} têm interesse criminal sem registro de família e {ci('não', 'sim')} têm interesse em família sem interesse criminal registrado; em {ci('não', 'não')} não há registro de nenhum dos dois. Os {fmt(E - sum(v for (c, _), v in _int.items() if c != 'sem registro' and isinstance(v, int)))} processos restantes não têm resposta em Q151. A tabela completa, com intervalos de confiança e as variantes só com Q157 ou só com Q154, está em `interesses_criminal_familia.md`.

# 7. Qualidade da codificação

![Acurácia do gpt-6-luna contra o gold, por pergunta](figuras/fig8_qualidade_codificacao.png)

A acurácia é de 100% em {cem} das 29 perguntas do teste e abaixo de 90% em {len(baixas)}: {', '.join(f'Q{q} ({round(100 * a):d}%)' for a, q in baixas)}. Cada ponto tem de {min(pares_t)} a {max(pares_t)} pares no teste, então diferenças pequenas não são detectáveis; o treino, com mais pares, mostra o mesmo padrão. As conclusões das seções 4 e 6 que dependem de Q123 e Q157 devem ser lidas com essa margem.

# Limitações dos testes

Os testes tratam a classificação do modelo como verdade e usam as contagens suprimidas (menos de 5) como zero. Foram feitos vários testes sem correção para comparações múltiplas; os valores de p muito pequenos resistem a qualquer correção usual, mas os p entre 0,001 e 0,01 devem ser lidos como sugestivos. Um modelo multivariado, com comarca e tipo de violência, é o passo seguinte para separar o efeito da vara do perfil dos casos.
"""
(ANA / "analise_descritiva.md").write_text(txt, encoding="utf-8")
print("Relatório gerado:", fmt(E), "processos no escopo")
