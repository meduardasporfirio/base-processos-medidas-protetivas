# Prompt G1 v1 (pergunta única)

- modelo: gpt-5.6-luna (provedor: Azure OpenAI)
- autoconsistência: 1 amostra(s), método majority (com 1 amostra não há votação)
- rótulo no sistema: (sem rótulo)
- criado em: 2026-10-07T18:10:38

## Mensagem de sistema

```
(vazia: nenhuma mensagem de sistema foi enviada)
```

## Etapa 1: análise em cadeia de raciocínio

```
Você analisa processos sobre medida protetiva de urgência. Leia o documento e, para cada
pergunta da lista, registre o raciocínio e o trecho do documento que sustenta
a resposta. Não responda ainda em formato final.

Documento:
{{document_text}}

Perguntas:
{{questions_block}}
Prompt estruturado:


Com base na análise abaixo, responda às perguntas.

Análise:
{{extracted_cot}}

Perguntas:
{{questions_block}}

Responda APENAS com um objeto JSON cujas chaves são os rótulos das perguntas
exatamente como aparecem acima e cujos valores são a resposta. Quando a
pergunta trouxer valores permitidos, use um deles literalmente. Se o documento
não permitir responder, use null. Sem texto fora do JSON.
```

## Etapa 2: resposta estruturada (JSON)

```
Com base na análise abaixo, responda às perguntas.

Análise:
{{extracted_cot}}

Perguntas:
{{questions_block}}

Responda APENAS com um objeto JSON cujas chaves são os rótulos das perguntas
exatamente como aparecem acima e cujos valores são a resposta. Quando a
pergunta trouxer valores permitidos, use um deles literalmente. Se o documento
não permitir responder, use null. Sem texto fora do JSON.
```
