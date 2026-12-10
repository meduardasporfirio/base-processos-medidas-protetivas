# 10. Limitações e ameaças à validade

Cada item indica o efeito esperado sobre os resultados e, quando possível, a mitigação. As referências de código são da data da extração.

## 10.1 Ameaças centrais

1. **Desenvolvimento no treino, teste pequeno.** As orientações foram refinadas olhando as divergências no conjunto de treino, o que tende a deixar os índices de treino otimistas. O conjunto de teste foi avaliado uma única vez, depois de congelar os projetos (18/10/2026), e confirmou o desempenho (média de 0,936 no teste combinado contra 0,923 no treino combinado; 4 de 92 perguntas com queda além da margem, número compatível com o acaso). Mas o teste tem só 32 processos com gold (20 no G1 e 12 no G2), em geral 15 a 30 pares por pergunta, e não é totalmente independente: as análises de concordância entre anotadoras que orientaram a redação de algumas perguntas incluíram as anotações dos processos de teste. A divisão foi sorteada antes e não foi alterada; o congelamento e a trava do questionário foram aplicados diretamente no banco (itens 5 e 6).
2. **Amostra pequena de gold.** 55 processos com gold no treino do G1 e 63 no G2. Muitas perguntas condicionais têm menos de 30 pares, e algumas menos de 10. *Efeito:* intervalos largos (os CSVs trazem o intervalo de Wald; valores com menos de 5 pares são suprimidos). *Mitigação:* interpretar por conjunto de perguntas e priorizar as de maior n.
3. **Gold das seções repetíveis é mais fácil.** Sem adjudicação, o gold existe só onde as anotadoras concordaram numa instância única. *Efeito:* acurácia possivelmente inflada nessas 64 perguntas.
4. **O gold humano tem erros e limites.** A concordância entre anotadoras é moderada (alfa médio de [[iaa_G1_alfa_media]] no G1 e [[iaa_G2_alfa_media]] no G2). Parte do "erro" da LLM é ambiguidade da pergunta, e em algumas perguntas o próprio gold é incompleto (por exemplo, a pergunta sobre comportamentos do agressor: as anotadoras só marcaram quando havia formulário de risco, embora a orientação mande usar também o BO e os depoimentos, o que subestima a acurácia da LLM).
5. **Imutabilidade do prompt não é imposta.** A marcação de prompt imutável é só um sinalizador; nada no código impede criar novas versões depois do congelamento. Registrar fora do sistema qual versão foi usada em cada avaliação.
6. **Divisão treino/teste sem semente.** O sorteio não é reproduzível e pode ser alterado depois do congelamento (a alocação não verifica o congelamento).

## 10.2 Limitações do instrumento e do processo

7. **Instrumento sem versionamento formal.** Existe uma única versão, editada no lugar; só há backup das orientações a partir de 14/10/2026. As execuções intermediárias misturam versões; só as definitivas (17/10/2026) usam o instrumento atual por inteiro.
8. **Conversões do gold depois da anotação** (dependência econômica e Q157), documentadas e com backup, mas que alteram o dado humano original.
9. **Dois grupos de anotadoras em amostras diferentes** (G1 e G2): as diferenças entre projetos misturam amostra, anotadoras e variabilidade da LLM.
10. **Análise de documentos sem verificação de integridade da extração.** O texto vem de extração automática com OCR; erros de OCR podem afetar a LLM e não afetam as humanas (que veem o PDF).

## 10.3 Limitações das métricas e da LLM

11. **Intervalo de confiança sem o erro da LLM.** O termo do erro do modelo prevê preenchimento, mas nunca é usado; o intervalo é de Wald (impreciso com n pequeno).
12. **Sem correção para comparações múltiplas** entre perguntas.
13. **Variação entre execuções.** Sem temperatura fixa e com uma amostra por chamada, a mesma pergunta pode variar entre execuções (por exemplo, a pergunta sobre testemunhas passou de 0,95 para 0,83 entre duas execuções sem mudança de texto). A autoconsistência está implementada e não foi usada.
14. **Modelo único.** Os resultados valem para um modelo e uma implantação; trocar o modelo exige nova validação.
15. **A acurácia ignora a não aplicabilidade.** Respostas nulas da LLM (condicionais) e erros de interpretação ficam fora; os números de nulos e erros estão nos CSVs.
16. **Concordância humana calculada sobre todas as atribuições concluídas do questionário**, sem excluir a atribuição de prática e incluindo o conjunto de teste; a plataforma não implementa o kappa de Fleiss.
17. **Comparações entre múltipla escolha humana e da LLM** usam medidas diferentes (alfa MASI contra Jaccard).

## 10.4 Limitações de infraestrutura

18. Credenciais de LLM guardadas em texto puro no banco da plataforma (no Fabric, usar cofre de segredos).
19. Arquivos dos processos em disco local (no Fabric, usar o armazenamento do lakehouse).
20. A plataforma só registra custo para o provedor OpenRouter; para o Azure registra tokens e chamadas.
21. Processos sem texto extraído são "não avaliados"; nos corpora desta pesquisa houve 0.
