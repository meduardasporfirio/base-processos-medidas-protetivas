# Regras condicionais, seções repetíveis e perguntas derivadas

## Condições de exibição (G1)

Uma pergunta ou seção condicional só aparece à anotadora quando a condição é satisfeita (igualdade com o valor indicado; em perguntas de múltipla escolha, o valor precisa estar entre as opções marcadas). Para a LLM, as respostas de perguntas cuja condição não se cumpre são anuladas depois da resposta (valor nulo, "não se aplica"), com a mesma regra, aplicada em ordem de numeração para que condições encadeadas se propaguem. Pergunta de origem fora da avaliação não bloqueia a dependente.

### Seções

| Seção | Condição |
|---|---|
| Perguntas para estruturar o questionário | (sempre visível) |
| Identificação do fato | Q1 = Sim |
| Informações do BO | Q1 = Sim |
| Perfil sociodemográfico da vítima | Q1 = Sim |
| Perfil sociodemográfico do autor | Q1 = Sim |
| Dinâmica do relacionamento | Q1 = Sim |
| Caracterização do episódio concreto | Q1 = Sim |
| Histórico de escalada e reincidência | Q1 = Sim |
| Trâmite processual | Q1 = Sim |
| Outras demandas | Q1 = Sim |

### Perguntas

| Pergunta | Condição |
|---|---|
| Q2. Peça inaugural do processo | Q1 = Sim |
| Q3. Identificação da peça inaugural diferente de BO | Q2 = Petição |
| Q7. Identificação do país | Q6 = Outro |
| Q8. ESTADO (ou equivalente) | Q6 = Brasil |
| Q9. CIDADE | Q6 = Brasil |
| Q10. CEP | Q6 = Brasil |
| Q11. BAIRRO | Q6 = Brasil |
| Q12. LOGRADOURO | Q6 = Brasil |
| Q13. NÚMERO | Q6 = Brasil |
| Q14. Tipo de local | Q2 = Boletim de Ocorrência (BO) |
| Q15. Especificação do tipo de local | Q14 = Outro |
| Q16. Data em que o BO foi iniciado | Q2 = Boletim de Ocorrência (BO) |
| Q17. Tipos penais indicados no campo 'natureza da ocorrência' do BO | Q2 = Boletim de Ocorrência (BO) |
| Q18. Tipos penais indicados na peça inicial | Q2 = Petição |
| Q19. Delegacia que a vítima procurou para lavrar o BO | Q2 = Boletim de Ocorrência (BO) |
| Q20. Identificação da delegacia | Q19 = Outra |
| Q21. Modalidade de registro do BO | Q2 = Boletim de Ocorrência (BO) |
| Q22. A vítima compareceu pessoalmente ao plantão para realizar o BO? | Q2 = Boletim de Ocorrência (BO) |
| Q23. A vítima compareceu acompanhada de advogado? | Q22 = Sim |
| Q24. O autor da violência compareceu ao plantão durante a lavratura do BO? | Q2 = Boletim de Ocorrência (BO) |
| Q25. O autor da violência compareceu acompanhado de advogado? | Q24 = Sim |
| Q26. Cópia integral do relato do BO ou petição inicial. | Q2 = Boletim de Ocorrência (BO) |
| Q29. Especificação da(s) outra(s) MPU(s) solicitada(s) | Q28 = Outra |
| Q33. Especificação da nacionalidade da vítima | Q32 = Outro |
| Q36. Especificação das outras formas de ocupação | Q35 = Outras formas de ocupação |
| Q37. A vítima está/esteve abrigada em | Q35 = Está/esteve abrigada |
| Q38. Especificação de outras formas de situação de moradia | Q35 = Outro |
| Q39. Identificação do comunidade indígena, quilombola ou assentamento da vítima | Q35 = Assentada (MST/favela/etc) OU Q35 = Comunidade quilombola OU Q35 = Comunidade indígena |
| Q49. Tipo de doença diagnosticada da vítima | Q48 = Sim (informada no relato do BO) OU Q48 = Sim (informada no formulário de risco) OU Q48 = Sim (em outro documento) |
| Q50. Especificação da doença diagnosticada da vítima | Q49 = Outro |
| Q55. Especificação da nacionalidade do autor da violência | Q54 = Outro |
| Q58. Identificação do comunidade indígena, quilombola ou assentamento do autor | Q57 = Comunidade quilombola OU Q57 = Comunidade indígena OU Q57 = Assentado (MST/favela/etc) |
| Q59. Especificação da situação de moradia | Q57 = Outro |
| Q66. O autor da violência recebe algum auxílio ou benefício social? | Q65 = Sim (desempregado) OU Q65 = Sim (dificuldade financeira) OU Q65 = Sim (dificuldade de se manter no emprego) OU Q65 = Sim (sem mais informações) |
| Q67. Qual é a ocupação/emprego do autor da violência? | Q65 = Não OU Q65 = Sim (dificuldade financeira) OU Q65 = Sim (dificuldade de se manter no emprego) OU Q65 = Sim (sem mais informações) |
| Q69. Descrição do cargo de poder ou função pública do autor | Q68 = Sim |
| Q74. Tipo de vínculo romântico/sexual | Q73 = Romântico/sexual |
| Q75. Tipo do relacionamento | Q73 = Romântico/sexual |
| Q76. Tipo de vínculo de parentesco | Q73 = Parentesco |
| Q77. Tipo de vínculo trabalhista | Q73 = Trabalhista |
| Q78. Duração do vínculo entre vítima e autor da violência | Q73 = Romântico/sexual OU Q73 = Amizade OU Q73 = Possível envolvimento em atividade criminosa OU Q73 = Trabalhista OU Q73 = Sem relação íntima de afeto e que não se aplica a nenhuma anterior OU Q76 = Outro familiar por afinidade (sogro/sogra/genro/nora/cunhado/etc.) OU Q76 = Tutor/curador ou responsável legal |
| Q80. Número de filhos em comum | Q79 = Sim |
| Q82. Há conflitos de guarda, visita e/ou pensão alimentícia já existentes? | Q79 = Sim OU Q81 = Sim |
| Q97. A violência vicária foi praticada contra quem? | Q96 = Vicária |
| Q99. Violência física apontada no formulário de risco | Q98 = Sim (física) OU Q98 = Sim (ambas) |
| Q100. O relato do BO contém informações sobre violências físicas e/ou sexuais? | Q2 = Boletim de Ocorrência (BO) |
| Q101. A peça inaugural contém informações sobre violências físicas e/ou sexuais | Q2 = Petição |
| Q105. Identificação da arma utilizada | Q104 = Sim |
| Q106. Houve disparo de arma de fogo (tiro)? | Q105 = Sim |
| Q118. Identificação da vara | Q117 = Outra |
| Q122. Data da manifestação do MP | Q121 = A favor do deferimento OU Q121 = Contra o deferimento |
| Q127. Houve pedido de reconsideração? | Q125 = Indeferiu o pedido |
| Q128. Quem fez o pedido? | Q127 = Sim |
| Q129. Qual foi a decisão sobre a reconsideração | Q127 = Sim |
| Q130. Transcrição da segunda decisão | Q127 = Sim |
| Q131. Data da segunda decisão | Q127 = Sim |
| Q132. MPUs concedidas | Q129 = Deferiu o pedido OU Q129 = Deferiu parcialmente o pedido |
| Q133. Data da intimação do autor sobre a reconsideração | Q127 = Sim |
| Q134. MPUs concedidas | Q123 = Deferiu as MPUs solicitadas OU Q123 = Deferiu parcialmente as MPUs solicitas |
| Q136. Data do pedido de revogação pela vítima | Q135 = Sim |
| Q137. Manifestação do MP sobre o pedido de revogação | Q135 = Sim |
| Q138. Decisão sobre o pedido de revogação | Q135 = Sim |
| Q139. Transcrição da decisão sobre a revogação da MPU | Q135 = Sim |
| Q140. Data da decisão sobre a revogação da MPU | Q135 = Sim |
| Q142. Houve revogação por ausência de manifestação da vítima sobre a necessidade de ma | Q141 = Sim |
| Q143. Fundamentação da decisão que revogou a MPU sem pedido da vítima | Q141 = Sim |
| Q144. Data da decisão que revogou a MPU sem pedido da vítima | Q141 = Sim |
| Q146. Data do pedido de reinstauração da MPU | Q145 = Sim |
| Q147. Manifestação do MP sobre o pedido de reinstauração | Q145 = Sim |
| Q148. A MPU foi reinstaurada? | Q145 = Sim |
| Q149. Data da decisão sobre a reinstauração ou não da MPU | Q145 = Sim |
| Q150. Transcrição da decisão sobre a reinstauração da MPU | Q145 = Sim |
| Q155. Especificação das outras solicitações de MPU envolvendo direito de família | Q154 = Outros |
| Q158. Especificação das outras demandas de família | Q157 = Outros |

