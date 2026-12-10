# Cobertura e perdas

## Corpus

| Indicador | G1 | G2 |
|---|---|---|
| Processos no corpus | 200 | 200 |
| Treino | 160 | 160 |
| Teste | 40 | 40 |
| Tamanho do texto extraído: mediana (caracteres) | 81.465 | 81.465 |
| Tamanho do texto: percentil 90 | 172.011 | 172.011 |
| Tamanho do texto: percentil 99 | 335.472 | 335.472 |
| Tamanho do texto: máximo | 718.482 | 718.482 |
| Processos sem texto extraído | 0 | 0 |

Distribuição por ano de ajuizamento (extraído da numeração única; idêntica nos dois projetos):

| Ano | Processos |
|---|---|
| 2015 | 8 |
| 2016 | 8 |
| 2017 | 2 |
| 2018 | 10 |
| 2019 | 14 |
| 2020 | 15 |
| 2021 | 17 |
| 2022 | 22 |
| 2023 | 23 |
| 2024 | 33 |
| 2025 | 34 |
| 2026 | 14 |

Comarcas (unidades de origem) distintas: 116. Todos os processos são do Tribunal de Justiça de São Paulo (código de tribunal 26 na numeração única).

## Codificação humana

| Indicador | G1 | G2 |
|---|---|---|
| Atribuições de anotação concluídas (excluída a prática) | 150 | 150 |
| Atribuições de prática | 0 | 1 |
| Processos com 2 ou mais anotações concluídas | 75 | 75 |
| Anotadoras distintas com atribuições concluídas | 4 | 3 |
| Respostas registradas nas atribuições concluídas | 16.543 | 15.559 |
| Adjudicações registradas (pergunta por processo) | 625 | 496 |
| Processos com alguma adjudicação | 71 | 53 |

Processos anotados no G1 por divisão: {'test': 20, 'train': 55}. No G2: {'test': 12, 'train': 63}. Processos anotados em ambos os projetos: 1.
Os 125 processos restantes de cada projeto não têm anotação humana e, portanto, não têm gold; a LLM os processa, mas eles não entram nas métricas.

## Execuções da LLM

| Execução | Projeto | Processos avaliados | Com gold | Pares comparáveis | Não avaliados | Erros de interpretação |
|---|---|---|---|---|---|---|
| `47a6380a` (09/10 (parcial: 117 processos, 43 bloqueados)) | G1 | 117 | 33 | 1717 | 43 | 0 |
| `703edd22` (14/10 + reavaliação dos bloqueados (160)) | G1 | 160 | 55 | 4492 | 0 | 0 |
| `9d927acc` (17/10 final (160)) | G1 | 160 | 55 | 4455 | 0 | 1 |
| `9eacb2b4` (15/10 + reavaliação dos bloqueados (160)) | G2 | 160 | 62 | 3594 | 0 | 1 |
| `af6dd4ee` (17/10 final (160)) | G2 | 160 | 62 | 3595 | 0 | 0 |

"Pares comparáveis" são respostas em que a LLM e o gold têm valor. Respostas nulas da LLM (pergunta condicional que não se aplica ou erro de interpretação) e perguntas sem gold ficam fora das métricas.
