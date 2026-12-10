# Prompt de produção montado

Este é o conteúdo exato que a plataforma enviou ao modelo nas rodadas definitivas, para o Fabric reproduzir. São 158 perguntas avaliadas (159 menos 1 excluída da avaliação), divididas em 4 blocos de até 40, em ordem de numeração. Para cada processo, a plataforma faz **duas chamadas por bloco** (oito por processo): a etapa 1 gera a análise em cadeia de raciocínio e a etapa 2 devolve o JSON final.

## Como cada chamada é montada

1. **Etapa 1 (análise).** Texto do prompt de análise (`../prompts/G1_v2_lote.md`), com `{{document_text}}` = texto integral do processo e `{{questions_block}}` = o bloco do lote.
2. **Etapa 2 (resposta estruturada).** Texto do prompt estruturado, com `{{questions_block}}` = o mesmo bloco e `{{extracted_cot}}` = a resposta da etapa 1. **O processo não é reenviado na etapa 2**: ele entra só na etapa 1, ou seja, quatro vezes por processo (uma por bloco).
3. **Interpretação.** A resposta da etapa 2 é um objeto JSON cujas chaves são os rótulos das perguntas, exatamente como aparecem no bloco. As chaves são casadas ao rótulo por cinco estratégias (ver `../../04_fabric/09_especificacao_funcional_do_pipeline.md`).

Rótulos de perguntas com o mesmo enunciado em seções repetíveis diferentes recebem o título da seção entre parênteses, e as perguntas de seção repetível recebem a nota: "Se o processo envolver mais de uma pessoa nesta posição, responda sobre a principal (a primeira mencionada no pedido de medida protetiva)."


| Bloco | Perguntas |
|---|---|
| 1 | Q1 a Q40 (40 perguntas) |
| 2 | Q41 a Q80 (40 perguntas) |
| 3 | Q81 a Q120 (40 perguntas) |
| 4 | Q121 a Q158 (38 perguntas) |

Perguntas excluídas da avaliação: Q159.
