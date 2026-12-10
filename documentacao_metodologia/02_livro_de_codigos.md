# 3. Instrumento: o livro de códigos

## 3.1 Estrutura

O questionário tem 159 perguntas em 10 seções, numeradas de Q1 a Q159 na ordem do instrumento (as numerações dos arquivos de resultados usam a mesma convenção). Texto integral em `../02_instrumentos/questionario_G1.md` e, em formato tabular, `../02_instrumentos/estrutura_G1.csv`.

| Tipo de pergunta | Quantidade |
|---|---|
| Categórica (uma opção) | 54 |
| Texto livre | 38 |
| Múltipla escolha | 31 |
| Booleana (sim/não) | 18 |
| Data | 13 |
| Numérica | 5 |

- 74 perguntas são **condicionais** (só aparecem quando uma resposta anterior satisfaz uma condição; ver `../02_instrumentos/regras_condicionais_e_derivadas.md`).
- 4 seções são **repetíveis**, com 64 perguntas no total: perfil da vítima, perfil do autor, dinâmica do relacionamento e histórico de escalada e reincidência. Permitem várias instâncias por processo (várias vítimas, autores ou relações).
- 1 pergunta (Q159) foi **excluída da avaliação por LLM** por decisão da coordenação (baixa concordância e redundância com a Q82), mantendo-se as respostas humanas.
- 38 perguntas de texto livre não entram nas métricas, porque respostas redigidas de formas diferentes não são comparáveis por igualdade.

## 3.2 Anatomia de uma pergunta

Cada pergunta tem: enunciado; tipo; opções fechadas (nas categóricas, booleanas e de múltipla escolha); **orientação** (instrução sobre onde procurar a informação, como interpretá-la e o que registrar quando ela falta); condição de exibição; obrigatoriedade; e marcação de exclusão da avaliação. A orientação é o principal instrumento de padronização: é o texto que as anotadoras leem e que a LLM recebe, ao lado do enunciado, no bloco de perguntas.

## 3.3 Convenção para a ausência de informação

A ausência de informação é a maior fonte de divergência no instrumento. A pesquisa chegou à convenção de que cada pergunta declare, na orientação, o que registrar quando o processo não traz o dado, e a convenção varia por pergunta: em algumas, a ausência vale "não" (por exemplo, a existência de ação de separação e o interesse em representar), em outras vale "não informado" (por exemplo, a existência de empresa em comum e a ameaça de morte). O sentido de "não" é "o processo afirma ou indica que não", e o de "não informado" é "o processo não trata do assunto". Definir essa regra explicitamente, pergunta a pergunta, foi a alteração de maior efeito sobre a coincidência entre LLM e gold (ver `07_decisoes_e_opcoes_tomadas.md`).

## 3.4 Lições de redação do livro de códigos

A análise das divergências mostrou problemas recorrentes, que valem como orientação para futuros livros de códigos:

1. **Termos vagos.** "Há notícia de instauração de inquérito policial?" admite leituras diferentes (qualquer menção a inquérito? número do inquérito? portaria?). A concordância entre as anotadoras foi baixa e o texto dos processos não distinguia as respostas.
2. **Orientação de outra pergunta.** Em três casos a orientação descrevia outro assunto (instruções de cópia de texto numa pergunta de medidas concedidas; texto sobre prisão em flagrante numa pergunta sobre inquérito; cláusula de moradia numa pergunta sobre empresa em comum). A LLM, que obedece à orientação ao pé da letra, errou nesses casos; as anotadoras, que conheciam o contexto, não.
3. **Falta de regra para a ausência de informação** (ver 3.3).
4. **Categorias que se sobrepõem** (cônjuge atual, amasiados e ex-cônjuge) sem critério de distinção.
5. **Categorias sem definição operacional** ("deferiu parcialmente": a partir de quantas medidas negadas?).
6. **Atendimento de rotina versus ajuda ao episódio.** Sem a distinção, a LLM contava como ajuda o registro do BO na delegacia.

## 3.5 Versionamento do instrumento

O questionário existe em uma única versão (versão 1), editada no lugar ao longo da pesquisa. Só em 18/10/2026, antes da avaliação do teste, os questionários foram travados e os projetos congelados, com registro do instrumento e dos prompts em tabelas próprias do banco. A plataforma só passou a preservar o texto anterior das orientações a partir de 14/10/2026 (tabelas de backup); as alterações anteriores não estão preservadas. O arquivo `../02_instrumentos/evolucao_das_orientacoes.md` reúne o que foi preservado. Recomenda-se, em novas pesquisas, congelar uma versão do instrumento antes de cada rodada de avaliação.
