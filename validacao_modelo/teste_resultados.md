# Avaliação no conjunto de teste

## Procedimento

- Em 18/10/2026, antes da avaliação, os dois projetos foram **congelados** (desenvolvimento do prompt encerrado) e os questionários **travados**. O instrumento e os prompts foram registrados em tabelas próprias do banco: as orientações dos dois projetos têm o mesmo hash, e o texto do prompt (G1 v2 e G2 v1) também.
- Execuções: G1 `d447bf3e` e G2 `1f2d4b56`, 40 processos cada (o split de teste), sem processos não avaliados e sem erros de interpretação. Avaliação feita **uma única vez**, sem ajuste posterior.
- O instrumento usado no teste inclui o esclarecimento da Q157 aplicado depois das execuções definitivas de treino (texto sem mudança de sentido).
- **Teste combinado.** Como G1 e G2 usam o mesmo instrumento, o mesmo prompt e o mesmo modelo, e anotaram processos de teste diferentes (20 no G1 e 12 no G2, 32 distintos), os pares dos dois projetos foram reunidos e as métricas recalculadas com a mesma função da plataforma. O script foi validado reproduzindo exatamente as 207 métricas de treino já gravadas.

## Resultado geral

| Indicador | Treino G1+G2 | Teste G1 | Teste G2 | Teste G1+G2 |
|---|---|---|---|---|
| Perguntas com acurácia (≥ 5 pares) | 101 | 93 | 47 | 93 |
| Acurácia média entre perguntas | 0,923 | 0,935 | 0,941 | 0,936 |
| Acurácia mediana | 0,952 | 0,964 | 1,000 | 0,950 |
| Perguntas com acurácia ≥ 0,90 | 73 | 68 | 35 | 70 |
| Perguntas com acurácia < 0,70 | 2 | 1 | 2 | 2 |
| Kappa médio | 0,781 | 0,808 | 0,815 | 0,808 |
| Pares comparáveis | 7156 | 1503 | 502 | 2005 |

Acurácia global sobre todos os pares de perguntas categóricas, booleanas e de data (cada par com o mesmo peso): treino 0,936 (5137 pares); teste 0,957 (1429 pares).

Nas 92 perguntas com pelo menos 10 pares no teste combinado, a acurácia média foi de 0,919 no treino e 0,935 no teste (diferença de +0,016). **Não há sinal de sobreajuste**: o desempenho no teste ficou no mesmo nível do treino, ligeiramente acima.

## Perguntas com queda além da margem

Critério: acurácia no teste abaixo da acurácia do treino menos 1,96 vezes o erro-padrão binomial esperado para o n do teste (perguntas com pelo menos 10 pares). Com 92 comparações a 95%, esperam-se cerca de 2 quedas apenas pelo acaso; foram 4 (e 0 acima da margem).

| Pergunta | Treino | Teste | Pares no teste |
|---|---|---|---|
| Q111. Há violências anteriores? | 0,984 | 0,765 | 17 |
| Q114. Há registro de prisão anterior do autor? | 0,964 | 0,786 | 14 |
| Q110. Havia testemunhas no episódio? | 0,855 | 0,682 | 22 |
| Q70. O autor da violência faz uso abusivo de álcool ou de drogas ou de medi | 1,000 | 0,941 | 17 |

A pergunta sobre testemunhas (Q110) já tinha oscilado entre execuções de treino sem mudança de texto (0,95 e 0,83 no G1), o que sugere instabilidade da própria pergunta.

## Limitações do teste

- Amostra pequena: 32 processos com gold; por pergunta, em geral 15 a 30 pares no teste combinado. O G2 sozinho tem poucos casos por pergunta, por isso os números do teste devem ser lidos pelo combinado.
- O teste é quase, mas não totalmente, independente do desenvolvimento: a LLM nunca foi avaliada nesses processos antes, mas as análises de concordância entre anotadoras usadas para decidir a redação de algumas perguntas incluíram as anotações dos processos de teste.
- Gold das seções repetíveis sem adjudicação (como no treino).

Tabela por pergunta: `teste_metricas_por_pergunta.csv` (valores com menos de 5 pares aparecem como "n<5").
