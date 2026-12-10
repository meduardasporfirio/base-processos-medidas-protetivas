# 9. Erros, incidentes e correções

Registro dos problemas encontrados ao longo da pesquisa, com sintoma, causa, impacto e correção. As datas são de commits ou de execuções registradas no sistema.

## 9.1 Resumo

| # | Data | Incidente | Impacto | Correção |
|---|---|---|---|---|
| 1 | 28/05 e 21/09/2026 | Colunas de texto limitadas a 500 caracteres | Resposta longa não era salva; autosave falhava em silêncio | Colunas passaram a texto sem limite; falha de salvamento passou a ser visível |
| 2 | 07/10/2026 | Execução em lote sobre conjunto de treino vazio | Terminou como "concluída" sem resultados | Alocação de treino/teste; a plataforma passou a falhar com mensagem |
| 3 | 07/10/2026 | Filtro de conteúdo derrubou a execução no 20º processo | 1.805 respostas gravadas, sem métricas | Processo bloqueado vira "não avaliado"; a execução continua |
| 4 | 07/10 a 09/10/2026 | Resposta nula contada como erro de interpretação | 496 erros falsos em 1.805 respostas | `null` passa a significar "não se aplica" |
| 5 | 09/10 e 14/10/2026 | Filtro de conteúdo bloqueou parte do corpus | 43 de 160 processos (27%) em 09/10, dos quais 22 com gold; 30 em 14/10 | Ajuste do filtro no deployment em 16/10; reavaliação dos bloqueados |
| 6 | 14/10/2026 | Gold desatualizado em relação ao codebook | Acurácia aparente de 0,46 na pergunta de dependência econômica | Conversão do gold (com backup) |
| 7 | 13/10/2026 | Métricas sensíveis a maiúsculas | "não" contra "Não" contava como erro (por exemplo, 0,62 em vez de 1,00 numa pergunta) | Normalização na comparação |
| 8 | 14 a 17/10/2026 | Orientações trocadas ou contraditórias | Acurácias de 0,35 a 0,65 em perguntas em que a LLM seguia o texto errado | Reescrita das orientações |
| 9 | 14/10/2026 | LLM ecoou a orientação na chave do JSON | 34 perguntas de um processo viraram erro | Interpretador usa só a primeira linha da chave |
| 10 | 15/10/2026 | Barra invertida solta vinda do OCR no JSON | 14 perguntas perdidas em cada um de dois processos | Interpretador tolera escapes inválidos |
| 11 | 16/10/2026 | Erros 500 do provedor e tempo esgotado | Falha de uma execução; processo lento estourava as tentativas | Repetição em 5xx e limite por chamada de 300 s |
| 12 | 14/10/2026 | Seções repetíveis fora da avaliação | 22 perguntas de qualificação das partes, de interesse central, sem métrica | Inclusão na avaliação (pessoa principal) |

## 9.2 Detalhe

### 1. Colunas de 500 caracteres

- **Sintoma.** Respostas longas de texto livre e listas de múltipla escolha com opções extensas não eram salvas; a anotadora não conseguia submeter e o erro não aparecia.
- **Causa.** `gold_value` das adjudicações, `value_categorical` das anotações e os valores das respostas da LLM estavam definidos com 500 caracteres (múltipla escolha guarda um JSON com as opções marcadas).
- **Correção.** Migrações para texto sem limite (28/05, 03/07 e 21/09/2026) e tratamento visível da falha de salvamento.
- **Lição.** Campos de resposta livre ou que serializam listas devem ser dimensionados pelo pior caso.

### 2 a 4. Primeiras execuções (07/10/2026)

A primeira execução em lote terminou em 80 milissegundos como "concluída", sem nenhum resultado: o conjunto de treino estava vazio (os processos ainda não tinham sido alocados). Depois de alocar 160 processos ao treino, a segunda execução falhou no 20º processo com erro 400 do provedor (`content_filter`, categoria sexual, severidade alta). As 1.805 respostas dos 19 processos anteriores ficaram gravadas, mas as métricas (calculadas no fim) não. Nessa execução, 496 respostas foram contadas como erro de interpretação porque a LLM respondeu `null` em perguntas condicionais que não se aplicavam. Correções (09/10): a execução falha com mensagem clara quando não há processos a avaliar; o processo recusado pelo filtro é registrado em "não avaliados" e a execução segue; `null` deixa de ser erro.

### 5. Filtro de conteúdo

