---
title: "Análise descritiva das respostas do questionário"
subtitle: "Medidas protetivas de urgência no TJSP: amostra aleatória de 2025"
lang: pt-BR
---

Este documento reúne as estatísticas descritivas das 29 perguntas da pesquisa (e da Q123, decisão), com gráficos feitos em R (tidyverse e ggplot2) a partir da tabulação agregada. A base são 1.929 processos no escopo da amostra aleatória de 2025 (2.000 avaliados dos 2.000 sorteados), avaliados com o `gpt-6-luna` (instrumento v3). Todas as proporções vêm com intervalo de confiança de 95% de Wilson (tabela completa em `proporcoes_ic.csv`) e os testes estão em `estatisticas.md`. O código é `analise_descritiva.R`, que se refaz com um comando quando a amostra for concluída.

Antes de ler os números, duas cautelas. Primeiro, as respostas são classificações do modelo, e a acurácia dele varia por pergunta (figura 8); os intervalos de confiança medem só o erro de amostragem, não o erro de classificação. Segundo, contagens abaixo de 5 foram suprimidas por sigilo e aparecem como "menos de 5".

# 1. Quem são a vítima e o autor

![Perfil da vítima e do autor entre os processos com a informação](figuras/fig1_perfil.png)

A vítima e o autor são, em quase todos os casos, adultos (89,9% e 95,1%). Idosas são 6,4% das vítimas e idosos 4,5% dos autores; as crianças e adolescentes são vítimas em 3,7% dos processos. Em raça/cor, a distribuição é parecida nos dois papéis: entre os com informação, 45,1% das vítimas e 46,9% dos autores são negros (pretos ou pardos). A diferença aparece na escolaridade: 20,5% dos autores não passaram do fundamental incompleto, contra 14,3% das vítimas, e só 10,0% dos autores têm ensino superior completo, contra 16,2% das vítimas.

![Informação ausente nos autos, por variável](figuras/fig2_informacao_ausente.png)

A leitura dos perfis depende de quanto falta. A moradia do autor não consta em 73,0% dos processos, e a da vítima, em 30,9%; a escolaridade falta em 27,4% (vítimas) e 33,0% (autores); raça/cor do autor, em 12,9%. Deficiência da vítima (30,3%) e dificuldade financeira do autor (29,3%) faltam em cerca de 30% cada. Como a informação ausente não é aleatória (o pedido parte da narrativa da vítima), os percentuais da figura 1 valem para os processos em que o dado aparece.

Cruzando os dois papéis, há associação entre as raças da vítima e do autor (χ² = 99,1, gl = 4, p < 0,001, V de Cramér = 0,17) e entre as faixas etárias (χ² = 123,2, gl = 1, p < 0,001, V de Cramér = 0,26): vítimas idosas têm autores idosos com mais frequência (25%) do que vítimas adultas (3%). Esses V de Cramér indicam associação fraca a moderada.

# 2. Quando ocorre e quando chega ao Judiciário

![Tempo do fato ao ajuizamento e dia da semana](figuras/fig3_tempo.png)

O pedido chega depressa: 27,7% dos processos são ajuizados no mesmo dia do fato, 42,9% em 1 ou 2 dias, e 85,7% dentro de uma semana. Só 6,2% passam de 30 dias. Quanto ao dia da semana, a distribuição não é uniforme (χ² = 53,0, gl = 6, p < 0,001): sábado e domingo reúnem 35,3% dos fatos (IC 95% de 33,1% a 37,5%), contra 28,6% esperado; p < 0,001.

# 3. A relação entre as partes

![Vínculo, conflito prévio e respostas "sim"](figuras/fig4_relacao.png)

O vínculo é romântico ou sexual em 82,8% dos processos e de parentesco em 16,3%. Entre os 1.417 processos com filhos, 27,0% têm algum conflito prévio de guarda, visita ou pensão (46,0% não têm e 27,0% não informam). A vítima manifesta interesse em representar criminalmente em 47,7% dos casos e há informação de ação de separação em 8,9%.

# 4. Vara e decisão

![Decisão sobre o primeiro pedido, por tipo de vara](figuras/fig5_vara_decisao.png)

