# Relatório detalhado dos resultados agregados

Todos os números abaixo vêm de consultas ao banco da plataforma na data da extração, sobre as execuções definitivas (G1: `9d927acc`; G2: `af6dd4ee`), no split de treino (160 processos de cada projeto). **Não há dados por processo.** Métricas calculadas com menos de 5 pares aparecem como "n<5" nos CSVs e ficam fora das médias por grupo.

As fórmulas e as regras de pareamento estão em `../01_metodologia/06_metricas_e_formulas.md`. A "acurácia" das perguntas de múltipla escolha é o índice de Jaccard médio entre o conjunto previsto e o conjunto do gold, e a das demais é a proporção de respostas idênticas (após normalização de caixa, espaços e datas). Perguntas de texto livre não entram nas métricas.

## G1: visão geral

- Execução `9d927acc`, iniciada em 2026-10-17 09:42 e concluída em 2026-10-17 15:13.
- Processos avaliados: 160 (processos não avaliados: 0; erros de interpretação da resposta: 1).
- Processos com gold entre os avaliados: 55; pares resposta da LLM e gold comparáveis: 4455.
- Perguntas com acurácia calculada: 105. Acurácia média (média simples entre perguntas): 0,924; mediana: 0,971. Restringindo às 93 perguntas com pelo menos 10 pares, a média é 0,925.
- Kappa de Cohen médio nas 66 perguntas em que foi calculável: 0,794.

Distribuição da acurácia por faixa:

| Faixa | Perguntas |
|---|---|
| ≥ 0,90 | 75 |
| 0,80 a 0,89 | 22 |
| 0,70 a 0,79 | 5 |
| < 0,70 | 3 |

### G1: acurácia média por seção do questionário (perguntas com pelo menos 5 pares)

| Seção | Perguntas | Acurácia média |
|---|---|---|
| Perguntas para estruturar o questionário | 2 | 1.000 |
| Perfil sociodemográfico da vítima | 12 | 0.968 |
| Identificação do fato | 6 | 0.956 |
| Perfil sociodemográfico do autor | 13 | 0.955 |
| Informações do BO | 8 | 0.948 |
| Histórico de escalada e reincidência | 6 | 0.939 |
| Dinâmica do relacionamento | 12 | 0.935 |
| Trâmite processual | 16 | 0.897 |
| Caracterização do episódio concreto | 18 | 0.889 |
| Outras demandas | 4 | 0.864 |

### G1: acurácia média por tipo de pergunta

| Tipo | Perguntas | Acurácia média |
|---|---|---|
| booleana (sim/não) | 17 | 0.965 |
| categórica (uma opção) | 47 | 0.945 |
| múltipla escolha | 26 | 0.889 |
| data | 7 | 0.871 |

### G1: menores acurácias (perguntas com pelo menos 10 pares)

