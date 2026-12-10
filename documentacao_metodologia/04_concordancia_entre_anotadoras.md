# 5. Confiabilidade entre codificadoras

## 5.1 Medidas

A plataforma calcula, para cada pergunta com pelo menos duas anotadoras, sobre todas as atribuições concluídas do questionário:

| Tipo de pergunta | Medida principal | Complemento |
|---|---|---|
| Categórica, booleana, data | Alfa de Krippendorff nominal | Kappa de Cohen médio par a par (quando há mais de duas anotadoras) |
| Múltipla escolha | Alfa de Krippendorff com distância MASI | |
| Numérica | ICC(3) com intervalo de confiança de 95% | Correlação de Pearson (com exatamente duas anotadoras) |
| Texto livre e seções repetíveis | Não calculada | |

A distância MASI (Passonneau, 2006) trata respostas que são conjuntos: vale 0 para conjuntos idênticos e cresce conforme diminuem o grau de sobreposição e a relação de inclusão. Níveis de concordância adotados pela plataforma: alfa ≥ 0,80 "good", ≥ 0,67 "moderate", abaixo disso "poor" (limiares de Krippendorff, 2004, para conclusões firmes e provisórias). O **n efetivo** de cada pergunta é o número de processos em que ao menos duas anotadoras responderam, importante nas perguntas condicionais.

## 5.2 Resultados

| Indicador | G1 | G2 |
|---|---|---|
| Perguntas com alfa e n efetivo ≥ 5 | [[iaa_G1_perguntas]] | [[iaa_G2_perguntas]] |
| Alfa médio | [[iaa_G1_alfa_media]] | [[iaa_G2_alfa_media]] |
| Alfa mediano | [[iaa_G1_alfa_mediana]] | [[iaa_G2_alfa_mediana]] |
| Perguntas "good" | [[iaa_G1_good]] | [[iaa_G2_good]] |
| Perguntas "moderate" | [[iaa_G1_moderate]] | [[iaa_G2_moderate]] |
| Perguntas "poor" | [[iaa_G1_poor]] | [[iaa_G2_poor]] |

Tabelas por pergunta em `../03_resultados_agregados/iaa_por_pergunta_G1.csv` e `../03_resultados_agregados/iaa_por_pergunta_G2.csv`. A correlação de postos de Spearman entre o alfa humano e a acurácia da LLM, por pergunta, é de [[iaa_G1_rho]] no G1 (n = [[iaa_G1_rho_n]]) e [[iaa_G2_rho]] no G2 (n = [[iaa_G2_rho_n]]): a LLM tende a coincidir menos com o gold onde as próprias humanas coincidem menos entre si, o que sugere que parte do erro aparente da LLM é ambiguidade da pergunta (ver `../03_resultados_agregados/concordancia_humana_x_llm.md`).

## 5.3 Cuidados de interpretação

- **Paradoxo de prevalência.** Quando quase todas as respostas são iguais (por exemplo, "o processo está no escopo?"), o alfa e o kappa ficam baixos, ou até negativos, mesmo com concordância observada altíssima. Interprete sempre junto com a distribuição das respostas.
- **Múltipla escolha.** O alfa com MASI e a regra de igualdade exata do conjunto (usada na comparação humana de divergências) são mais rigorosos que a acurácia de Jaccard usada para a LLM; os números não são diretamente comparáveis.
- **Escopo do cálculo.** O cálculo inclui todas as atribuições concluídas do questionário (também as do conjunto de teste) e não exclui atribuições de prática. A plataforma não implementa o kappa de Fleiss, embora esteja citado em comentário do código.
- **Sem variação.** Se uma pergunta tem uma única categoria observada, o alfa vale 1 por construção.
