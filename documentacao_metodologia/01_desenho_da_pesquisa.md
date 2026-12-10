# 1 e 2. Contexto, problema e desenho do estudo

## 1.1 Contexto

A pesquisa analisa processos de pedidos de medidas protetivas de urgência (MPU) com base na Lei n. 11.340/2006 (Lei Maria da Penha) no Tribunal de Justiça de São Paulo. Foi desenvolvida pelo laboratório LabPed da Faculdade de Direito de Ribeirão Preto da USP, em parceria com o Ministério Público do Estado de São Paulo [CONFIRMAR: instrumento formal da parceria e número de protocolo]. A plataforma LegalAnno, construída para o projeto, concentra a anotação humana, o cálculo da concordância entre anotadoras, a adjudicação das divergências e a avaliação de uma LLM.

## 1.2 Problema e objetivos

Codificar manualmente variáveis jurídicas em milhares de processos é lento e caro. O objetivo é verificar em que medida uma LLM consegue reproduzir, variável a variável, a codificação humana de referência, e usar essa validação para decidir se e como aplicá-la ao acervo completo.

Perguntas de pesquisa que o desenho permite responder:

1. Para cada variável do livro de códigos, qual é a coincidência entre as respostas da LLM e o gold humano?
2. Essa coincidência acompanha a confiabilidade entre as próprias codificadoras (a clareza da variável)?
3. Que ajustes de redação do livro de códigos aumentam a coincidência?

## 2.1 Corpus

- 200 processos de MPU do TJSP, ajuizados entre 2015 e 2026, em 116 unidades de origem distintas (distribuição por ano em `../03_resultados_agregados/cobertura_e_perdas.md`).
- Critérios de seleção da amostra: **[CONFIRMAR]** (descrever como os processos foram escolhidos, o período e o que foi excluído).
- Os processos são públicos para as partes, mas tramitam sob segredo de justiça (ver `10_etica_lgpd_sigilo.md`).
- O texto foi extraído dos PDFs de cada processo: texto nativo (pdfplumber), com PyMuPDF como alternativa e reconhecimento óptico de caracteres (Tesseract, português e inglês, 200 DPI) nas páginas que são imagem. O texto integral, sem resumo nem truncamento, é a entrada da LLM.
- Tamanho do texto extraído: mediana de 81.465 caracteres, percentil 90 de 172.011, percentil 99 de 335.472, máximo de 718.482.

## 2.2 Projetos G1 e G2 e divisão treino e teste

O mesmo corpus foi carregado em dois projetos da plataforma, "Classificação Final G1" e "Classificação Final G2", com o **mesmo questionário** (idêntico em enunciados, tipos, opções, orientações e condições; ver `../02_instrumentos/diferencas_G1_G2.md`) e o mesmo prompt. A diferença está na anotação humana:

- **Cada projeto anotou um subconjunto diferente de 75 processos** (G1: 75; G2: 75), por duas anotadoras por processo. Apenas 1 processo foi anotado nos dois projetos. No conjunto, 149 processos distintos têm gold.
- Os 200 processos foram divididos pela plataforma em 160 de treino e 40 de teste, por sorteio sem semente fixa, igual nos dois projetos.
- Processos com gold no treino: 55 (G1) e 63 (G2). No teste: 20 (G1) e 12 (G2).
- Os demais processos de cada projeto não têm anotação humana. A LLM os processa, mas eles não entram nas métricas.

Por isso, G1 e G2 devem ser lidos como **duas amostras independentes de validação**, não como repetições. Diferenças entre eles refletem a composição das amostras, as anotadoras e a variabilidade da LLM.

## 2.3 Visão geral do pipeline

1. Carga dos processos e extração do texto.
2. Construção do livro de códigos (questionário) e revisão iterativa com a coordenação.
3. Dupla codificação humana de um subconjunto de processos.
4. Cálculo da concordância entre anotadoras e adjudicação das divergências, que produz o gold.
5. Codificação dos processos pela LLM (duas chamadas por bloco de até 40 perguntas).
6. Validação: pareamento das respostas da LLM com o gold e cálculo das métricas por pergunta.
7. Análise das divergências e revisão das orientações do livro de códigos; retorno às etapas 5 e 6.

## 2.4 Equipe (sem identificação)

Coordenação da pesquisa (2 coordenadores no G1 e 1 no G2), 4 anotadoras com atribuições concluídas no G1 e 3 no G2, e uma adjudicadora por projeto. Treinamento e período de anotação: **[CONFIRMAR]**.