- **Sintoma.** A primeira execução completa (09/10) avaliou 117 de 160 processos; 43 (27%) foram bloqueados pelo filtro padrão do Azure OpenAI, quase todos com relato de violência sexual. Entre os 55 processos de treino com gold, 22 foram bloqueados (40%), reduzindo a amostra de validação e enviesando-a, porque os casos mais graves saíam. Em 14/10, 30 processos foram bloqueados (o bloqueio varia entre execuções).
- **Encaminhamento.** Pedido formal de filtragem modificada ("somente anotar", sem bloquear) para as categorias sexual, violência, automutilação e ódio, mantendo o monitoramento de abuso (`../04_fabric/10_anexo_filtro_de_conteudo.md`).
- **Resolução.** Em 16/10/2026 a política foi aplicada ao deployment. Teste dirigido: dos 4 processos antes bloqueados testados, 4 passaram. Reavaliados os não avaliados de ambos os projetos, e nas duas execuções definitivas (17/10) nenhum processo foi bloqueado.
- **Efeito sobre os resultados.** Nos processos antes bloqueados, a acurácia média praticamente não mudou (G1: 0,911 para 0,903; G2: 0,890 para 0,893), o que indica que a exclusão desses casos não distorcia os índices, mas reduzia a amostra.

### 6. Gold desatualizado

O livro de códigos mandava marcar "não" na ausência de declaração de dependência econômica, mas parte do gold tinha "não informado". A LLM seguia a orientação e parecia errar. Depois da conversão do gold (G1: 43 anotações e 6 adjudicações; G2: 29 e 10), a acurácia foi de 0,46 para 1,00. **Lição:** ao mudar o padrão de uma pergunta, converter também o gold e invalidar o relatório de concordância.

### 8. Orientações trocadas ou contraditórias

| Pergunta | Problema | Efeito antes e depois da correção |
|---|---|---|
| Medidas concedidas (Q134) | A orientação era o texto de como copiar a transcrição da decisão | G1: 0,79, depois 0,78. G2: 0,77, depois 0,86 |
| Inquérito (Q152) | Orientação falava de prisão em flagrante | G1: 0,78, depois 0,85. G2: 0,78, depois 0,72 (não melhorou no G2) |
| Empresa em comum (Q84) | Cláusula mandava marcar "sim" com endereço comum; o gold era "não informado" em 38 de 38 | G1 0,50, depois 1,00 |
| Vara de plantão (Q119) | A LLM contava "delegacia de plantão" e mandados "urgente-plantão" | 0,35, depois 1,00 |
| Uso de arma (Q104) | Opções só "Sim"/"Não", orientação citava "não informado" | 0,65, depois 0,93 |
| Interesse em representar (Q151) e ação de separação (Q156) | Sem regra para ausência de informação | Q151: 0,64, depois 0,90; Q156: 0,64, depois 0,88 |
| Orientação sexual (Q44, Q62) | Sem distinção entre implícito e explícito | G1 0,71 e 0,72, depois 1,00 e 1,00 |
| Ajuda de terceiros (Q94) | "Qualquer ação em prol da vítima" incluía o atendimento de rotina | G1: 0,62, depois 0,80. G2: 0,57, depois 0,61 |
| Ameaça de morte (Q103) | LLM marcava "não" sem declaração expressa | G1: 0,71, depois 0,85. G2: 0,63, depois 0,86 |
| Vara responsável (Q117) | Varas identificadas só pelo número eram classificadas como "criminal comum" | G2 0,74, depois 0,97 |

As acurácias antes e depois mudam também por outros motivos (variação da LLM entre execuções e, em algumas, mistura de versões do instrumento nas execuções intermediárias); a comparação limpa é a das execuções definitivas.

### 9 e 10. Falhas de interpretação do JSON

Na primeira execução do G2 (15/10), duas transcrições de decisão trouxeram uma barra invertida solta (`\ n`, resíduo do OCR) copiada para dentro do JSON, o que o invalida: as 14 últimas perguntas de cada um desses processos viraram erro. Em outro processo (G1, 14/10), a LLM copiou a linha "Orientação: ..." para dentro da chave do JSON e 34 perguntas deixaram de casar com o rótulo. O interpretador foi corrigido para tolerar as duas situações e os resultados afetados foram reprocessados sem nova chamada à LLM (28 de 29 erros recuperados no G2).

### 11. Erros 500 e tempo esgotado

Num teste com processos longos, o provedor devolveu erro 500 em um processo e o tempo de 180 s foi excedido em outro. A plataforma só repetia chamadas em limite de requisições e tempo. Passou a repetir também erros 5xx (esperas de 5 e 10 s) e o limite por chamada subiu para 300 s. Reexecutados, os dois processos passaram (274 s e 582 s).

## 9.3 Incidentes de engenharia (implantação)

| Situação | Solução |
|---|---|
| Binário `uv` fora do PATH em sessões SSH não interativas | Usar o caminho completo |
| Migração sem as variáveis de ambiente (`DATABASE_URL`) | Carregar o `.env` antes |
| Filtro do frontend impedia o segundo papel do mesmo usuário | Chave composta (usuário, papel) |
| Resultados da avaliação limitados a 2.000 linhas na tela (09/10/2026) | Paginação corrigida |
| Script de recálculo reintroduzia perguntas excluídas | Filtro de exclusão acrescentado (16/10/2026) |
