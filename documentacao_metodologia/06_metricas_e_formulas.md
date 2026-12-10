# 7. Validação contra o gold: métricas e fórmulas

## 7.1 Pareamento

Para cada pergunta, a avaliação forma pares (resposta da LLM, gold) por processo. **Entram nas métricas apenas os pares em que ambos têm valor.** Ficam de fora: processos sem gold; respostas nulas da LLM (pergunta condicional que não se aplica, ou erro de interpretação); perguntas de texto livre. Consequência: a não aplicabilidade e os erros de interpretação não são penalizados na acurácia (seus números aparecem à parte nas colunas `predicoes_nulas` e `erros_de_parse` dos CSVs).

## 7.2 Normalização

Antes de comparar, rótulos de resposta são normalizados (forma Unicode NFC, remoção de espaços nas pontas e conversão para minúsculas), de modo que "não" e "Não" coincidam. Datas em `dd/mm/aaaa` ou `aaaa-m-d` são convertidas para `aaaa-mm-dd`. Em múltipla escolha, as respostas (listas JSON, listas Python ou textos separados por vírgula) são convertidas em conjuntos de rótulos normalizados.

## 7.3 Métricas por tipo

**Categóricas, booleanas e datas.** Com `n` pares e `c` coincidências:

- acurácia = c / n;
- kappa de Cohen (sem pesos), calculado sobre os rótulos normalizados (biblioteca scikit-learn);
- sensibilidade e especificidade, apenas quando há exatamente duas categorias na união de respostas (a classe positiva é a segunda em ordem alfabética);
- intervalo de confiança de 95% de Wald: acurácia ± 1,96 · √(acurácia · (1 − acurácia) / n), truncado em [0, 1].

**Múltipla escolha.** Para cada par, comparam-se o conjunto previsto P e o conjunto do gold G:

- acurácia = média de |P ∩ G| / |P ∪ G| (índice de Jaccard; vale 1 se ambos são vazios);
- coincidência exata = proporção de pares com P = G;
- F1 micro: precisão e revocação calculadas somando acertos, excessos e faltas de todas as opções em todos os pares;
- intervalo de 95% pela variância dos índices de Jaccard por par.

**Numéricas.** Extrai-se o primeiro número do texto (vírgula decimal convertida em ponto); calculam-se erro absoluto médio (MAE), raiz do erro quadrático médio (RMSE), correlação de Pearson, R² (gold como referência) e um intervalo de 95% para a média do gold.

**Texto livre.** Sem métrica.

## 7.4 Exemplos sintéticos (não são dados da pesquisa)

Calculados com o mesmo código da plataforma.

*Categórica.* Gold: Sim, Sim, Não, Não, Sim, Não, Sim, Sim, Não, Não. LLM: Sim, "não " (com espaço), Não, Não, Sim, Não, "sim", Sim, Sim, Não. Após a normalização há 8 coincidências em 10: acurácia 0,80, kappa 0,60, intervalo de 95% de 0,552 a 1,000 (o limite superior é truncado em 1).

*Múltipla escolha.* Gold: {a,b}, {a}, {b,c}. LLM: {a,b}, {a,b}, {c}. Jaccard por par: 1; 0,5; 0,5. Acurácia (Jaccard médio) = 0,667; coincidência exata = 0,333; F1 micro = 0,80.

*Numérica.* Gold: 10, 11, 11, 14. LLM: 10, 12, 9, 15. MAE = 1,00, RMSE = 1,225, correlação de Pearson = 0,873, R² = 0,333.

## 7.5 Limitações das métricas

- O intervalo de Wald não incorpora o erro da própria LLM (a plataforma prevê um termo para isso, mas ele nunca é preenchido) e é impreciso com n pequeno ou acurácia próxima de 0 ou 1.
- Não há ajuste para múltiplas comparações entre perguntas.
- A acurácia média entre perguntas é uma média simples, sem ponderar pelo número de pares.
- Resultados por pergunta e rodada: `../03_resultados_agregados/`.
