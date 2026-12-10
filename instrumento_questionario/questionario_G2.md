# Questionário e livro de códigos: Classificação Final G2

Versão do questionário: 1 (ativa). Total: 159 perguntas em 10 seções.

Este arquivo reproduz o instrumento exatamente como estava no sistema na data da extração, depois dos ajustes descritos em `evolucao_das_orientacoes.md`. As orientações são o texto entregue às anotadoras e, no mesmo formato, à LLM (campo "Orientação" do bloco de perguntas).

Legenda: **repetível** = a seção pode ter várias instâncias (várias vítimas, autores ou relações); **fora da avaliação** = a pergunta não vai à LLM nem entra nas métricas, mas as respostas humanas foram preservadas; **condição** = a pergunta só aparece quando a condição é satisfeita.

## Seção 0: Perguntas para estruturar o questionário

### Q1. O processo está no escopo?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Observar se o processo se trata de concessão de medida protetiva de urgência em caso de violência doméstica e familiar contra a mulher. Não está no escopo desta pesquisa se for caso de aplicação apenas da Lei Henry Borel, mas não da Lei Maria da Penha. Não está no escopo se não houver MPU ou se houver erro de classificação por parte de algum ente judiciário. Se o processo estiver incompleto, mas for possível determinar se está no escopo, considere que sim e anote o que for possível. Considere também fora do escopo o processo distribuído em duplicidade, em que a decisão informa que já existe outro processo julgando o mesmo pedido e extingue a ação, pois quase não traz informação.

### Q2. Peça inaugural do processo

- tipo: categórica (uma opção) | obrigatória | condição: Q1 = Sim
- opções:
  - Boletim de Ocorrência (BO)
  - Petição
- orientação:

  > Verifique qual foi a peça que deu origem ao processo, aquela que apresentou o pedido de medida protetiva. Considere que aquilo que não é um BO é uma petição.

### Q3. Identificação da peça inaugural diferente de BO

- tipo: texto livre | obrigatória | condição: Q2 = Petição
- orientação:

  > Em caso de não ser um BO, indique qual foi a peça que deu origem ao processo e quem foi o órgão, instituição ou parte que tenha protocolado

## Seção 1: Identificação do fato

*condição de exibição da seção: Q1 = Sim*

### Q4. Duração da violência descrita

- tipo: múltipla escolha | obrigatória
- opções:
  - Episódio
  - Continuada
- orientação:

  > Ao responder que há um episódio narrado, considere se há um evento específico sendo narrado na inicial do processo, com data e local específico, dinâmica com começo, meio e fim. Sobre a violência continuada, considere os relatos, formulário de risco e qualquer outro documento que apareça que há violências anteriores que caracterizam mais do que só um episódio narrado.

### Q5. Data da ocorrência/do fato

- tipo: data | obrigatória
- orientação:

  > Copiar a data dos fatos, informada no boletim de ocorrência ou documento inicial. Caso não haja a data do fato, mas haja alguma informação parcial, colocar a data mais tarde possível para as informações contidas (ex: se estiver no processo que foi em fev de 2019, colocar 28/02/2019). Caso não haja nenhuma informação, responda 09/09/9999.

### Q6. País do local da ocorrência

- tipo: categórica (uma opção) | opcional | valor padrão: Brasil
- opções:
  - Brasil
  - Outro
- orientação:

  > Selecionar se o país do local da ocorrência indicado na inicial é no Brasil ou não. Brasil será considerado como default.

### Q7. Identificação do país

- tipo: texto livre | opcional | condição: Q6 = Outro
- orientação:

  > Se o país não for o Brasil, escreva-o por extenso, em caixa alta (ex.: PORTUGAL)

### Q8. ESTADO (ou equivalente)

- tipo: categórica (uma opção) | obrigatória | valor padrão: São Paulo (SP) | condição: Q6 = Brasil
- opções:
  - São Paulo (SP)
  - Acre (AC)
  - Alagoas (AL)
  - Amapá (AP)
  - Amazonas (AM)
  - Bahia (BA)
  - Ceará (CE)
  - Distrito Federal (DF)
  - Espírito Santo (ES)
  - Goiás (GO)
  - Maranhão (MA)
  - Mato Grosso (MT)
  - Mato Grosso do Sul (MS)
  - Minas Gerais (MG)
  - Pará (PA)
  - Paraíba (PB)
  - Paraná (PR)
  - Pernambuco (PE)
  - Piauí (PI)
  - Rio de Janeiro (RJ)
  - Rio Grande do Norte (RN)
  - Rio Grande do Sul (RS)
  - Rondônia (RO)
  - Roraima (RR)
  - Santa Catarina (SC)
  - Sergipe (SE)
  - Tocantins (TO)
- orientação:

  > São Paulo será considerado por default.

### Q9. CIDADE

- tipo: texto livre | obrigatória | condição: Q6 = Brasil
- orientação:

  > Escrever apenas o  nome da cidade, em caixa alta, exatamente como constar no BO. Não mude acentos gráficos, cedilhas nem corrija a grafia, deixe exatamente como na peça onde conste a informação.  Se não constar a informação, escreva “NÃO INFORMADO”, em caixa alta e com o til. Não assuma que o local seja a residência da vítima se isso não estiver explícito, mas pode assumir que a violência ocorreu na residência do casal se houver esse endereço. Se houver o mesmo endereço em locais diferentes, priorizar a informação mais completa (ex.: se houver S.PAULO e SÃO PAULO, priorizar: SÃO PAULO).

### Q10. CEP

- tipo: numérica | obrigatória | condição: Q6 = Brasil
- orientação:

  > Copie os números como informado. Caso não informado, complete com 99999-999. Não assuma que o local seja a residência da vítima se isso não estiver explícito, mas pode assumir que a violência ocorreu na residência do casal se houver esse endereço

### Q11. BAIRRO

- tipo: texto livre | opcional | condição: Q6 = Brasil
- orientação:

  > Escrever apenas o  nome do bairro, em caixa alta, exatamente como constar. Não mude acentos gráficos, cedilhas nem corrija a grafia, deixe exatamente como na peça onde conste a informação. Se não constar a informação, escreva “NÃO INFORMADO”, em caixa alta e com o til. Não assuma que o local seja a residência da vítima se isso não estiver explícito, mas pode assumir que a violência ocorreu na residência do casal se houver esse endereço

### Q12. LOGRADOURO

- tipo: texto livre | obrigatória | condição: Q6 = Brasil
- orientação:

  > Escrever apenas o  nome do logradouro, em caixa alta, exatamente como constar. Não mude acentos gráficos, cedilhas nem corrija a grafia, deixe exatamente como na peça onde conste a informação. Se não constar a informação, escreva “NÃO INFORMADO”, em caixa alta e com o til. Não assuma que o local seja a residência da vítima se isso não estiver explícito, mas pode assumir que a violência ocorreu na residência do casal se houver esse endereço

### Q13. NÚMERO

- tipo: texto livre | opcional | condição: Q6 = Brasil
- orientação:

  > Informe o número da residência. Se não constar a informação, escreva “NÃO INFORMADO”, em caixa alta e com o til. Não assuma que o local seja a residência da vítima se isso não estiver explícito, mas pode assumir que a violência ocorreu na residência do casal se houver esse endereço

### Q14. Tipo de local

- tipo: categórica (uma opção) | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- opções:
  - Via pública
  - Residência-casa
  - Restaurante e Afins - Bar/Botequim
  - Local de trabalho
  - Saúde - Posto de Saúde
  - Internet - Whatsapp
  - Outro
- orientação:

  > Pode estar indicado no relato do BO ou documentos policiais anexos, se não indicado expressamente, selecionar a melhor descrição para o local indicado como local dos fatos. Copie exatamente como constam no documento de onde forem tirados os tipos.Coloque ; separando cada tipo mencionado. No caso do BO, mantenha as linhas puladas como estão e apenas acrescente ; no final dos tipos mencionados.

### Q15. Especificação do tipo de local

- tipo: texto livre | opcional | condição: Q14 = Outro
- orientação:

  > Especificação do tipo de local - se houver BO, copiar exatamente o que há no campo “tipo de local”. Manter maiúsculas e minúsculas exatamente como estão no BO, Manter tudo escrito na mesma linha.

### Q16. Data em que o BO foi iniciado

- tipo: data | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- orientação:

  > Colocar a data que consta como “iniciado” no cabeçalho do BO.

### Q17. Tipos penais indicados no campo 'natureza da ocorrência' do BO

- tipo: texto livre | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- orientação:

  > Copie e cole literalmente a forma como a autoridade policial tipificou os fatos narrados no campo "natureza da ocorrência". Use ; como marcador para separar os crimes indicados. Se houver qualquer outro ponto e vírgula naquilo que foi colocado, retire.

### Q18. Tipos penais indicados na peça inicial

- tipo: texto livre | obrigatória | condição: Q2 = Petição
- orientação:

  > Se a petição informar algum tipo penal específico, copie as frases como estão. Deixe cada expressão em uma linha diferente (dê enter). Delete as tocas de linha que façam com que uma mesma expressão esteja e duas linhas diferentes sem necessidade. Só indicar se houver explícito e o advogado indicar os tipos penais com os artigos referentes a eles.

## Seção 2: Informações do BO

*condição de exibição da seção: Q1 = Sim*

### Q19. Delegacia que a vítima procurou para lavrar o BO

- tipo: categórica (uma opção) | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- opções:
  - Polícia Civil
  - Da mulher
  - DDM Online
  - Outra especializada
  - Outra
