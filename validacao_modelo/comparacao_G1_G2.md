# Comparação entre G1 e G2 (execuções definitivas)

G1 e G2 usam o mesmo corpus de 200 processos, o mesmo questionário (idêntico, ver `../02_instrumentos/diferencas_G1_G2.md`), o mesmo prompt e o mesmo modelo. A diferença está no gold: **cada projeto anotou um subconjunto diferente de 75 processos** (apenas 1 processo foi anotado nos dois). Por isso G1 e G2 funcionam como duas amostras independentes de validação, e as diferenças entre eles refletem tanto a variação da LLM quanto a composição das amostras e o comportamento das anotadoras.

| Indicador | G1 | G2 |
|---|---|---|
| Perguntas com acurácia calculada | 105 | 102 |
| Acurácia média | 0,924 | 0,915 |
| Acurácia mediana | 0,971 | 0,943 |
| Perguntas com acurácia ≥ 0,90 | 75 | 67 |
| Perguntas com acurácia < 0,70 | 3 | 2 |
| Kappa de Cohen médio | 0,794 | 0,751 |

## Perguntas com diferença de acurácia de pelo menos 0,10 entre G1 e G2 (ambas com pelo menos 10 pares)

| Pergunta | G1 (pares) | G2 (pares) | Diferença |
|---|---|---|---|
| Q1. O processo está no escopo? | 1.000 (55) | 0.726 (62) | -0.274 |
| Q48. A vítima possui outro tipo de doença diagnosticada? | 0.972 (36) | 0.808 (26) | -0.165 |
| Q54. Nacionalidade do autor da violência | 0.981 (53) | 0.836 (55) | -0.145 |
| Q64. Há menção de que a parte é pessoa trans? | 0.974 (38) | 0.857 (35) | -0.117 |
| Q74. Tipo de vínculo romântico/sexual | 0.767 (30) | 0.889 (18) | +0.122 |
| Q88. A vítima sofreu violência durante período de gravidez? | 0.854 (41) | 0.971 (35) | +0.118 |
| Q94. A vítima recebeu ajuda de terceiros? | 0.805 (41) | 0.614 (35) | -0.191 |
| Q98. De acordo com o relatório de avaliação de risco, houve ocorrência de v | 0.878 (41) | 0.714 (35) | -0.164 |
| Q109. Há menção à presença de crianças durante o episódio? | 0.756 (41) | 0.943 (35) | +0.187 |
| Q126. Data da intimação do autor da violência sobre as MPUs | 0.581 (31) | 0.786 (28) | +0.205 |
| Q152. Há notícia de instauração de inquérito policial? | 0.850 (40) | 0.719 (32) | -0.131 |