Total de perguntas condicionais: 74.

## Seções repetíveis

Nas seções marcadas como repetíveis, o questionário permite várias instâncias (por exemplo, mais de uma vítima, mais de um autor ou mais de uma relação). Cada instância é guardada com um índice próprio. Tratamento adotado:

- **Humanas:** cada anotadora registra as instâncias que identificar.
- **Adjudicação:** perguntas de seções repetíveis não passam pela fila de adjudicação.
- **Gold:** só existe quando cada anotadora registrou uma única instância e as duas concordaram.
- **LLM:** responde sobre a pessoa principal (a primeira mencionada no pedido de medida protetiva), conforme orientação acrescentada ao bloco de perguntas. Perguntas com o mesmo enunciado em seções diferentes (por exemplo "Há menção de que a parte é pessoa trans?" para vítima e autor) recebem o título da seção no rótulo, para as respostas não se sobrescreverem no JSON.

Seções repetíveis neste instrumento: Perfil sociodemográfico da vítima; Perfil sociodemográfico do autor; Dinâmica do relacionamento; Histórico de escalada e reincidência.

## Perguntas derivadas

A plataforma suporta perguntas calculadas pelo sistema a partir de outras respostas (por exemplo, distância em linha reta entre municípios, a partir de uma base de municípios), sem passar pela LLM. **Nenhuma pergunta dos instrumentos G1 e G2 usa esse recurso.**