- orientação:

  > Informação contida no BO, importante checar o campo "dependência" na primeira folha do BO, logo abaixo do cabeçalho. A informação pode estar contida ao longo do texto, estará junto do começo do preenchimento da primeira edição do BO. Se estiver preenchido por um escrevente, não é DDM Online.  O Espírito da questão é entender o lugar/instituição que a vítima buscou para realizar o BO e as condições de acesso que ela encontrou. Se estiver sem informações mais específicas a serem anotadas no campo de dependência, mas houver informação no cabeçalho de que se trata de Polícia Civil, anotar "Polícia Civil"

### Q20. Identificação da delegacia

- tipo: texto livre | opcional | condição: Q19 = Outra
- orientação:

  > Informação normalmente contida no BO, mas pode estar em outros documentos

### Q21. Modalidade de registro do BO

- tipo: categórica (uma opção) | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- opções:
  - Presencial
  - Online
- orientação:

  > Informação normalmente contida no BO, mas pode estar em outros documentos. No texto do BO estará escrito se houve comparecimento. Em caso de relato digital o relato aparece ipsis litteris o texto escrito pela vítima após :, normalmente em primeira pessoa. No documento “qualificação da parte” costuma conter essa informação também. Considere a possibilidade de erros humanos (typos) como mais em opções de preenchimento com menor demanda de informações.  Em casos de informações conflitantes no próprio BO, prefira informações digitadas/escritas.

### Q22. A vítima compareceu pessoalmente ao plantão para realizar o BO?

- tipo: booleana (sim/não) | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- orientação:

  > Informação normalmente contida no BO, mas pode estar em outros documentos. No texto do BO estará escrito se houve comparecimento. Em caso de relato digital o relato aparece ipsis litteris o texto escrito pela vítima após, normalmente em primeira pessoa. No documento “qualificação da parte” costuma conter essa informação também. Considere a possibilidade de erros humanos (typos) como mais em opções de preenchimento com menor demanda de informações.  Em casos de informações conflitantes no próprio BO, prefira informações digitadas/escritas.

### Q23. A vítima compareceu acompanhada de advogado?

- tipo: booleana (sim/não) | opcional | condição: Q22 = Sim
- orientação:

  > Informação normalmente contida no BO, mas pode estar em outros documentos. No texto do BO estará escrito se houve comparecimento. Em caso de relato digital o relato aparece ipsis litteris o texto escrito pela vítima após, normalmente em primeira pessoa. No documento “qualificação da parte” costuma conter essa informação também. Considere a possibilidade de erros humanos (typos) como mais em opções de preenchimento com menor demanda de informações.  Em casos de informações conflitantes no próprio BO, prefira informações digitadas/escritas.

### Q24. O autor da violência compareceu ao plantão durante a lavratura do BO?

- tipo: booleana (sim/não) | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- orientação:

  > Informação normalmente contida no BO, mas pode estar em outros documentos. No texto do BO estará escrito se houve comparecimento. Em caso de relato digital o relato aparece ipsis litteris o texto escrito pela vítima após :, normalmente em primeira pessoa. No documento “qualificação da parte” costuma conter essa informação também. Considere a possibilidade de erros humanos (typos) como mais em opções de preenchimento com menor demanda de informações.  Em casos de informações conflitantes no próprio BO, prefira informações digitadas/escritas.

### Q25. O autor da violência compareceu acompanhado de advogado?

- tipo: booleana (sim/não) | opcional | condição: Q24 = Sim
- orientação:

  > Informação normalmente contida na folha de qualificação, mas pode estar em outros documentos

### Q26. Cópia integral do relato do BO ou petição inicial.

- tipo: texto livre | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- orientação:

  > Copiar o texto do relato contido no BO integralmente. Caso a peça inicial não seja um BO, copiar o texto da peça inicial que contenha a narrativa dos fatos, podendo ser a peça inteira em caso de pedido de advogado ou defensor. Não apague as linhas puladas ao copiar o texto ou realize quaisquer outras modificações. Se o texto tiver mais de uma página, não copie a página seguinte na mesma linha da última linha da página anterior, dê um enter. Não copie números de páginas ou informações de cabeçalho e rodapé. Não copie a assinatura do documento, apenas o local e a data. Copiar desde de “1º edição…” até “solução: (texto)” nos textos dos BOs. Não copie números de telefone, caso esteja no corpo do BO, copie o contexto, delete apenas o número ou outra informação de contato e deixe em branco.

### Q27. Consta relatório de avaliação de risco junto ao pedido?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
- orientação:

  > Observar se foi anexado documento sob o nome "formulário de risco" junto com o BO na abertura dos autos. O formulário de risco não é a mesma coisa que o questionário de atendimento policial em que consta a representação para pedido de MPU.

### Q28. MPUs solicitadas

- tipo: múltipla escolha | obrigatória
- opções:
  - Afastamento do agressor do lar/domicilio ou local de convivência com a ofendida
  - Suspensão da posse ou restrição do porte de armas; com comunicação ao órgão competente; nos termos da Lei 10.826 de 22.12.03.
  - Proibição de aproximação do agressor da ofendida; de seus familiares e das testemunhas; fixando o limite mínimo de distância entre estes e o agressor
  - Proibição de contato com a ofendida; seus familiares e testemunhas; por qualquer meio de comunicação
  - Proibição do agressor de frequentar lugares a fim de preservar a integridade física e psicológica da ofendida; dentre os quais o local de trabalho da vítima; sito ao local acima declinado
  - Restrição ou suspensão das visitas do agressor
  - Determinação de prestação de alimentos provisionais ou provisórios
  - Encaminhamento da ofendida e seus dependentes a programa oficial ou comunitário de proteção ou atendimento
  - Recondução da ofendida ao respectivo domicilio; após o afastamento do agressor
  - Solicita a requerente a guarda do(s) filho(s)
  - Determinar a separação de corpos
  - Restituição de bens indevidamente subtraídos pelo agressor a ofendida
  - Proibição temporária para celebração de atos e contratos de compra e venda e locação de propriedade em comum; salvo expressa autorização judicial
  - Suspensão das procurações conferidas pela ofendida ao agressor
  - Prestação de caução provisória; mediante deposito judicial; por perdas e danos materiais decorrentes da prática de violência domestica familiar contra a ofendida
  - Comparecimento do agressor a programas de recuperação e reeducação
  - Acompanhamento psicossocial do agressor; por meio de atendimento individual
  - Não especificada
  - Outra
- orientação:

  > Responda todas medidas de proteção solicitadas pela vítima, o que pode aparecer explicitamente no formulário de risco ou questionário de atendimento e implicitamente no relato do BO, quando houver descrição precisa do pedido formulado pela vítima. Não é necessário que todas as informações venham de uma mesma fonte documental, marque todas as medidas solicitadas ao longo do auto analisado. Verifique quais medidas foram solicitadas pela mulher no ato de entrar com o pedido e também se o Ministério Público, em sua manifestação, solicitou alguma outra.

### Q29. Especificação da(s) outra(s) MPU(s) solicitada(s)

- tipo: texto livre | opcional | condição: Q28 = Outra
- orientação:

  > Copie exatamente como consta o pedido de outra MPU por parte da vítima, mesmo que ela não use o termo “medida protetiva”, desde que conste qualquer pedido para o juízo que tenha como intenção a sua segurança. Não apague as linhas puladas ao copiar o texto ou realize quaisquer outras modificações. Se o texto tiver mais de uma página, não copie a página seguinte na mesma linha da última linha da página anterior, dê um enter. Não copie números de páginas ou informações de cabeçalho e rodapé.

## Seção 3: Perfil sociodemográfico da vítima

*seção repetível; condição de exibição da seção: Q1 = Sim*

### Q30. Idade da vítima (anos completos)

- tipo: numérica | obrigatória
- orientação:

  > Os dados costumam estar no BO ou na folha de qualificação. Pode ser necessário calcular com base na data de nascimento e na data de início do BO. Se não houver a informação, responda 9999. Se houver informações conflitantes, considere como mais relevante a informação fornecida pela própria parte, seja em documento policial ou em peça de advogado. Peças de advogados ou da defensoria pública devem ser consideradas as mais relevantes para responder esse quesito. A ficha de antecedentes deve ser considerada o documento de menor interesse, junto com documentos de órgãos públicos de registro ou da Receita Federal.

### Q31. Faixa etária da vítima

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Criança (0–11 anos)
  - Adolescente (12–17 anos)
  - Adulta (18–59 anos)
  - Idosa (60 anos ou mais)
  - Não informado
- orientação:

  > Responder com base na idade da vítima.

### Q32. Nacionalidade da vítima

- tipo: categórica (uma opção) | obrigatória | valor padrão: Brasil
- opções:
  - Brasil
  - Outro
- orientação:

  > Procure nos documentos pela informação, podendo constar como o nome do país ou como o adjetivo (ex: brasileira ou Brasil). Geralmente a informação está na folha de qualificação. Caso não haja informação sobre nacionalidade, mas a parte tenha CPF, considere como Brasil.

### Q33. Especificação da nacionalidade da vítima

- tipo: texto livre | obrigatória | condição: Q32 = Outro
- orientação:

  > Escrever o nome do país em CapsLock. Se houver informação de que a parte é estrangeira, mas não de país de origem, escreva "NÃO INFORMADO"

### Q34. Raça/cor/etnia da vítima

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Branca
  - Preta
  - Parda
  - Amarela
  - Indígena
  - Albina
  - Não informado
- orientação:

  > Procurar em todos os documentos pela informação, mas geralmente consta na folha de qualificação. Em hipótese alguma assuma a raça da parte com base em imagens ou em contexto, apenas considere informações explícitas. Se houver informações conflitantes, considere como mais relevante a informação fornecida pela própria parte, seja em documento policial ou em peça de advogado. Peças de advogados ou da defensoria pública devem ser consideradas as mais relevantes para responder esse quesito. A ficha de antecedentes deve ser considerada o documento de menor interesse, junto com documentos de órgãos públicos de registro ou da Receita Federal.

