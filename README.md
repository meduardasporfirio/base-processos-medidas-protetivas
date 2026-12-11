# base-processos-medidas-protetivas

Repositório vinculado à pesquisa “Entre números e vivências: demandas de família no caminho percorrido por mulheres no Judiciário para enfrentamento de situações de violência doméstica e familiar”, para documentação e disponibilização de informações sobre o conjunto de processos de pedidos de medidas protetivas de urgência utilizados no estudo.

Este repositório descreve como os dados da pesquisa foram produzidos, preservados e podem ser acessados, em atenção ao Plano de Gestão de Dados do projeto (FAPESP).

## O que está disponível aqui

Somente dados agregados. Não há, neste repositório nem em qualquer outro espaço público do projeto, texto de processo, número de processo, identificação de partes ou respostas individuais por processo.

| Pasta | Conteúdo |
|---|---|
| `resultados_agregados/` | Tabulação das respostas do questionário (29 perguntas da pesquisa e a decisão), em JSON e em tabelas legíveis; proporções com intervalo de confiança de 95% (Wilson); testes estatísticos; relatório descritivo e figuras |
| `instrumento_questionario/` | O questionário (livro de códigos) e os prompts usados na extração das respostas, com as regras condicionais |
| `validacao_modelo/` | Métricas agregadas da validação do modelo contra a dupla anotação humana (acurácia, kappa, concordância entre anotadoras), por pergunta |
| `documentacao_metodologia/` | Descrição do corpus, do processo de anotação, das métricas, das decisões tomadas e das limitações |
| `codigo/` | Scripts que geram as tabelas, o relatório e as figuras a partir da tabulação agregada |

## Origem e preservação dos dados

- **Fonte.** Processos de medidas protetivas de urgência da Lei Maria da Penha, com vítima mulher, do Tribunal de Justiça de São Paulo, coletados pelo MNI do e-SAJ. Os documentos originais tramitam sob segredo de justiça e contêm dados pessoais sensíveis.
- **Amostra analisada.** Amostra aleatória de processos ajuizados em 2025: 2.000 sorteados e avaliados, dos quais 1.929 estão no escopo da pesquisa.
- **Extração das respostas.** Um modelo de linguagem (`gpt-6-luna`, instrumento v3) respondeu ao questionário a partir do texto dos autos. O desempenho foi validado contra um conjunto anotado por duas pessoas (padrão-ouro), com a acurácia e a concordância por pergunta em `validacao_modelo/`. As respostas são classificações do modelo, e a acurácia varia entre as perguntas.
- **Guarda dos dados individuais.** Os PDFs, o texto extraído e as respostas por processo ficam em ambiente restrito da instituição responsável pelo tratamento, com acesso por credencial individual. Esses dados não são publicados.
- **Sigilo estatístico.** Contagens abaixo de 5 foram suprimidas e aparecem como `n<5` (ou “menos de 5”).

## Como acessar os dados

1. Resultados da pesquisa: estão nesta pasta `resultados_agregados/`, abertos a quem tiver acesso ao repositório. O arquivo `tabulacao_producao_gpt6luna_v3_amostra_2025.json` traz todas as frequências e cruzamentos; `tabelas.md` os apresenta por pergunta.
2. Dados individuais (processos e respostas por processo): não são disponibilizados, por força do segredo de justiça e da Lei Geral de Proteção de Dados (Lei n. 13.709/2018). Pedidos de acesso para fins de pesquisa devem ser dirigidos à pesquisadora responsável e à instituição que detém os autos, que avaliarão a base legal e as condições de uso.

## Reprodutibilidade

As tabelas e figuras de `resultados_agregados/` são geradas a partir da tabulação agregada:

- `codigo/tabelas_maria_eduarda.py` e `codigo/interesses_criminal_familia.py` montam as tabelas em Markdown;
- `codigo/analise_descritiva.R` (R, tidyverse e ggplot2) gera as figuras, as proporções com intervalo de confiança e os testes;
- `codigo/montar_relatorio.py` monta o relatório descritivo.

A etapa que lê as respostas individuais (que produz a tabulação) depende do ambiente restrito e não é reproduzível a partir deste repositório. As demais etapas partem do JSON agregado.

## Versão e data

Dados agregados de 29/11/2026 (amostra aleatória de 2025 completa, 1.929 processos no escopo).

## Informações complementares

- Para dúvidas, solicitações de informações ou pedidos de acesso aos materiais disponibilizados neste repositório, entre em contato pelo e-mail: maria.porfirio@usp.br
- Os resultados da pesquisa aqui apresentados integram projeto maior desenvolvido pela FDRP/USP em parceria com o MPSP (Termo de cooperação técnica MPSP n° 32/2025)
