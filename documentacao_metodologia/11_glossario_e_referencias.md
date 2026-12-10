# Glossário

| Termo | Significado neste projeto |
|---|---|
| MPU | Medida protetiva de urgência (Lei n. 11.340/2006) |
| Gold | Valor de referência de uma pergunta em um processo: o adjudicado ou o consensual entre as anotadoras |
| Adjudicação | Decisão da adjudicadora sobre uma pergunta em que as anotadoras divergem |
| Livro de códigos | Conjunto das perguntas, opções e orientações usado para codificar os processos |
| Orientação | Texto de instrução de uma pergunta, entregue às anotadoras e à LLM |
| Pergunta condicional | Pergunta que só se aplica se uma resposta anterior satisfaz uma condição |
| Seção repetível | Seção que admite várias instâncias (várias vítimas, autores ou relações) |
| Pessoa principal | Pessoa sobre a qual a LLM responde nas seções repetíveis: a primeira mencionada no pedido de medida protetiva |
| Bloco | Grupo de até 40 perguntas enviado em uma chamada |
| Par | Resposta da LLM e gold da mesma pergunta no mesmo processo, ambos com valor |
| Acurácia | Proporção de coincidências (Jaccard médio, em múltipla escolha) |
| IAA | Concordância entre anotadoras (alfa de Krippendorff, kappa de Cohen) |
| MASI | Distância entre conjuntos usada no alfa de múltipla escolha |
| Processo "não avaliado" | Processo que a LLM não processou (bloqueio do filtro ou falta de texto) |
| Erro de interpretação | Resposta da LLM que o interpretador não conseguiu casar com a pergunta |
| Treino e teste | Divisão dos 200 processos em 160 e 40; só o treino foi usado até aqui |

## Referências

Veja `../06_referencias/bibliografia_comentada.md`.