### Q35. Situação de moradia da vítima

- tipo: múltipla escolha | obrigatória
- opções:
  - Própria
  - Alugada
  - De favor
  - Assentada (MST/favela/etc)
  - Outras formas de ocupação
  - Está/esteve abrigada
  - Comunidade quilombola
  - Comunidade indígena
  - Não informado
  - Outro
- orientação:

  > Procure no formulário de risco, nos relatos, em certidões de oficial de justiça e quaisquer outros documentos pertinentes pela informação. Não realize inferências, se a informação não estiver clara, assinale “não informado”. Se constar mais uma informação, assinale todas, independente de qual a situação atual (ex: morava de favor junto com o autor, ficou abrigada na casa da tia e agora está alugando um apartamento; nesse caso marque “de favor”, “está/esteve abrigada” e “alugada”). Leve literalmente o que estiver informado, não realize inferências. (ex: se a pessoa disser “de favor”, mas parecer que ela está abrigada, responda “de favor”). Siga o documento. Utilizar a situação de moradia mais informada mais recentemente no decurso do processo.

### Q36. Especificação das outras formas de ocupação

- tipo: texto livre | obrigatória | condição: Q35 = Outras formas de ocupação
- orientação:

  > Copie e cole exatamente onde consta e como consta a informação de moradia da parte. Não realize inferências. Se não houver mais informações, escreva “NÃO INFORMADO” em caixa alta.

### Q37. A vítima está/esteve abrigada em

- tipo: múltipla escolha | obrigatória | condição: Q35 = Está/esteve abrigada
- opções:
  - Casa de familiares
  - Casa de amigo(a)
  - Instituições de acolhimento
  - Outras formas de abrigamento/local não especificado
- orientação:

  > Copie e cole exatamente onde consta e como consta a informação de moradia da parte. Não realize inferências. Se não houver mais informações, escreva “NÃO INFORMADO” em caixa alta.

### Q38. Especificação de outras formas de situação de moradia

- tipo: texto livre | obrigatória | condição: Q35 = Outro
- orientação:

  > Copie e cole exatamente onde consta e como consta a informação de moradia da parte. Não realize inferências. Se não houver mais informações, escreva “NÃO INFORMADO” em caixa alta.

### Q39. Identificação do comunidade indígena, quilombola ou assentamento da vítima

- tipo: texto livre | opcional | condição: Q35 = Assentada (MST/favela/etc) OU Q35 = Comunidade quilombola OU Q35 = Comunidade indígena
- orientação:

  > Copie e cole exatamente onde consta e como consta a informação de moradia da parte. Não realize inferências. Se não houver mais informações, escreva “NÃO INFORMADO” em caixa alta.

### Q40. Endereço de residência da vítima (rua, número, bairro, cidade, CEP)

- tipo: texto livre | obrigatória
- orientação:

  > Procurar em todos os documentos pela informação, mas geralmente consta na folha de qualificação e/ou no BO. Copie  e cole exatamente como constar. Dê preferência para a informação contida no momento da realização da notícia de violência. Priorize endereços declarados. Caso não conste na notícia de violência, pegue, nessa ordem de preferência, em declarações da parte ou na certidão de oficial de justiça. Desconsidere endereço contido em folha de antecedentes ou outros documentos de órgãos públicos de registro ou da Receita Federal.

### Q41. Escolaridade da vítima

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Analfabeto
  - 1º Grau incompleto
  - 1º Grau completo
  - 2º grau incompleto
  - 2º Grau completo
  - Médio com técnico incompleto
  - Médio com técnico completo
  - Superior incompleto
  - Superior completo
  - Pós-graduação
  - Não informado
- orientação:

  > Consta em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos.

### Q42. Profissão da vítima

- tipo: texto livre | obrigatória
- orientação:

  > Consta em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Caso não conste a informação, responda “não informado”. Sempre escreva em caixa alta. Considere aposentadoria como categoria residual, se não houver outra informação de ocupação. Não deixe de considerar aposentadoria como um benefício social por ter sido informada nesta categoria. Caso tenha o(a) como flexão de gênero, escreva no gênero feminino.

### Q43. A vítima recebe algum auxílio ou benefício social?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Pode constar no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Atente-se que a aposentadoria é um auxílio social.

### Q44. Orientação sexual da vítima

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Heteronormativo (implícito)
  - Heteronormativo (explícito)
  - Queer
- orientação:

  > Consta em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Assinale "Heteronormativo (implícito)" quando a orientação não é declarada, mas decorre do relato (ex.: relacionamento com marido, companheiro, namorado ou ex-companheiro do sexo oposto); este é o caso habitual. Assinale "Heteronormativo (explícito)" apenas quando o documento declara a orientação sexual da parte em palavras (ex.: "heterossexual"). Assinale "Queer" quando o relato indicar relacionamento ou identidade não heteronormativa.

### Q45. Expressão de gênero da vítima

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Feminino
  - Masculino
  - Não-binário
  - Outro
- orientação:

  > Consta em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Observe que qualquer performance de gênero que seja lida pelo produtor do documento como uma performance feminina ou masculina deve ser assim acompanhada na resposta dessa pergunta. Considere que mulheres cis e trans têm performances femininas. Considere que homens cis e trans têm performances masculinas.

### Q46. Há menção de que a parte é pessoa trans?

- tipo: categórica (uma opção) | opcional
- opções:
  - Sim
  - Não
- orientação:

  > Caso a violência tenha sido sofrida no período de 18 meses após o parto, indicar quantos meses após ele ocorreu. Se não há especificação, escrever "999".

### Q47. A vítima possui alguma deficiência ou é portadora de doenças degenerativas que acarretam condição limitante ou de vulnerabilidade física ou mental?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (mental)
  - Sim (física)
  - Sim (não especificada)
  - Não
  - Não informado
- orientação:

  > Consta no formulário de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q48. A vítima possui outro tipo de doença diagnosticada?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (informada no relato do BO)
  - Sim (informada no formulário de risco)
  - Sim (em outro documento)
  - Não
  - Não informado
- orientação:

  > Consta no formulário de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q49. Tipo de doença diagnosticada da vítima

- tipo: categórica (uma opção) | opcional | condição: Q48 = Sim (informada no relato do BO) OU Q48 = Sim (informada no formulário de risco) OU Q48 = Sim (em outro documento)
- opções:
  - Cardiovascular
  - Ortopédica
  - Odontológica
  - Endocrinológica
  - Outro
  - Não informado
- orientação:

  > A informação deve constar no mesmo documento em que foi afirmado que há doença/deficiência, mas pode estar em outro lugar, inclusive ao longo de relatos

### Q50. Especificação da doença diagnosticada da vítima

- tipo: texto livre | opcional | condição: Q49 = Outro
- orientação: (nenhuma)

### Q51. A vítima realiza acompanhamento em saúde mental?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (informada no relato do BO)
  - Sim (informada no formulário de risco)
  - Sim (em outro documento)
  - Não
  - Não informado
- orientação:

  > Consta no formulário de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

## Seção 4: Perfil sociodemográfico do autor

*seção repetível; condição de exibição da seção: Q1 = Sim*

### Q52. Idade do autor da violência (anos completos)

- tipo: numérica | obrigatória
- orientação:

  > Os dados costumam estar no BO ou na folha de qualificação. Pode ser necessário calcular com base na data de nascimento e na data de início do BO. Se não houver a informação, responda 9999. Se houver informações conflitantes, considere como mais relevante a informação fornecida pela própria parte, seja em documento policial ou em peça de advogado. Peças de advogados ou da defensoria pública devem ser consideradas as mais relevantes para responder esse quesito. A ficha de antecedentes deve ser considerada o documento de menor interesse, junto com documentos de órgãos públicos de registro ou da Receita Federal.

### Q53. Faixa etária do autor da violência

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Criança (0–11 anos)
  - Adolescente (12–17 anos)
  - Adulta (18–59 anos)
  - Idosa (60 anos ou mais)
  - Não informado
- orientação:

  > Responder com base na idade do autor da violência

### Q54. Nacionalidade do autor da violência

- tipo: categórica (uma opção) | obrigatória | valor padrão: Brasil
- opções:
  - Brasil
  - Outro
- orientação:

  > Procure nos documentos pela informação, podendo constar como o nome do país ou como o adjetivo (ex: Brasil ou brasileiro). Geralmente a informação está na folha de qualificação. Caso não haja informação sobre nacionalidade, mas a parte tenha CPF, considere como Brasil.

### Q55. Especificação da nacionalidade do autor da violência

- tipo: texto livre | obrigatória | condição: Q54 = Outro
- orientação:

  > Escrever o nome do país em CapsLock

### Q56. Raça/cor/etnia do autor da violência

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Branca
  - Preta
  - Parda
  - Amarela
  - Indígena
  - Albina
  - Não informado
- orientação:

  > Procurar em todos os documentos pela informação, mas geralmente consta na folha de qualificação. Em hipótese alguma assuma a raça da parte com base em imagens ou em contexto, apenas considere informações explícitas. Se houver informações conflitantes, considere como mais relevante a informação fornecida pela própria parte, seja em documento policial ou em peça de advogado. Peças de advogados ou da defensoria pública devem ser consideradas as mais relevantes para responder esse quesito. A ficha de antecedentes deve ser considerada o documento de menor interesse, junto com documentos de órgãos públicos de registro ou da Receita Federal.

### Q57. Situação de moradia do autor

- tipo: múltipla escolha | obrigatória
- opções:
  - Própria
  - Alugada
  - De favor
  - Assentado (MST/favela/etc)
  - Outras formas de ocupação
  - Comunidade quilombola
  - Comunidade indígena
  - Não informado
  - Outro