A decisão varia com o tipo de vara (χ² = 28,8, gl = 6, p < 0,001, V de Cramér = 0,09), embora o efeito seja pequeno. As varas especializadas indeferem mais: 19,8% contra 12,7% (diferença de 7,1 p.p.; IC 95% de 3,6 a 10,6; p < 0,001). As varas únicas deferem integralmente com mais frequência: 41,0% contra 27,4% (diferença de 13,6 p.p.; IC 95% de 3,7 a 23,5; p = 0,003); mas são só 100 processos e o intervalo é largo.

Duas cautelas valem para essa figura. O modelo tende a classificar como "deferiu em parte" decisões que o gold considera deferimento integral (a Q123 tem acurácia de 0,84 no teste), de modo que a barra laranja provavelmente está superestimada. E as diferenças entre varas podem refletir o tipo de caso que chega a cada uma, não o comportamento do juízo: não controlamos por comarca nem por tipo de violência.

# 5. Medidas concedidas

![Medidas concedidas e variação entre varas](figuras/fig6_medidas.png)

Nos 1.533 processos com deferimento, a proibição de contato (98,7%) e a de aproximação (97,9%) estão em quase todas as decisões; a proibição de frequentar lugares aparece em 59,8% e o afastamento do lar em 29,4%. Todas as demais medidas ficam abaixo de 6%. A moda é de três medidas por decisão (47,0%). A proibição de frequentar lugares e o afastamento do lar variam entre as varas: a primeira vai de 51% nas criminais comuns a 67% nas especializadas (χ² = 31,9, gl = 3, p < 0,001, V de Cramér = 0,15), e o afastamento do lar, de 23% a 37% (χ² = 13,8, gl = 3, p = 0,003, V de Cramér = 0,10).

# 6. Direito de família

![Pedidos e interesse em demandas de família; conflito prévio](figuras/fig7_familia.png)

Em 16,4% dos processos o pedido de MPU envolve direito de família, sobretudo restrição de visitas (11,2%) e guarda dos filhos (6,7%). O interesse da vítima em demandas de família fora da MPU é maior, 28,0%, com divórcio (13,5%) e guarda (10,1%) à frente. Entre os processos com filhos, quem pede restrição de visitas tem mais conflito prévio registrado: 39,6% contra 27,4% (diferença de 12,2 p.p.; IC 95% de 4,9 a 19,5; p < 0,001). A Q157 (interesse em demandas de família) é a pergunta menos confiável do conjunto, com acurácia de 0,72 no teste e concordância humana de 0,22 a 0,30, e deve ser lida como indicativa.

Cruzando o interesse em processar criminalmente o autor (Q151) com o interesse em demanda de família (Q157) ou o pedido de MPU de direito de família (Q154), 20,8% dos processos têm os dois, 26,9% têm interesse criminal sem registro de família e 15,7% têm interesse em família sem interesse criminal registrado; em 36,2% não há registro de nenhum dos dois. Os 9 processos restantes não têm resposta em Q151. A tabela completa, com intervalos de confiança e as variantes só com Q157 ou só com Q154, está em `interesses_criminal_familia.md`.

# 7. Qualidade da codificação

![Acurácia do gpt-6-luna contra o gold, por pergunta](figuras/fig8_qualidade_codificacao.png)

A acurácia é de 100% em 14 das 29 perguntas do teste e abaixo de 90% em 6: Q157 (72%), Q54 (81%), Q123 (84%), Q61 (88%), Q35 (89%), Q56 (89%). Cada ponto tem de 11 a 29 pares no teste, então diferenças pequenas não são detectáveis; o treino, com mais pares, mostra o mesmo padrão. As conclusões das seções 4 e 6 que dependem de Q123 e Q157 devem ser lidas com essa margem.

# Limitações dos testes

Os testes tratam a classificação do modelo como verdade e usam as contagens suprimidas (menos de 5) como zero. Foram feitos vários testes sem correção para comparações múltiplas; os valores de p muito pequenos resistem a qualquer correção usual, mas os p entre 0,001 e 0,01 devem ser lidos como sugestivos. Um modelo multivariado, com comarca e tipo de violência, é o passo seguinte para separar o efeito da vara do perfil dos casos.
