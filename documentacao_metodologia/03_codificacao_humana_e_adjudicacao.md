# 4. Codificação humana e adjudicação

## 4.1 Protocolo

1. A coordenação cria o projeto, cadastra os membros (coordenador, anotador, adjudicador) e o questionário.
2. Os processos são atribuídos às anotadoras (manual ou aleatório; **[CONFIRMAR]** qual modo foi usado).
3. Cada anotadora preenche o questionário de cada processo atribuído e o submete (a atribuição passa de pendente a em andamento e a concluída). Perguntas condicionais ocultas não são respondidas, e respostas de perguntas que deixaram de ser exibidas são removidas na submissão.
4. A atribuição de **prática** (criada pela coordenação para treinamento) é identificada e fica fora do gold: o projeto G2 tem 1 atribuição de prática e o G1, nenhuma.
5. Cada processo anotado foi codificado por **duas anotadoras** de forma independente.

## 4.2 Volume

| Indicador | G1 | G2 |
|---|---|---|
| Atribuições concluídas (fora prática) | 150 | 150 |
| Processos com duas anotações concluídas | 75 | 75 |
| Anotadoras com atribuições concluídas | 4 | 3 |
| Respostas registradas | 16.543 | 15.559 |

A plataforma não registrou o tempo de anotação (campo vazio em todas as respostas); o esforço humano, portanto, não pode ser reconstituído a partir dos dados.

## 4.3 Adjudicação e definição do gold

Quando as duas anotadoras divergem em uma pergunta, ela entra na **fila de adjudicação**. A adjudicadora vê os processos um por vez, com as respostas lado a lado, e registra o valor de referência (e uma nota opcional). Uma adjudicadora que também anotou um processo não pode adjudicá-lo (regra aplicada na fila e na gravação). O **gold** de cada pergunta e processo é:

1. o valor adjudicado, se houver; senão
2. o valor comum às anotações concluídas, se houver pelo menos duas e todas concordarem (para múltipla escolha, a ordem de marcação é irrelevante: compara-se o conjunto);
3. nenhum, nos demais casos. Pares sem gold ficam fora das métricas.

Adjudicações registradas: G1, 625 (em 71 processos); G2, 496 (em 53 processos).

## 4.4 Seções repetíveis

Perguntas de seções repetíveis **não passam pela adjudicação**, porque o pareamento entre instâncias de anotadoras diferentes não é definido (qual vítima de uma corresponde a qual vítima da outra). O gold dessas perguntas só existe quando cada anotadora registrou uma única instância e as duas concordaram. Como a maioria dos processos tem uma só vítima e um só autor (entre 95% e 99% das atribuições registram uma instância por seção), a cobertura é alta, mas o gold tende a ser mais fácil que o das demais perguntas, pois os casos de divergência ficam de fora (ver limitações).

## 4.5 Alterações posteriores no gold

Em duas ocasiões o gold foi corrigido depois da anotação, com backup das linhas originais, para refletir a regra do livro de códigos (ver `07_decisoes_e_opcoes_tomadas.md`): (a) a pergunta sobre dependência econômica, em que "Não informado" foi convertido em "Não" conforme a orientação; (b) a pergunta Q157 (interesse em demandas de família), em que "Não informado" foi unificado com "Não". Essas conversões afetaram a anotação humana, as adjudicações e o gold gravado nas execuções, e o relatório de concordância entre anotadoras foi recalculado depois delas.
