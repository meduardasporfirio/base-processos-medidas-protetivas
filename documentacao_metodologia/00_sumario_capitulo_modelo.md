# Capítulo-modelo de metodologia: sumário e mapa de uso

Este diretório contém o material de base para o capítulo de metodologia de dissertações de mestrado e doutorado que usem os dados desta pesquisa. Cada arquivo corresponde a uma seção do capítulo e foi escrito para ser adaptado, não copiado: os números vêm do banco da plataforma na data da extração, e as informações que dependem de documentos ou de decisões institucionais externas ao sistema estão marcadas com **[CONFIRMAR]**.

| Seção do capítulo | Arquivo |
|---|---|
| 1. Contexto e problema; 2. Desenho do estudo | `01_desenho_da_pesquisa.md` |
| 3. Instrumento: livro de códigos | `02_livro_de_codigos.md` |
| 4. Codificação humana e adjudicação | `03_codificacao_humana_e_adjudicacao.md` |
| 5. Confiabilidade entre codificadoras | `04_concordancia_entre_anotadoras.md` |
| 6. Codificação por LLM | `05_validacao_da_llm.md` |
| 7. Validação contra o gold (métricas e teste) | `06_metricas_e_formulas.md`, `../03_resultados_agregados/` e `../03_resultados_agregados/teste_resultados.md` |
| 8. Decisões metodológicas | `07_decisoes_e_opcoes_tomadas.md` |
| 9. Erros, incidentes e correções | `08_erros_incidentes_correcoes.md` |
| 10. Limitações e ameaças à validade | `09_limitacoes_e_ameacas_a_validade.md` |
| 11. Ética, LGPD e sigilo | `10_etica_lgpd_sigilo.md` |
| 12. Reprodutibilidade e implantação | `../04_fabric/` |
| Glossário e referências | `11_glossario_e_referencias.md` e `../06_referencias/` |

**Tipo de estudo.** Análise de conteúdo jurídica quantitativa: um livro de códigos aplicado por codificadoras humanas a um corpus de processos judiciais, com confiabilidade entre codificadoras e adjudicação das divergências, seguida da validação de um modelo de linguagem como codificador, comparando suas respostas ao padrão de referência (gold) produzido pelas humanas.

**Aviso central de leitura.** O desenvolvimento (ajuste das orientações) foi feito no conjunto de treino (160 processos). Em 18/10/2026, com os projetos congelados, o conjunto de teste (40 processos) foi avaliado uma única vez: acurácia média de 0,936 no teste combinado de G1 e G2, contra 0,923 no treino combinado, sem sinal de sobreajuste (`../03_resultados_agregados/teste_resultados.md`). Prefira os números do teste para descrever o desempenho, e os do treino para descrever o processo de desenvolvimento.