- orientação:

  > Procure no formulário de risco, nos relatos, em certidões de oficial de justiça e quaisquer outros documentos pertinentes pela informação. Não realize inferências, se a informação não estiver clara, assinale “não informado”. Se constar mais uma informação, assinale todas, independente de qual a situação atual (ex: morava de favor junto com a vítima e agora está alugando um apartamento; nesse caso marque “de favor” e “alugada”). Se houver informação apenas com relação à vítima que mora junto com o autor, como no formulário de risco, não estender a informação para o autor. Apenas considere informações que explicitamente tratem do autor, como relatos fornecidos ou termos como “imóvel do casal” ou “alugado pelo casal”. Utilizar a situação de moradia mais informada mais recentemente no decurso do processo.

### Q58. Identificação do comunidade indígena, quilombola ou assentamento do autor

- tipo: texto livre | opcional | condição: Q57 = Comunidade quilombola OU Q57 = Comunidade indígena OU Q57 = Assentado (MST/favela/etc)
- orientação:

  > Copie e cole exatamente onde consta e como consta a informação de moradia da parte. Não realize inferências. Se não houver mais informações, escreva “NÃO INFORMADO” em caixa alta.

### Q59. Especificação da situação de moradia

- tipo: texto livre | obrigatória | condição: Q57 = Outro
- orientação:

  > Copie e cole exatamente onde consta e como consta a informação de moradia da parte. Não realize inferências. Se não houver mais informações, escreva “NÃO INFORMADO” em caixa alta.

### Q60. Endereço de residência do autor da violência (rua, número, bairro, cidade, CEP)

- tipo: texto livre | obrigatória
- orientação:

  > Procurar em todos os documentos pela informação, mas geralmente consta na folha de qualificação e/ou no BO. Copie  e cole exatamente como constar. Dê preferência para a informação contida no momento da realização da notícia de violência. Priorize endereços declarados. Caso não conste na notícia de violência, pegue, nessa ordem de preferência, em declarações da parte ou na certidão de oficial de justiça. Desconsidere endereço contido em folha de antecedentes ou outros documentos de órgãos públicos de registro ou da Receita Federal.

### Q61. Escolaridade do autor da violência

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Analfabeto
  - 1º Grau incompleto
  - 1º Grau completo
  - 2º grau incompleto
  - 2º Grau completo
  - Médio com técnico incompleto
  - Médio com técnico completo
  - Superior incompleto
  - Superior completo
  - Pós-graduação
  - Não informado
- orientação:

  > Consta em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos.

### Q62. Orientação sexual do autor da violência

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Heteronormativo (implícito)
  - Heteronormativo (explícito)
  - Queer
- orientação:

  > Pode constar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Assinale "Heteronormativo (implícito)" quando a orientação não é declarada, mas decorre do relato (ex.: relacionamento com esposa, companheira, namorada ou ex-companheira do sexo oposto); este é o caso habitual. Assinale "Heteronormativo (explícito)" apenas quando o documento declara a orientação sexual da parte em palavras (ex.: "heterossexual"). Assinale "Queer" quando o relato indicar relacionamento ou identidade não heteronormativa.

### Q63. Expressão de gênero do autor da violência

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Feminino
  - Masculino
  - Não-binário
  - Outro
- orientação:

  > Pode constar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Observe que qualquer  performance de gênero que seja lida pelo produtor do documento como uma performance masculina ou feminina deve ser assim acompanhada na resposta dessa pergunta. Considere que mulheres cis e trans têm performances femininas, Considere que homens cis e trans têm performances masculinas.

### Q64. Há menção de que a parte é pessoa trans?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
- orientação:

  > Analisar os documentos do processo para verificar a existência de informação se a vítima sofreu estrangulamento ou sufocamento. Assinale "sim", para quando a vítima expressamente declara que sofreu; "não" para quando expressamente declara que não sofreu; e "não informado" para quando a questão não é discutida. Se constar a opção de selecionar com a caixa vazia no formulário de risco, entenda que não houve e responda “não”. Se não estiver explícita a opção não assinalada, se tiver sido deletada, responda “não informado”.

### Q65. O autor está com dificuldades financeiras, desempregado ou tem dificuldade de se manter no emprego?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (desempregado)
  - Sim (dificuldade financeira)
  - Sim (dificuldade de se manter no emprego)
  - Sim (sem mais informações)
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q66. O autor da violência recebe algum auxílio ou benefício social?

- tipo: texto livre | opcional | condição: Q65 = Sim (desempregado) OU Q65 = Sim (dificuldade financeira) OU Q65 = Sim (dificuldade de se manter no emprego) OU Q65 = Sim (sem mais informações)
- orientação:

  > Pode constar no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q67. Qual é a ocupação/emprego do autor da violência?

- tipo: texto livre | opcional | condição: Q65 = Não OU Q65 = Sim (dificuldade financeira) OU Q65 = Sim (dificuldade de se manter no emprego) OU Q65 = Sim (sem mais informações)
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Especifique todos os trabalhos e profissões que aparecem ao longo do processo. Caso não conste a informação, responda “NÃO INFORMADO”. Sempre escreva em caixa alta.  Caso tenha o(a) como flexão de gênero, escreva no gênero masculino.

### Q68. Há menção a um cargo de poder ocupado pelo autor?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
- orientação:

  > Pode constar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q69. Descrição do cargo de poder ou função pública do autor

- tipo: texto livre | opcional | condição: Q68 = Sim
- orientação:

  > Consta em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q70. O autor da violência faz uso abusivo de álcool ou de drogas ou de medicamentos?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (álcool)
  - Sim (drogas)
  - Sim (medicamentos)
  - Sim (não especificado)
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q71. O autor possui alguma deficiência ou é portador de doenças degenerativas que acarretam condição limitante ou de vulnerabilidade física ou mental?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (mental)
  - Sim (física)
  - Sim (não especificada)
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Só assinale "Não" se ficar explícito que o autor não possui condição limitante ou de vulnerabilidade física e nem mental. Se houver informação sobre somente uma das duas, marque "não informado". Não realize inferências.

### Q72. O autor da violência tem acesso a arma de fogo?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Vítima declara que não sabe
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

## Seção 5: Dinâmica do relacionamento

*seção repetível; condição de exibição da seção: Q1 = Sim*

### Q73. Tipo de vínculo entre vítima e autor da violência

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Romântico/sexual
  - Parentesco
  - Amizade
  - Trabalhista
  - Possível envolvimento em atividade criminosa
  - Sem relação íntima de afeto e que não se aplica a nenhuma anterior
  - Não informado
- orientação:

  > Observar qual tipo de vínculo melhor descreve o relacionamento entre as partes. Considere que uma relação de genitor de filho sem vínculo afetivo atual ou pregresso é um relacionamento romântico/sexual. Considere que parentes devem ter algum vínculo afetivo familiar, mesmo que não consanguíneo.

### Q74. Tipo de vínculo romântico/sexual

- tipo: categórica (uma opção) | obrigatória | condição: Q73 = Romântico/sexual
- opções:
  - Cônjuge ou companheiro(a) atual
  - Ex-cônjuge ou ex-companheiro(a)
  - Amasiados/envolvimento amoroso
  - Namorado(a) atual
  - Ex-namorado(a)
  - Relação eventual ou "ficante"
  - Pai/Mãe do(s) filho(s) sem envolvimento amoroso
  - Amante
  - Ex-amante
  - Relacionamento aberto/poliamor/não monogâmico
- orientação:

  > Observar qual tipo de vínculo melhor descreve o relacionamento entre as partes. Deve consta descrição na peça inaugural ou em formulário de risco. Siga o que a vítima declara no relato do BO ou o que consta do relatório de risco. "Cônjuge ou companheiro(a) atual": casados ou com união estável declarada. "Amasiados/envolvimento amoroso": relacionamento menos formal ou "sério". As opções "ex" valem só quando houver informação de que já não estão em relacionamento; nesse caso, identifique qual era o tipo de relacionamento.

### Q75. Tipo do relacionamento

- tipo: categórica (uma opção) | obrigatória | condição: Q73 = Romântico/sexual
- opções:
  - Heteroafetivo
  - Homoafetivo
- orientação:

  > Considerando as informações disponíveis nos relatos, indique o tipo do relacionamento amoroso/sexual presente

### Q76. Tipo de vínculo de parentesco

- tipo: categórica (uma opção) | obrigatória | condição: Q73 = Parentesco
- opções:
  - Ascendente (pai/mãe/padrasto/madrasta/avós)
  - Descendente (filho(a)/enteado(a)/neto(a))
  - Irmão(ã)
  - Outro parente (tio/sobrinho/primo/etc.)
  - Outro familiar por afinidade (sogro/sogra/genro/nora/cunhado/etc.)
  - Tutor/curador ou responsável legal
  - Outro vínculo familiar ou doméstico
- orientação:

  > Para observar o parentesco considere completar a frase: o averiguado é … da vítima.

### Q77. Tipo de vínculo trabalhista

- tipo: múltipla escolha | obrigatória | condição: Q73 = Trabalhista
- opções:
  - Empregador(a) doméstico(a)
  - Cargo de chefia/liderança/supervisão
  - Colega de trabalho
  - Ex-colega de trabalho
  - Sócio
  - Ex-sócio
  - Cliente
  - Ex-cliente
  - Professor(a)
  - Outro tipo de vínculo trabalhista
- orientação:

  > Para observar o vínculo trabalhista considere comple Observar qual tipo de vínculo melhor descreve o relacionamento entre as partes. Deve consta descrição na peça inaugural ou em formulário de risco.tar a frase: o averiguado é … da vítima.

### Q78. Duração do vínculo entre vítima e autor da violência

