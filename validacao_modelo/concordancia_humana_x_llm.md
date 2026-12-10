# Concordância entre anotadoras humanas e desempenho da LLM

A concordância entre anotadoras é calculada pela plataforma sobre todas as atribuições concluídas do questionário (não só o split de treino; ver limitações em `../01_metodologia/09_limitacoes_e_ameacas_a_validade.md`). Medidas: alfa de Krippendorff nominal para perguntas categóricas, booleanas e de data; alfa com distância MASI para múltipla escolha; ICC(3) para numéricas; e kappa de Cohen médio par a par quando há mais de duas anotadoras. Perguntas de texto livre e de seções repetíveis ficam fora. Quando quase todas as respostas são iguais, o alfa e o kappa caem mesmo com concordância observada alta (paradoxo de prevalência); interprete-os junto com a distribuição das respostas.

## G1

- Perguntas com alfa de Krippendorff calculado e pelo menos 5 processos com 2 ou mais respostas: 59.
- Alfa médio: 0,718; mediana: 0,789.
- Níveis (regra da plataforma: ≥ 0,80 "good", ≥ 0,67 "moderate", abaixo disso "poor"): 18 good, 10 moderate, 31 poor.
- Correlação de postos de Spearman entre o alfa humano e a acurácia da LLM (perguntas com pelo menos 10 pares e 10 processos com 2 ou mais respostas; n = 51): 0,50.

Menores concordâncias entre as anotadoras (pelo menos 10 processos com 2 ou mais respostas):

| Pergunta | Alfa | Acurácia da LLM |
|---|---|---|
| Q153. Houve prisão em flagrante do autor? | -0.040 | 0.974 |
| Q1. O processo está no escopo? | 0.000 | 1.000 |
| Q23. A vítima compareceu acompanhada de advogado? | 0.000 | 0.949 |
| Q159. Há notícia de distribuição de outro(s) processo(s) em varas de família | 0.056 |  |
| Q157. A vítima manifestou interesse em demandas de família (fora da sede de  | 0.224 | 0.662 |
| Q156. Há informação sobre ação de separação entre as partes? | 0.399 | 0.875 |
| Q152. Há notícia de instauração de inquérito policial? | 0.448 | 0.850 |
| Q4. Duração da violência descrita | 0.458 | 0.936 |
| Q103. Houve ameaça de morte no episódio? | 0.488 | 0.854 |
| Q96. Natureza(s) da violência praticada | 0.492 | 0.847 |

## G2

- Perguntas com alfa de Krippendorff calculado e pelo menos 5 processos com 2 ou mais respostas: 55.
- Alfa médio: 0,687; mediana: 0,756.
- Níveis (regra da plataforma: ≥ 0,80 "good", ≥ 0,67 "moderate", abaixo disso "poor"): 19 good, 11 moderate, 25 poor.
- Correlação de postos de Spearman entre o alfa humano e a acurácia da LLM (perguntas com pelo menos 10 pares e 10 processos com 2 ou mais respostas; n = 50): 0,48.

Menores concordâncias entre as anotadoras (pelo menos 10 processos com 2 ou mais respostas):

| Pergunta | Alfa | Acurácia da LLM |
|---|---|---|
| Q93. A vítima declara que deseja ser abrigada? | 0.000 | 0.943 |
| Q95. Há menção a influência de terceiro para que a vítima não solicitasse a | 0.000 | 0.971 |
| Q152. Há notícia de instauração de inquérito policial? | 0.068 | 0.719 |
| Q157. A vítima manifestou interesse em demandas de família (fora da sede de  | 0.302 | 0.725 |
| Q94. A vítima recebeu ajuda de terceiros? | 0.330 | 0.614 |
| Q96. Natureza(s) da violência praticada | 0.363 | 0.850 |
| Q153. Houve prisão em flagrante do autor? | 0.363 | 0.935 |
| Q159. Há notícia de distribuição de outro(s) processo(s) em varas de família | 0.366 |  |
| Q156. Há informação sobre ação de separação entre as partes? | 0.369 | 0.967 |
| Q91. A vítima possui renda própria? | 0.373 | 0.886 |
