# Prompt G2 v1 (lote)

- modelo: gpt-5.6-luna (provedor: Azure OpenAI)
- autoconsistência: 1 amostra(s), método majority (com 1 amostra não há votação)
- rótulo no sistema: Cópia do v2 do G1
- criado em: 2026-10-14T07:33:57

## Mensagem de sistema

```
(vazia: nenhuma mensagem de sistema foi enviada)
```

## Etapa 1: análise em cadeia de raciocínio

```
Leia o documento e analise cada pergunta da lista, na ordem.

Para cada pergunta, escreva exatamente neste formato:

N. <rótulo da pergunta>
Trecho: "<citação literal do documento que sustenta a resposta>" (ou: nenhum trecho encontrado)
Raciocínio: <uma ou duas frases aplicando a orientação da pergunta ao trecho>
Resposta provisória: <valor; nas perguntas de múltipla escolha, todas as opções aplicáveis>

Não use JSON nesta etapa. Não pule perguntas.

Documento:
{{document_text}}

Perguntas:
{{questions_block}}
```

## Etapa 2: resposta estruturada (JSON)

```
Com base na análise abaixo, dê a resposta final de cada pergunta.

Análise:
{{extracted_cot}}

Perguntas:
{{questions_block}}

Responda APENAS com um objeto JSON cujas chaves são os rótulos das perguntas exatamente como aparecem acima e cujos valores são a resposta.
- Quando a pergunta trouxer valores permitidos, use um deles literalmente.
- Nas perguntas de múltipla escolha, o valor é uma lista JSON com todas as opções aplicáveis.
- Quando a orientação da pergunta indicar o valor a usar na ausência de informação (ex.: "se não houver informação, assinalar não"), use esse valor, não null.
- Use null apenas quando a pergunta não se aplicar (ex.: depende de outra resposta que a exclui).
Sem texto fora do JSON.
```