- tipo: numérica | obrigatória | condição: Q73 = Romântico/sexual OU Q73 = Amizade OU Q73 = Possível envolvimento em atividade criminosa OU Q73 = Trabalhista OU Q73 = Sem relação íntima de afeto e que não se aplica a nenhuma anterior OU Q76 = Outro familiar por afinidade (sogro/sogra/genro/nora/cunhado/etc.) OU Q76 = Tutor/curador ou responsável legal
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Marcar em meses (cada ano equivale a 12 meses). Caso não haja a informação, coloque 9999. Se houver interrupção do relacionamento, considere o tempo total do período que estiveram juntos (ex: ficamos juntos por um ano, nos separamos, voltamos e ficamos juntos por mais um mês - tempo total = 6 meses + 1 mês = 7 meses). Considere o tempo aproximado (quase 1 ano = 1 ano).

### Q79. Há filhos em comum entre vítima e autor?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Responda apenas "sim" ou "não". Se não houver informação sobre filhos em comum, responda "não".

### Q80. Número de filhos em comum

- tipo: numérica | opcional | condição: Q79 = Sim
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q81. A vítima tem filhos que não são fruto da relação com o averiguado?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Assinale "não" somente quando houver declaração expressa de que a vítima não tem outros filhos (ou de que todos os filhos são do averiguado); se o assunto não é mencionado, assinale "não informado".

### Q82. Há conflitos de guarda, visita e/ou pensão alimentícia já existentes?

- tipo: categórica (uma opção) | obrigatória | condição: Q79 = Sim OU Q81 = Sim
- opções:
  - Sim (guarda)
  - Sim (visitas)
  - Sim (pensão alimentícia)
  - Sim (não especificado)
  - Não
  - Não informado
- orientação:

  > O item consta do formulário de risco, mas também pode aparecer em documentos de qualificação, BO, entrevistas e depoimentos. Se o formulário de risco indicar que não há conflito, assinale "Não". Se o item não estiver marcado no formulário, ou não houver formulário e nenhum outro documento trouxer a informação, assinale "Não informado". Use "Sim (não especificado)" quando houver conflito sem indicação do tipo (guarda, visitas ou pensão alimentícia).

### Q83. Vítima e autor possuem residência comum?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Mesmo terreno com casas separadas
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

### Q84. Vítima e autor possuem empresa ou sociedade em comum?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Assinale "sim" somente se houver menção expressa a empresa, sociedade, negócio ou comércio em comum entre vítima e autor; "não" se for declarado expressamente que não há; "não informado" quando a questão não for discutida. Endereço comum das partes ou pedido de afastamento do lar não indicam sociedade.

### Q85. Houve comunicação anterior a autoridade judicial envolvendo as mesmas partes?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Por comunicação entende-se processo judicial, BO e/ou pedido de medida protetiva.

### Q86. Há ciúmes excessivo?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Consta pergunta explícita no relatório de risco, mas também pode estar em documentos que contenham BO, entrevistas, depoimentos e outros documentos. Pode constar ao longo de relatos. Entenda relatos que citam abertamente palavras como ciúme e controle como “sim”. Se houver relato de que o averiguado não é pessoa ciumenta ou se estiver respondido “não” no formulário de risco. Se não houver dados suficientes, responda “não informado".

### Q87. O agressor já teve algum desses comportamentos?

- tipo: múltipla escolha | obrigatória
- opções:
  - Disse algo parecido com: “se não for minha não será de mais ninguém”
  - Perturbou/perseguiu ou vigiou a vítima nos locais que ela frequenta
  - Proibiu a vítima de visitar familiares ou amigos
  - Proibiu a vítima de trabalhar ou estudar
  - Fez telefonemas/enviou mensagens pelo celular ou e-mails de forma insistente
  - Impediu a vítima de ter acesso a dinheiro/conta bancária/documentos pessoais ou outros bens
  - Teve outros comportamentos de ciúme excessivo ou controle
  - Não
  - Não informado
- orientação:

  > Essa pergunta consta no formulário de risco, mas, em sua ausência ou caso esteja incompleto, também podem constar informações em questionários de atendimento, peças inaugurais, BOs e depoimentos. Se houver dados em qualquer documento que apontam para a presença de algum dos elementos, assinale todos os aparentes. Se houver dados sobre a ausência (como um formulário de risco com as categorias descritas mas não assinaladas, ou com “nenhum comportamento acima”) assinale “não”. Se não houver informações no formulário ou não constar nada a respeito nos relatos, não havendo dados suficientes para identificar a presença ou ausência dos elementos, responda ”não informado”

## Seção 6: Caracterização do episódio concreto

*condição de exibição da seção: Q1 = Sim*

### Q88. A vítima sofreu violência durante período de gravidez?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Analisar os documentos do processo para verificar se a violência foi praticada em período que a vítima estava grávida. Em caso de constar que têm filhos, considere a idade deles para verificar.

### Q89. A vítima sofreu violência nos meses seguintes ao parto?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos. Analisar os documentos do processo para verificar se a violência foi praticada no período, pode ser necessário comparar a idade (especialmente data de nascimento, se houver) com a data dos fatos violentos narrados em todos os documentos em que constam relatos. Em caso de constar que têm filhos, considere a idade deles para verificar. A menos que haja a resposta não explícita ou esteja informado expressamente que não em algum documento, responda “não informado”.

### Q90. A vítima declara dependência econômica do averiguado?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
- orientação:

  > Verificar primeiro se há declaração de dependência econômica no relatório de risco, quando o documento compor o processo. Se positivo, assinalar "sim". Se não mencionado nele ou se não existir o documento, verificar se é expressamente declarado em outro documento. Se não houver declaração em nenhum documento assinalar "não". Atenção: nessa pergunta buscamos verificar se há declaração expressa

### Q91. A vítima possui renda própria?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar a existência de menção a renda própria

### Q92. A vítima considera que tem condições econômicas de suportar a separação do casal?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar a existência de menção a capacidade de sustento. Assinale "sim", para quando a vítima expressamente declara que considera sua renda suficiente; "não" para quando expressamente declara que não é suficiente; e "não informado" para quando a questão não é discutida

### Q93. A vítima declara que deseja ser abrigada?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Analisar os documentos do processo para verificar se a vítima está em abrigo ou declarou se quer ou não estar. Assinale "sim", para quando a vítima expressamente declara que está abrigada em algum lugar ou quer estar; "não" para quando expressamente declara que não está abrigada e não quer estar ou se não houver nenhuma declaração ou informação à respeito.

### Q94. A vítima recebeu ajuda de terceiros?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (de familiar)
  - Sim (de pessoa fora da família)
  - Sim (de funcionário do poder público)
  - Sim (sem mais informações)
  - Não
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar a existência de informação sobre ajuda de outras pessoas para a solicitação da MPU. Assinale "sim", para quando a vítima expressamente declara que recebeu ajuda, indicando quem a ajudou; "não" para quando expressamente declara que fez tudo sozinha; e "não informado" para quando a questão não é discutida. Considere que pessoas familiares são todas aquelas  para quem é indicado qualquer grau de parentesco ou que são chamados de família. Considere amigos, colegas de trabalho ou qualquer outra pessoa que não seja especificamente indicada como familiar como uma pessoa de fora da família. Considere como ajuda se o terceiro mencionado realizou qualquer ação em prol da vítima. Acolhimento, incentivo, insistência ou outros comportamentos verbais em prol da vítima devem ser considerados ajuda. Não considere como terceiros outras pessoas trazidas no processo como vítimas. O espírito dessa pergunta é perceber a presença da rede protetiva e da menção a rede da vítima nos autos da MPU. Dormir na casa de alguém ou ser buscada por alguém devem ser considerado ajuda. Família do averiguado deve ser considerado como familiar. A ajuda deve ser relativa ao episódio de violência em questão: o atendimento de rotina (registro do BO, orientação sobre as medidas, encaminhamento do próprio processo) não conta. Conta quando o processo informar que esses serviços auxiliaram a vítima no enfrentamento da violência, ou que ela os procurou para isso.

### Q95. Há menção a influência de terceiro para que a vítima não solicitasse a MPU?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (de familiar)
  - Sim (de pessoa fora da família)
  - Não
- orientação:

  > AAnalisar os documentos do processo para verificar a existência de informação sobre terceiro tentando dissuadir ou impedir a vítima de solicitar a MPU. Assinale "sim", para quando a vítima expressamente declarar que alguém tentou desmotivá-la a entrar com o pedido, indicando quem; "não" para quando não é mencionado tentativa de dissuadi-la ou impedi-la de requerer a MPU

### Q96. Natureza(s) da violência praticada

- tipo: múltipla escolha | obrigatória
- opções:
  - Física
  - Psicológica
  - Sexual
  - Patrimonial
  - Moral
  - Vicária
  - Virtual
  - Perseguição (stalking)
