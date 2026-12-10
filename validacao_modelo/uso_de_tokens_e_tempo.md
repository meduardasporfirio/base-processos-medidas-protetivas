# Uso de tokens e tempo de execução

Registro de chamadas e tokens por execução (campo de uso da execução). **O Azure OpenAI não informa custo no registro da plataforma**; só as chamadas via OpenRouter trazem custo. Estimativa de custo deve ser feita com a tabela de preços vigente do deployment.

| Execução | Projeto | Duração | Processos | Chamadas | Tokens de entrada | Tokens de saída | Entrada por processo | Média de entrada por minuto |
|---|---|---|---|---|---|---|---|---|
| `703edd22` | G1 | 59h51 | 160 | 240 | 6.697.272 | 746.929 | 41.857 | 1.865 |
| `9eacb2b4` | G2 | 36h41 | 160 | 1431 | 34.014.636 | 4.190.099 | 212.591 | 15.448 |
| `9d927acc` | G1 | 5h31 | 160 | 1280 | 29.146.614 | 3.761.618 | 182.166 | 87.831 |
| `af6dd4ee` | G2 | 5h13 | 160 | 1280 | 29.162.888 | 3.795.778 | 182.268 | 93.132 |

Observação sobre cache de prompt: no G1 final, apenas 60.099 dos 29.146.614 tokens de entrada foram contabilizados como cache, embora o documento venha antes das perguntas no prompt (ordem que favorece o cache). Vale verificar no ambiente de produção se o cache está ativo, porque o texto integral do processo é reenviado quatro vezes (uma por bloco, na etapa de análise).
