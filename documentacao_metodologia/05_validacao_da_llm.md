# 6. Codificação por LLM

## 6.1 Modelo e implantação

- Modelo: `gpt-5.6-luna`, implantado no serviço Azure OpenAI do MPSP (nome do deployment igual ao do modelo), versão de API 2024-02-01 [CONFIRMAR a versão de API vigente na produção].
- Parâmetros de amostragem (temperatura etc.): **não definidos**, usando os padrões do provedor. A saída pode variar entre execuções (ver limitações).
- Autoconsistência (várias amostras e votação): implementada na plataforma, mas **não usada**: todas as execuções usaram uma amostra.

## 6.2 Engenharia de prompts

O prompt tem duas etapas, e o texto integral está em `../02_instrumentos/prompts/` (versões G1 v1, G1 v2 e G2 v1; as execuções definitivas usaram a v2 do G1 e a sua cópia no G2):

1. **Análise.** Para cada pergunta do bloco, na ordem, a LLM escreve o trecho literal do processo que sustenta a resposta, o raciocínio (aplicando a orientação ao trecho) e uma resposta provisória, sem JSON.
2. **Resposta estruturada.** Com base na análise, a LLM devolve um objeto JSON cujas chaves são os rótulos das perguntas e cujos valores são as respostas, usando literalmente as opções permitidas; deve aplicar o valor indicado pela orientação quando falta informação, e usar `null` apenas quando a pergunta não se aplica.

Não há mensagem de sistema. O texto integral do processo entra na posição `{{document_text}}`, antes do bloco de perguntas, **apenas na etapa 1**; a etapa 2 recebe a análise da etapa 1 e o bloco de perguntas, sem reenviar o processo.

## 6.3 Montagem das chamadas

- As 158 perguntas avaliadas são divididas em **4 blocos de até 40** (`../02_instrumentos/prompt_producao/`), em ordem de numeração. Cada processo gera **8 chamadas** (2 por bloco), das quais 4 carregam o texto integral do processo. No G1 definitivo foram 1.280 chamadas para 160 processos.
- Cada pergunta aparece como `N. enunciado [tipo e valores permitidos]` seguida de `Orientação: ...`. Perguntas de múltipla escolha ganham a instrução de responder com lista JSON.
- Perguntas de seção repetível recebem a nota "responda sobre a pessoa principal (a primeira mencionada no pedido de medida protetiva)", e perguntas com o mesmo enunciado em seções repetíveis diferentes têm o título da seção acrescentado ao rótulo.
- Máximo de 8.192 tokens de saída por chamada.

## 6.4 Interpretação da resposta (parser)

O JSON da etapa 2 é lido por um interpretador que: remove cercas de código; tolera barras invertidas soltas copiadas do OCR (um único escape inválido derrubava o bloco inteiro); casa a chave de cada pergunta com o rótulo por cinco estratégias em sequência (rótulo exato, caixa baixa, "N. rótulo", rótulo normalizado sem numeração, sufixo entre colchetes e pontuação final, e índice numérico); trata valor `null` como "não se aplica" (resposta nula, sem erro); converte listas em texto JSON (ou no valor único, se a pergunta não é de múltipla escolha); e marca **erro de interpretação** apenas quando a chave está ausente ou o JSON é irrecuperável.

## 6.5 Condições do questionário aplicadas às respostas da LLM

A LLM recebe todas as perguntas de uma vez e responde mesmo quando a pergunta não se aplicaria. Depois da resposta, a plataforma aplica a mesma regra de condição que a anotadora vê na tela, em ordem de numeração (para que condições encadeadas se propaguem), e anula as respostas das perguntas cuja condição não se cumpre. Respostas nulas ficam fora das métricas.

## 6.6 Tolerância a falhas

| Situação | Comportamento |
|---|---|
| Limite de requisições (429) ou tempo esgotado (300 s por chamada) | Até 3 tentativas, com espera de 1 s e 2 s |
| Erro 5xx do provedor | Até 3 tentativas, com espera de 5 s e 10 s |
| Bloqueio pelo filtro de conteúdo | Nunca repete; o processo é registrado como "não avaliado" e a execução segue |
| Processo sem texto extraído | Registrado como "não avaliado" |
| Qualquer outro erro | A execução falha e pode ser retomada |
| Retomada | Reaproveita os processos já avaliados, tenta de novo os não avaliados e recalcula as métricas |

Os resultados são gravados a cada processo concluído, de modo que uma falha não perde o progresso.

## 6.7 Execuções e custos

Tokens e duração de cada execução em `../03_resultados_agregados/uso_de_tokens_e_tempo.md`. As execuções definitivas consumiram, cada uma, cerca de 29 milhões de tokens de entrada e 3,8 milhões de saída, em 5 a 5,5 horas.