- orientação:

  > Considere todas as violências apontadas em qualquer momento dos autos, independentemente de estarem no episódio de violência específico ou no formulário de risco ou qualquer outro documento. O espírito da pergunta é entender todos os tipos de violência já contidos no relacionamento entre as partes | FÍSICA - entendida como qualquer conduta que ofenda sua integridade ou saúde corporal; PSICOLÓGICA - entendida como qualquer conduta que lhe cause dano emocional e diminuição da autoestima ou que lhe prejudique e perturbe o pleno desenvolvimento ou que vise degradar ou controlar suas ações, comportamentos, crenças e decisões, mediante ameaça, constrangimento, humilhação, manipulação, isolamento, vigilância constante, perseguição contumaz, insulto, chantagem, violação de sua intimidade, ridicularização, exploração e limitação do direito de ir e vir ou qualquer outro meio que lhe cause prejuízo à saúde psicológica e à autodeterminação; SEXUAL - entendida como qualquer conduta que a constranja a presenciar, a manter ou a participar de relação sexual não desejada, mediante intimidação, ameaça, coação ou uso da força; que a induza a comercializar ou a utilizar, de qualquer modo, a sua sexualidade, que a impeça de usar qualquer método contraceptivo ou que a force ao matrimônio, à gravidez, ao aborto ou à prostituição, mediante coação, chantagem, suborno ou manipulação; ou que limite ou anule o exercício de seus direitos sexuais e reprodutivos;  PATRIMONIAL - entendida como qualquer conduta que configure retenção, subtração, destruição parcial ou total de seus objetos, instrumentos de trabalho, documentos pessoais, bens, valores e direitos ou recursos econômicos, incluindo os destinados a satisfazer suas necessidades;  MORAL - entendida como qualquer conduta que ofenda a honra, a reputação ou a imagem de uma pessoa e que configure calúnia, difamação ou injúria.  Sempre que houver xingamentos, atos que ofendam a vítima, diante dela ou outros, humilhações, acusações. VICÁRIA - entendida como qualquer forma de violência praticada contra descendente, ascendente, dependente, enteado, parente, pessoa sob guarda ou responsabilidade direta da mulher ou pessoa de sua rede de apoio, com vistas a atingi-la". Sempre considere violência vicária quando a violência atingir um terceiro próximo da mulher. VIRTUAL - práticas de agressões, ameaças, humilhações ou exposição da vítima por meios digitais (como redes sociais, mensagens ou plataformas online); Entenda que mandar mensagens insistentemente, para parentes ou qualquer outra forma de uso do meio online para perpetrar a violência contra a vítima é uma forma de violência virtual. PERSEGUIÇÃO (STALKING) - condutas reiteradas de perseguir, vigiar ou importunar alguém, presencialmente ou virtualmente, causando medo, constrangimento e/ou abalo à liberdade da vítima; se houver relato de ligações ou contatos insistentes considere perseguição; mas o relato deve ser de procura reiterada, se o autor for atrás da vítima uma vez em casa ou trabalho, não considere stalking.

### Q97. A violência vicária foi praticada contra quem?

- tipo: texto livre | opcional | condição: Q96 = Vicária
- orientação:

  > Em caso de ser verificada a prática de violência vicária, indicar quais foram as pessoas próximas da vítima que foram atingidas. Escreva sempre em caixa alta, separados por ponto e vírgula e em ordem alfabética. (exemplo: FILHO; PAI; SOGRO)

### Q98. De acordo com o relatório de avaliação de risco, houve ocorrência de violências físicas e/ou sexuais?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim (física)
  - Sim (sexuais)
  - Sim (ambas)
  - Não
  - Não há relatório de risco
  - Não informado
- orientação:

  > Verificar exclusivamente no relatório de risco (se houver no processo) se há menção a esses tipos de violência Se o processo não contiver o relatório (formulário) de avaliação de risco, assinale "Não há relatório de risco", sem usar informações do BO ou de outros documentos. Havendo o relatório, responda com base apenas nele.

### Q99. Violência física apontada no formulário de risco

- tipo: múltipla escolha | opcional | condição: Q98 = Sim (física) OU Q98 = Sim (ambas)
- opções:
  - Queimadura
  - Enforcamento
  - Sufocamento
  - Estrangulamento
  - Tiro
  - Afogamento
  - Facada
  - Paulada
  - Soco
  - Chute
  - Tapa
  - Empurrão
  - Puxão de Cabelo
  - Outra.
- orientação:

  > Assinale todas as violências que aparecem no formulário de risco.

### Q100. O relato do BO contém informações sobre violências físicas e/ou sexuais?

- tipo: categórica (uma opção) | obrigatória | condição: Q2 = Boletim de Ocorrência (BO)
- opções:
  - Sim (física)
  - Sim (sexuais)
  - Sim (ambas)
  - Não
- orientação:

  > Verificar exclusivamente no relato do BO se há menção a esses tipos de violência Considere apenas violência física (ex.: agressões, empurrões, estrangulamento) ou sexual; ameaça, injúria e violência psicológica ou patrimonial não contam. Se o relato do BO não descrever violência física ou sexual, assinale "Não".

### Q101. A peça inaugural contém informações sobre violências físicas e/ou sexuais

- tipo: categórica (uma opção) | obrigatória | condição: Q2 = Petição
- opções:
  - Sim (físicas)
  - Sim (sexuais)
  - Sim (ambas)
  - Não
- orientação:

  > Verifique exclusivamente as informações da peça inaugural

### Q102. Frases de ameaça/xingamento/ofensa

- tipo: texto livre | obrigatória
- orientação:

  > Transcreva literalmente e sem aspas as frases e expressões de ameaça que são indicadas pela vítima no relato do BO. Copie as frases como estão. O que constar entre aspas, tire as aspas. Deixe cada expressão em uma linha diferente (dê enter). Delete as tocas de linha que façam com que uma mesma expressão esteja em duas linhas diferentes sem necessidade.

### Q103. Houve ameaça de morte no episódio?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar a existência de informação se a vítima sofreu ameaça de morte. Assinale "sim", para quando a vítima expressamente declara que sofreu ameaça de morte, também assinale “sim” se houver no formulário de risco assinalado a opção “se você não for minha, não será de mais ninguém”; "não" para quando expressamente declara que não sofreu; e "não informado" para quando a questão não é discutida. Considere como “de morte" expressões e ideias que sejam atreladas ao fim da vida. Pense que a pessoa ouvindo essa ameaça deve temer não apenas por sua integridade ou por seu conforto, mas deve se entender em perigo contra sua vida em algum grau. Algumas  expressões são explicitamente associadas a isso, como “para as ideias” ou quando há o uso de descrições de homicídios. Para frases mais amplas, mas ainda ameaçadoras como “você não sabe quem eu sou” ou “você vai ter o que merece”, considere elementos contextuais. Estes são subjetivos, mas algumas situações que ajudam a entender a intensidade das ameaças é a presença de violência anterior, especialmente física, atos como queimar ou ameaçar queimar objetos ou até a casa, a presença de perseguição, entre outros eventos que possam influenciar como a vítima recebe as expressões ameaçadoras. O volume de ameaças também pode ser a diferença entre uma ameaça e uma ameaça de morte, quando muito repetidas. Assinale "não" somente quando houver declaração expressa de que não houve ameaça de morte; se o assunto não é mencionado, ou se as expressões usadas forem ambíguas e o contexto não indicar risco à vida, assinale "não informado".

### Q104. Há menção a uso de arma no episódio?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
- orientação:

  > Analisar os documentos do processo para verificar a existência de uso de arma (de qualquer tipo) pelo autor na violência no episódio. Assinale "sim" quando a vítima expressamente declara que houve uso de arma; "não" quando declara que não houve uso ou quando a questão não é discutida no processo. Quaisquer objetos usados para intensificar a violência física ou a ameaça de violência devem ser considerados como armas.

### Q105. Identificação da arma utilizada

- tipo: texto livre | opcional | condição: Q104 = Sim
- orientação:

  > Em caso de uso de arma no episódio pelo autor da violência, indicar seu tipo (exemplo, arma de fogo, faca, pedra, garrafa, etc.). Escreva em ordem alfabética e em caixa alta, separados por ponto e vírgula (;)

### Q106. Houve disparo de arma de fogo (tiro)?

- tipo: categórica (uma opção) | opcional | condição: Q105 = Sim
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Em caso de uso de arma de fogo, analisar os documentos do processo para verificar se foi disparado tiro. Assinale "sim" para quando a vítima expressamente declarar que houve tiro; "não" para quando expressamente declarar que não houve; e "não informado" quando a questão não é discutida

### Q107. A vítima necessitou atendimento médico ou internação?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (atendimento médico)
  - Sim (internação)
  - Não
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar a existência de informação sobre atendimento médico. Assinale "sim", para quando a vítima expressamente declara que foi atendida por profissional da saúde; "não" para quando expressamente declara que não teve ou não procurou atendimento; e "não informado" para quando a questão não é discutida

### Q108. Foi requisitado exame de corpo de delito?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar se foi solicitada a realização do exame, assinale "sim" para quando consta solicitação e "não" para quando não nenhuma informação sobre pedido do exame

### Q109. Há menção à presença de crianças durante o episódio?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim
  - Não
- orientação:

  > Analisar os documentos do processo para verificar a presença de crianças durante o episódio de violência.

### Q110. Havia testemunhas no episódio?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar a existência de testemunhas. Assinale "sim", para quando a vítima expressamente declara que terceiros testemunharam o episódio, indicando onde está a declaração; "não" para quando expressamente declarar que não haviam terceiros presentes; e "não informado" para quando a questão não é discutida. Caso criança tenha presenciado o episódio e isso esteja marcado como "sim" na pergunta "Havia crianças presentes durante o episódio" desconsidere essa criança como testemunha para essa pergunta, sendo que esta pergunta deve ser considerada, nesse caso, como se haviam outras testemunhas além da criança. Se não houver informações no formulário ou não constar nada a respeito como testemunha qualificada no BO, não havendo dados suficientes para identificar a presença ou ausência dos elementos, responda ”não informado”. Não considere pessoas apenas mencionadas em relato de BO ou qualquer outro relato como testemunha.

## Seção 7: Histórico de escalada e reincidência

*seção repetível; condição de exibição da seção: Q1 = Sim*

### Q111. Há violências anteriores?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Assinale "sim" sempre que houver declaração de qualquer violência anterior ou em caso de violência continuada; "não" quando expressamente declarar que não sofreu antes; e "não informado" quando a questão não é discutida.

### Q112. Houve crescimento na frequência de agressões nos últimos meses?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar se é mencionado o aumento nas agressões sofridas nos últimos seis meses. Assinale "sim", para quando a vítima expressamente declara que houve aumento, indicando onde está a declaração; "não" para quando expressamente declarar que não houve; e "não informado" para quando a questão não é discutida. Não considere o aumento da intensidade sem elementos claros no relato que indiquem a sua intensificação recente.