| Pergunta | Pares | Acurácia |
|---|---|---|
| Q126. Data da intimação do autor da violência sobre as MPUs | 31 | 0.581 |
| Q157. A vítima manifestou interesse em demandas de família (fora da sede de medida pro | 40 | 0.662 |
| Q109. Há menção à presença de crianças durante o episódio? | 41 | 0.756 |
| Q74. Tipo de vínculo romântico/sexual | 30 | 0.767 |
| Q122. Data da manifestação do MP | 27 | 0.778 |
| Q134. MPUs concedidas | 30 | 0.778 |
| Q35. Situação de moradia da vítima | 36 | 0.792 |
| Q57. Situação de moradia do autor | 35 | 0.800 |
| Q87. O agressor já teve algum desses comportamentos? | 29 | 0.805 |
| Q89. A vítima sofreu violência nos meses seguintes ao parto? | 41 | 0.805 |
| Q94. A vítima recebeu ajuda de terceiros? | 41 | 0.805 |
| Q115. O autor já praticou violência contra terceiros? | 32 | 0.812 |

### G1: perguntas com acurácia abaixo de 0,70 (qualquer n)

| Pergunta | Pares | Acurácia |
|---|---|---|
| Q126. Data da intimação do autor da violência sobre as MPUs | 31 | 0.581 |
| Q148. A MPU foi reinstaurada? | <5 | n<5 |
| Q157. A vítima manifestou interesse em demandas de família (fora da sede de medida pro | 40 | 0.662 |

## G2: visão geral

- Execução `af6dd4ee`, iniciada em 2026-10-17 19:34 e concluída em 2026-10-18 00:48.
- Processos avaliados: 160 (processos não avaliados: 0; erros de interpretação da resposta: 0).
- Processos com gold entre os avaliados: 62; pares resposta da LLM e gold comparáveis: 3595.
- Perguntas com acurácia calculada: 102. Acurácia média (média simples entre perguntas): 0,915; mediana: 0,943. Restringindo às 92 perguntas com pelo menos 10 pares, a média é 0,913.
- Kappa de Cohen médio nas 69 perguntas em que foi calculável: 0,751.

Distribuição da acurácia por faixa:

| Faixa | Perguntas |
|---|---|
| ≥ 0,90 | 67 |
| 0,80 a 0,89 | 25 |
| 0,70 a 0,79 | 8 |
| < 0,70 | 2 |

### G2: acurácia média por seção do questionário (perguntas com pelo menos 5 pares)

| Seção | Perguntas | Acurácia média |
|---|---|---|
| Identificação do fato | 6 | 0.950 |
| Perfil sociodemográfico da vítima | 12 | 0.948 |
| Histórico de escalada e reincidência | 6 | 0.945 |
| Informações do BO | 8 | 0.939 |
| Perfil sociodemográfico do autor | 13 | 0.933 |
| Trâmite processual | 16 | 0.908 |
| Dinâmica do relacionamento | 12 | 0.903 |
| Caracterização do episódio concreto | 18 | 0.883 |
| Outras demandas | 4 | 0.871 |
| Perguntas para estruturar o questionário | 2 | 0.863 |

### G2: acurácia média por tipo de pergunta

| Tipo | Perguntas | Acurácia média |
|---|---|---|
| booleana (sim/não) | 17 | 0.936 |
| categórica (uma opção) | 47 | 0.932 |
| data | 7 | 0.895 |
| múltipla escolha | 26 | 0.880 |

### G2: menores acurácias (perguntas com pelo menos 10 pares)

| Pergunta | Pares | Acurácia |
|---|---|---|
| Q94. A vítima recebeu ajuda de terceiros? | 35 | 0.614 |
| Q98. De acordo com o relatório de avaliação de risco, houve ocorrência de violências  | 35 | 0.714 |
| Q87. O agressor já teve algum desses comportamentos? | 24 | 0.715 |
| Q152. Há notícia de instauração de inquérito policial? | 32 | 0.719 |
| Q122. Data da manifestação do MP | 25 | 0.720 |
| Q157. A vítima manifestou interesse em demandas de família (fora da sede de medida pro | 30 | 0.725 |
| Q1. O processo está no escopo? | 62 | 0.726 |
| Q82. Há conflitos de guarda, visita e/ou pensão alimentícia já existentes? | 13 | 0.769 |
| Q126. Data da intimação do autor da violência sobre as MPUs | 28 | 0.786 |
| Q48. A vítima possui outro tipo de doença diagnosticada? | 26 | 0.808 |
| Q100. O relato do BO contém informações sobre violências físicas e/ou sexuais? | 33 | 0.818 |
| Q27. Consta relatório de avaliação de risco junto ao pedido? | 39 | 0.821 |

### G2: perguntas com acurácia abaixo de 0,70 (qualquer n)

| Pergunta | Pares | Acurácia |
|---|---|---|
| Q94. A vítima recebeu ajuda de terceiros? | 35 | 0.614 |
| Q136. Data do pedido de revogação pela vítima | <5 | n<5 |
