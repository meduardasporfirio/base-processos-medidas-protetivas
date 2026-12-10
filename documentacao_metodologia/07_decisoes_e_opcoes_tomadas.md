# 8. Decisões metodológicas e justificativas

As datas vêm do histórico de desenvolvimento (commits) e das tabelas de backup da plataforma. Onde a motivação não está registrada no sistema, ela aparece como **[CONFIRMAR]**.

## 8.1 Decisões de desenho

| Data | Decisão | Alternativa considerada | Justificativa |
|---|---|---|---|
| 31/03/2026 | Azure OpenAI como provedor de LLM nos projetos G1 e G2 | OpenAI direto, Anthropic, Gemini; o OpenRouter foi adicionado em 21/09/2026 para outros projetos | Contratação institucional do MPSP e controle do filtro de conteúdo e da residência dos dados **[CONFIRMAR]** |
| 04/04/2026 | Avaliação em lote: o prompt recebe um bloco de perguntas por chamada | Uma chamada por pergunta (modo ainda existente) | Reduz o número de chamadas e o reenvio do processo; o processo é enviado uma vez por bloco **[CONFIRMAR]** |
| 04/04/2026 | Duas etapas por bloco: análise em cadeia de raciocínio e depois JSON | Resposta direta em JSON | Separa o raciocínio auditável (trecho e justificativa) da resposta formal **[CONFIRMAR]** |
| 21/04/2026 | Divisão aleatória treino/teste (160/40), sem semente | Divisão estratificada ou com semente | Simplicidade; a falta de semente impede reproduzir o sorteio (ver limitações) |
| 17/07/2026 | Seções repetíveis no instrumento | Uma instância por seção | Processos com mais de uma vítima, autor ou relação |
| 14/10/2026 | LLM responde as seções repetíveis pela "pessoa principal"; o gold só existe com uma instância por anotadora | Avaliar instância a instância com pareamento | 95% a 99% dos processos têm uma instância por seção; evita definir pareamento entre instâncias |
| 09/10/2026 | Resposta `null` da LLM significa "não se aplica" e não conta como erro; pares com nulo saem das métricas | Contar `null` como erro | Perguntas condicionais respondidas como nulas inflavam a contagem de erros (496 erros falsos numa execução) |
| 09/10/2026 | Perguntas de texto livre fora das métricas | Similaridade textual | Respostas redigidas de formas diferentes não são comparáveis por igualdade |
| 13/10/2026 | Comparação sem distinção de maiúsculas, espaços e forma Unicode | Comparação literal | "não" e "Não" contavam como erro |
| 14/10/2026 | Autoconsistência (várias amostras e votação) implementada, mas não usada nas rodadas definitivas | Usar 3 a 5 amostras | Custo e tempo multiplicados pelo número de amostras **[CONFIRMAR]** |

## 8.2 Decisões sobre o gold

| Data | Decisão | Efeito |
|---|---|---|
| 14/10/2026 | Dependência econômica: "Não informado" convertido em "Não" nas anotações e adjudicações (G1: 43 anotações e 6 adjudicações; G2: 29 e 10) e no gold da execução; opção "Não informado" retirada | A orientação manda marcar "não" na ausência de declaração; o gold antigo discordava do próprio codebook e a LLM, correta, parecia errar (acurácia 0,46, depois 1,00) |
| 14/10/2026 | Q157 (interesse em demandas de família): "Não informado" unificado com "Não" (G1: 49 anotações e 18 adjudicações) | Concordância entre anotadoras sobe de cerca de 50% para cerca de 68%; confirmado pela coordenação |
| 14/10/2026 | Q159 (processos em varas de família) excluída da avaliação | Redundante com a Q82 e com baixa concordância; as respostas humanas foram preservadas |

Toda conversão do gold foi precedida de backup das linhas originais em tabelas do banco, e o relatório de concordância entre anotadoras foi recalculado depois.

## 8.3 Decisões sobre a redação das orientações

As orientações foram alteradas em ciclos, a partir da análise das divergências e com confirmação da coordenação (`../05_cronologia/ciclos_de_revisao_do_codebook.md` e `../02_instrumentos/evolucao_das_orientacoes.md`). Princípio adotado: **a orientação deve descrever o que as anotadoras de fato fizeram, quando o gold e a prática são consistentes; se o gold contradiz o texto, decide-se com a coordenação qual dos dois muda**. Principais alterações:

- Regras explícitas para a ausência de informação ("não" ou "não informado"), por pergunta.
- Remoção de cláusulas que pertenciam a outras perguntas.
- Definição das categorias de decisão ("deferiu parcialmente" = ao menos uma medida pedida negada ou não apreciada).
- Distinção entre atendimento de rotina e ajuda ao episódio de violência.
- Regra para varas identificadas só pelo número (competência cumulativa) e para processos distribuídos em duplicidade (fora do escopo).

## 8.4 Decisões de infraestrutura que afetam a validade

- Processos bloqueados pelo filtro de conteúdo do provedor são registrados como "não avaliados" e a execução continua; depois do ajuste do filtro (16/10/2026), os não avaliados foram reprocessados.
- Limite de 300 s por chamada e repetição em erros 5xx (16/10/2026).
- Execuções gravam o resultado a cada processo e podem ser retomadas.
- As execuções definitivas (17/10/2026) foram completas (160 processos) e usam todas as orientações vigentes, o que elimina a mistura de versões que as execuções anteriores continham.