### Q113. Há registro de descumprimento anterior de medidas protetivas?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação: (nenhuma)

### Q114. Há registro de prisão anterior do autor?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (por descumprimento de MPU)
  - Sim (por outro crime)
  - Sim (sem informação do crime)
  - Não
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar a existência de prisão do autor da violência, considerando se for por descumprimento de outro pedido de MPU ou por outro crime. Em caso de existir registro de prisão, mas não ter especificação se foi por descumprimento de MPU ou por outro crime, assinalar "Sim (sem informação do crime)". Assinalar "não" quando houver informação explícita de que não houve prisão anterior e "não informado" quando a questão não é discutida

### Q115. O autor já praticou violência contra terceiros?

- tipo: múltipla escolha | obrigatória
- opções:
  - Sim (mas não especificado)
  - Filhos
  - Familiares
  - Animais
  - Amigos
  - Desconhecidos
  - Colegas
  - Nunca praticou
  - Não informado
- orientação:

  > Analisar os documentos do processo para verificar a existência de menção a prática de violência pelo autor contra outras pessoas ou animais. Assinalar todas as opções que são mencionadas como tendo sofrido violência praticada pelo autor. Em caso de constar expressamente que o autor nunca praticou violência contra terceiros, assinalar "nunca praticou"; em caso de a questão não ser discutida, assinalar "não informado". Anote sempre todas as violências contra terceiros que aparecem, mais gerais e mais específicas (ex: se houver relato no BO que a parte agrediu o pau responda “familiares” e se no mesmo processo tiver marcado “outras pessoas” no formulário de risco anote, também, “sim (mas não especificado)”).

### Q116. Há histórico de violência do autor contra outras parceiras?

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Sim
  - Não
  - Não informado
- orientação:

  > Consta no relatório de risco, mas também pode estar em documentos que contenham qualificação da parte, folha de qualificação, BO, entrevistas, depoimentos. Pode constar ao longo de relatos.

## Seção 8: Trâmite processual

*condição de exibição da seção: Q1 = Sim*

### Q117. Vara responsável pelo processamento do pedido

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Especializada de Violência Doméstica e Familiar contra a Mulher
  - Criminal comum
  - Da Casa da Mulher Brasileira
  - De Família
  - Cível
  - Juizado Especial Criminal (JECRIM)
  - Vara única
  - Vara de Competência Cumulativa
  - Outra
- orientação:

  > Verificar em qual vara o processo foi distribuído. Vara identificada apenas por número, sem especialidade no nome (ex.: "1ª Vara do Foro de Ubatuba", "3ª Vara de Jales"), é de competência cumulativa: assinale "Vara de Competência Cumulativa". Assinale "Criminal comum" só quando o nome da vara indicar competência criminal (ex.: "2ª Vara Criminal"). Em caso de nenhuma das listadas, assinalar "outra".

### Q118. Identificação da vara

- tipo: texto livre | opcional | condição: Q117 = Outra
- orientação:

  > Indicar qual vara o processo foi distribuído, se não foi para nenhuma das anteriores

### Q119. A demanda passou primeiro pela Vara de Plantão?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar se antes da distribuição para a Vara competente para o processamento, se o pedido foi recebido por vara de plantão (considere que a Vara de Plantão recebe demandas em períodos fora do expediente forense regular, como noites, fins de semana, feriados ou recessos). Responda "sim" apenas se houver registro de que o pedido foi recebido ou decidido pelo juízo de plantão, como uma decisão proferida em plantão judicial. Não bastam: delegacia de plantão no boletim de ocorrência, nem mandados com a indicação "urgente - plantão" ou "plantão imediato", que se referem ao cumprimento pelo oficial de justiça. Se não houver essa informação, responda "não".

### Q120. Data de abertura dos autos

- tipo: data | obrigatória
- orientação:

  > Verifique qual a data de distribuição do pedido de MPU no judiciário. Em caso de BO, considerar a emissão do BO. Se for inicial, considerar a data do protocolo da juntada da peça. Considere a data de emissão do BO ou de protocolo da peça inicial como data de abertura dos autos.

### Q121. Manifestação do Ministério Público (MP) sobre o pedido

- tipo: categórica (uma opção) | obrigatória
- opções:
  - A favor do deferimento
  - Contra o deferimento
  - Sem manifestação
- orientação:

  > Verifique se, após intimado para manifestação, o MP se posicionou a favor ou contra o deferimento do pedido de MPU

### Q122. Data da manifestação do MP

- tipo: data | obrigatória | condição: Q121 = A favor do deferimento OU Q121 = Contra o deferimento
- orientação:

  > Verifique qual a data em que o MP se manifestou contra ou a favor do pedido de MPU

### Q123. Decisão após o primeiro pedido de MPU

- tipo: categórica (uma opção) | obrigatória
- opções:
  - Deferiu as MPUs solicitadas
  - Deferiu parcialmente as MPUs solicitas
  - Indeferiu o pedido
  - Encaminhou para setor técnico
- orientação:

  > Verifique se o juiz deferiu ou não o pedido de MPU. "Deferiu as MPUs solicitadas": todas as medidas pedidas foram concedidas. "Deferiu parcialmente": ao menos uma das medidas pedidas foi negada ou não foi apreciada. "Indeferiu o pedido": nenhuma foi concedida. "Encaminhou para setor técnico": o juiz não decidiu o pedido e o encaminhou à equipe técnica para análise.

### Q124. Transcrição da decisão que deferiu ou indeferiu a MPU

- tipo: texto livre | obrigatória
- orientação:

  > Transcrição da decisão que deferiu ou indeferiu a MPU. Não apague as linhas puladas ao copiar o texto ou realize quaisquer outras modificações. Se o texto tiver mais de uma página, não copie a página seguinte na mesma linha da última linha da página anterior, dê um enter. Não copie números de páginas ou informações de cabeçalho e rodapé. Não copie a assinatura do documento, apenas o local e a data. Comece a copiar em “Vistos.” ou equivalente.

### Q125. Data do deferimento ou indeferimento do pedido

- tipo: data | obrigatória
- orientação:

  > Indique a data em que o juiz deferiu ou não as MPUs solicitadas

### Q126. Data da intimação do autor da violência sobre as MPUs

- tipo: data | opcional
- orientação:

  > Indicar a data informada no processo em que o autor da violência foi efetivamente intimado. Atenção para não indicar data de tentativa de intimação ou da juntada da notícia de que foi intimado. Se não houver intimação válida, mas houverem tentativas infrutíferas, colocar como data 09/09/9999. Se não houver mandado de intimação (ex: indeferimento das medidas) colocar como data 01/01/0001. A data é a da certidão do oficial de justiça que atesta a intimação do autor.

### Q127. Houve pedido de reconsideração?

- tipo: múltipla escolha | obrigatória | condição: Q125 = Indeferiu o pedido
- opções:
  - Sim
  - Não
- orientação:

  > .

### Q128. Quem fez o pedido?

- tipo: texto livre | obrigatória | condição: Q127 = Sim
- orientação:

  > .

### Q129. Qual foi a decisão sobre a reconsideração

- tipo: categórica (uma opção) | obrigatória | condição: Q127 = Sim
- opções:
  - Deferiu o pedido
  - Indeferiu o pedido
  - Deferiu parcialmente o pedido
- orientação:

  > Verifique se o juiz deferiu ou não o pedido de MPU

### Q130. Transcrição da segunda decisão

- tipo: texto livre | opcional | condição: Q127 = Sim
- orientação:

  > Verificar nos documentos do processo se, após pedido de realização de exame de corpo de delito esse foi realizado. Assinale "sim" para quando consta a realização do exame após sua solicitação; "não" para quando, mesmo tendo sido solicitado não foi realizado; e "Não (mas consta prontuário médico)" para quando não tiver sido realizado, mas constar esse outro documento

### Q131. Data da segunda decisão

- tipo: data | obrigatória | condição: Q127 = Sim
- orientação: (nenhuma)

### Q132. MPUs concedidas

- tipo: múltipla escolha | obrigatória | condição: Q129 = Deferiu o pedido OU Q129 = Deferiu parcialmente o pedido
- opções:
  - Afastamento do agressor do lar/domicilio ou local de convivência com a ofendida
  - Suspensão da posse ou restrição do porte de armas; com comunicação ao órgão competente; nos termos da Lei 10.826 de 22.12.03.
  - Proibição de aproximação do agressor da ofendida; de seus familiares e das testemunhas; fixando o limite mínimo de distância entre estes e o agressor
  - Proibição de contato com a ofendida; seus familiares e testemunhas; por qualquer meio de comunicação
  - Proibição do agressor de frequentar lugares a fim de preservar a integridade física e psicológica da ofendida; dentre os quais o local de trabalho da vítima; sito ao local acima declinado
  - Restrição ou suspensão das visitas do agressor
  - Determinação de prestação de alimentos provisionais ou provisórios
  - Encaminhamento da ofendida e seus dependentes a programa oficial ou comunitário de proteção ou atendimento
  - Recondução da ofendida ao respectivo domicilio; após o afastamento do agressor
  - Solicita a requerente a guarda do(s) filho(s)
  - Determinar a separação de corpos
  - Restituição de bens indevidamente subtraídos pelo agressor a ofendida
  - Proibição temporária para celebração de atos e contratos de compra e venda e locação de propriedade em comum; salvo expressa autorização judicial
  - Suspensão das procurações conferidas pela ofendida ao agressor
  - Prestação de caução provisória; mediante deposito judicial; por perdas e danos materiais decorrentes da prática de violência domestica familiar contra a ofendida
  - Comparecimento do agressor a programas de recuperação e reeducação
  - Acompanhamento psicossocial do agressor; por meio de atendimento individual
  - Não especificada
  - Outra
- orientação:

  > Verifique na decisão quais forma as medidas protetivas que o juiz deferiu.

### Q133. Data da intimação do autor sobre a reconsideração

- tipo: data | opcional | condição: Q127 = Sim
- orientação:

  > Indicar a data informada no processo em que o autor da violência foi efetivamente intimado. Atenção para não indicar data de tentativa de intimação ou da juntada da notícia de que foi intimado. Se não houver intimação válida, mas houverem tentativas infrutíferas, colocar como data 09/09/9999. Se não houver mandado de intimação (ex: indeferimento das medidas) colocar como data 01/01/0001.

### Q134. MPUs concedidas

- tipo: múltipla escolha | opcional | condição: Q123 = Deferiu as MPUs solicitadas OU Q123 = Deferiu parcialmente as MPUs solicitas
- opções:
  - Afastamento do agressor do lar/domicilio ou local de convivência com a ofendida
  - Suspensão da posse ou restrição do porte de armas; com comunicação ao órgão competente; nos termos da Lei 10.826 de 22.12.03.
  - Proibição de aproximação do agressor da ofendida; de seus familiares e das testemunhas; fixando o limite mínimo de distância entre estes e o agressor
  - Proibição de contato com a ofendida; seus familiares e testemunhas; por qualquer meio de comunicação
  - Proibição do agressor de frequentar lugares a fim de preservar a integridade física e psicológica da ofendida; dentre os quais o local de trabalho da vítima; sito ao local acima declinado
  - Restrição ou suspensão das visitas do agressor
  - Determinação de prestação de alimentos provisionais ou provisórios
  - Encaminhamento da ofendida e seus dependentes a programa oficial ou comunitário de proteção ou atendimento
  - Recondução da ofendida ao respectivo domicilio; após o afastamento do agressor
  - Solicita a requerente a guarda do(s) filho(s)
  - Determinar a separação de corpos
  - Restituição de bens indevidamente subtraídos pelo agressor a ofendida
  - Proibição temporária para celebração de atos e contratos de compra e venda e locação de propriedade em comum; salvo expressa autorização judicial
  - Suspensão das procurações conferidas pela ofendida ao agressor
  - Prestação de caução provisória; mediante deposito judicial; por perdas e danos materiais decorrentes da prática de violência domestica familiar contra a ofendida
  - Comparecimento do agressor a programas de recuperação e reeducação
  - Acompanhamento psicossocial do agressor; por meio de atendimento individual
  - Não especificada
  - Outra
- orientação:

  > Verifique, na decisão, quais medidas protetivas o juiz deferiu. Marque todas e somente as medidas deferidas; as que foram apenas pedidas e não deferidas não contam. Assinale "Não especificada" somente se a decisão deferir as medidas sem indicar quais.

### Q135. Houve manifestação/ pedido de revogação das MPUs pela própria vítima?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar nos documentos do processo se consta pedido ou informação de que foi solicitado pela vítima revogação das MPUs concedidas

### Q136. Data do pedido de revogação pela vítima

- tipo: data | opcional | condição: Q135 = Sim
- orientação:

  > Indicar qual da data informada em que a vítima pediu a revogação

### Q137. Manifestação do MP sobre o pedido de revogação

- tipo: categórica (uma opção) | opcional | condição: Q135 = Sim
- opções:
  - A favor da revogação
  - Contra a revogação
  - Sem manifestação
- orientação:

  > Verificar se o MP se manifestou contra ou a favor da revogação solicitada pela vítima

### Q138. Decisão sobre o pedido de revogação

- tipo: categórica (uma opção) | opcional | condição: Q135 = Sim
- opções:
  - Deferiu pedido de revogação
  - Indeferiu pedido de revogação
- orientação:

  > Verificar se o juiz deferiu ou não o pedido de revogação

### Q139. Transcrição da decisão sobre a revogação da MPU

- tipo: texto livre | opcional | condição: Q135 = Sim
- orientação:

  > Transcreva integralmente a decisão que deferiu ou não o pedido de revogação das MPUs concedidas

### Q140. Data da decisão sobre a revogação da MPU

- tipo: data | opcional | condição: Q135 = Sim
- orientação:

  > Indicar a data em que o juiz deferiu ou não o pedido de revogação

### Q141. Houve revogação das MPUs sem pedido/manifestação da vítima?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar se houve revogação das MPUs sem que a vítima tivesse solicitado

### Q142. Houve revogação por ausência de manifestação da vítima sobre a necessidade de manutenção das MPUs?

- tipo: booleana (sim/não) | obrigatória | condição: Q141 = Sim
- orientação:

  > .

### Q143. Fundamentação da decisão que revogou a MPU sem pedido da vítima

- tipo: texto livre | opcional | condição: Q141 = Sim
- orientação:

  > Copiar texto que contém a fundamentação da decisão que revogou a MPU sem pedido da vítima

### Q144. Data da decisão que revogou a MPU sem pedido da vítima

- tipo: data | opcional | condição: Q141 = Sim
- orientação:

  > Indicar a data em que o juiz revogou as MPUs concedidas

### Q145. Houve pedido para reinstaurar a MPU?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar se a vítima apresentou no mesmo processo pedido para que fossem reinstauradas as MPUs concedidas

### Q146. Data do pedido de reinstauração da MPU

- tipo: data | opcional | condição: Q145 = Sim
- orientação:

  > Indicar em que data a vítima pediu a reinstauração

### Q147. Manifestação do MP sobre o pedido de reinstauração

- tipo: categórica (uma opção) | opcional | condição: Q145 = Sim
- opções:
  - A favor da reinstauração
  - Contra a reinstauração
  - Sem manifestação
- orientação:

  > Verificar se o MP se manifestou a respeito de pedido de reinstauração das MPUs e, se sim, se foi a favou ou contra

### Q148. A MPU foi reinstaurada?

- tipo: booleana (sim/não) | opcional | condição: Q145 = Sim
- orientação:

  > Verificar se o juiz deferiu o pedido de reinstauração ou não

### Q149. Data da decisão sobre a reinstauração ou não da MPU

- tipo: data | opcional | condição: Q145 = Sim
- orientação:

  > Indicar a data em que o juiz deferiu ou não o pedido de reinstauração das MPUs

### Q150. Transcrição da decisão sobre a reinstauração da MPU

- tipo: texto livre | opcional | condição: Q145 = Sim
- orientação:

  > Transcreva integralmente a decisão que deferiu ou não o pedido de reinstauração das MPUs

### Q151. A vítima manifestou interesse em representar criminalmente contra o autor?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar nos documentos do processo se a vítima demonstrou interesse em ver o autor processado criminalmente. Se o processo não trouxer manifestação da vítima sobre isso, responda "não".

### Q152. Há notícia de instauração de inquérito policial?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar se há notícia de que foi instaurado inquérito policial a partir dos fatos (número do inquérito, portaria de instauração ou ofício da autoridade policial informando a instauração). O simples registro do boletim de ocorrência não indica a instauração de inquérito.

## Seção 9: Outras demandas

*condição de exibição da seção: Q1 = Sim*

### Q153. Houve prisão em flagrante do autor?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar nos documentos do processo se houve ou não prisão em flagrante

### Q154. Há solicitação de MPU envolvendo direito de família?

- tipo: múltipla escolha | obrigatória
- opções:
  - Restrição ou suspensão de visitas
  - Prestação de alimentos para a vítima
  - Prestação de alimentos para filho(s)
  - Guarda do(s) filho(s)
  - Outros
  - Não
  - Não informado
- orientação:

  > Verificar se entre as MPUs solicitadas há alguma sobre questão ligada ao direito de família

### Q155. Especificação das outras solicitações de MPU envolvendo direito de família

- tipo: texto livre | opcional | condição: Q154 = Outros
- orientação:

  > Em caso de se tratar de demanda ligada a direito de família diversa das listadas anteriormente, especifique qual o assunto

### Q156. Há informação sobre ação de separação entre as partes?

- tipo: booleana (sim/não) | obrigatória
- orientação:

  > Verificar se é informado no processo a existência de um processo judicial de divórcio ou dissolução de união estável entre as partes. Se não houver essa informação, responda "não".

### Q157. A vítima manifestou interesse em demandas de família (fora da sede de medida protetiva)?

- tipo: múltipla escolha | obrigatória
- opções:
  - Divórcio
  - Guarda
  - Visita
  - Prestação de alimentos para a vítima
  - Prestação de alimentos para filho(s)
  - Outros
  - Não
- orientação:

  > Atenção, nessa questão não se trata de pedido para ser analisado neste processo de MPU, se for o caso, assinalar na questão "Há solicitação de MPU envolvendo direito de família?", mas a simples demonstração, no relato, por exemplo, de interesse nessas questões, existindo ou não outros processos. Se não houver manifestação de interesse em demandas de família, assinale "Não". O interesse conta inclusive quando não há processo de família em andamento nem MPU de família solicitada.

### Q158. Especificação das outras demandas de família

- tipo: texto livre | opcional | condição: Q157 = Outros
- orientação:

  > Em caso de se tratar de demanda ligada a direito de família diversa das listadas anteriormente, especifique qual o assunto

### Q159. Há notícia de distribuição de outro(s) processo(s) em varas de família?

- tipo: múltipla escolha | obrigatória | **fora da avaliação por LLM**
- opções:
  - Divórcio
  - Guarda
  - Visita
  - Prestação de alimentos para a vítima
  - Prestação de alimentos para filho(s)
  - Outros
  - Não
- orientação:

  > Verificar se é informado no processo a existência de outro processo entre as partes versando sobre questão de direito de família (com exceção de processos de divórcio ou dissolução de união estável)
