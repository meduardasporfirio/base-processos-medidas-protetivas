# Análise descritiva das respostas do questionário (pesquisa da Maria Eduarda)
#
# Lê a tabulação agregada (sem dados individuais) gerada pelo notebook 70_tabulacao_perguntas e
# grava, em maria_eduarda/analise/: figuras/*.png, proporcoes_ic.csv e estatisticas.md.
#
# Uso (da raiz do projeto): Rscript maria_eduarda/analise/analise_descritiva.R
# Contagens abaixo de 5 vêm suprimidas ("n<5") e entram como ausentes; nos testes, como zero.

suppressPackageStartupMessages({
  library(tidyverse)
  library(jsonlite)
  library(patchwork)
  library(ragg)
})

args <- commandArgs(trailingOnly = TRUE)
raiz <- if (length(args) >= 1) args[[1]] else "."
dir_res <- file.path(raiz, "maria_eduarda/resultados")
dir_out <- file.path(raiz, "maria_eduarda/analise")
dir_fig <- file.path(dir_out, "figuras")
dir.create(dir_fig, recursive = TRUE, showWarnings = FALSE)

# ---- leitura -------------------------------------------------------------------------------

j <- read_json(file.path(dir_res, "tabulacao_producao_gpt6luna_v3_amostra_2025.json"))
val_aceite <- read_json(file.path(dir_res, "validacao_perguntas.json"))
ctx <- j$contexto
perg <- j$perguntas
N_ESCOPO <- ctx$processos_no_escopo

num <- \(x) if (is.numeric(x)) as.numeric(x) else NA_real_  # "n<5" vira NA

valores <- perg |>
  imap(\(p, q) {
    if (is.null(p$valores)) return(NULL)
    p$valores |>
      map(\(v) tibble(q = as.integer(q), valor = v$valor, n = num(v$processos))) |>
      list_rbind()
  }) |>
  list_rbind()

situ <- perg |>
  imap(\(p, q) tibble(q = as.integer(q), situacao = names(p$situacoes),
                      n = map_dbl(p$situacoes, num))) |>
  list_rbind()

cruz <- j$cruzamentos |>
  map(\(c) {
    c$celulas |>
      map(\(x) tibble(a = x$a, b = x$b, n = num(x$processos))) |>
      list_rbind() |>
      mutate(qa = c$linhas, qb = c$colunas)
  }) |>
  list_rbind()

# ---- utilitários ---------------------------------------------------------------------------

COR <- list(azul = "#2a78d6", laranja = "#eb6834", aqua = "#1baf7a",
            cinza = "#c3c2b7", tinta = "#0b0b0b", tinta2 = "#52514e", grade = "#e6e5e1",
            fundo = "#fcfcfb")
FONTE <- "Liberation Sans"

pct_txt <- \(x, d = 1) paste0(formatC(100 * x, format = "f", digits = d, big.mark = ".", decimal.mark = ","), "%")
int_txt <- \(x) formatC(x, format = "d", big.mark = ".", decimal.mark = ",")

wilson <- \(x, n) {
  if (is.na(x) || is.na(n) || n == 0) return(tibble(lo = NA_real_, hi = NA_real_))
  ci <- suppressWarnings(prop.test(x, n, correct = FALSE)$conf.int)
  tibble(lo = ci[[1]], hi = ci[[2]])
}

com_ic <- \(df) {
  df |>
    mutate(pct = n / base, ci = map2(n, base, wilson)) |>
    unnest(ci)
}

tema <- \(base_size = 11) {
  theme_minimal(base_size = base_size, base_family = FONTE) +
    theme(
      plot.background = element_rect(fill = COR$fundo, colour = NA),
      panel.grid.minor = element_blank(),
      panel.grid.major = element_line(colour = COR$grade, linewidth = .3),
      axis.text = element_text(colour = COR$tinta2),
      axis.title = element_text(colour = COR$tinta2, size = base_size - 1),
      plot.title = element_text(colour = COR$tinta, face = "bold", size = base_size + 1),
      plot.subtitle = element_text(colour = COR$tinta2, size = base_size - 1),
      plot.caption = element_text(colour = COR$tinta2, size = base_size - 3, hjust = 0),
      legend.text = element_text(colour = COR$tinta2),
      legend.title = element_blank(),
      strip.text = element_text(colour = COR$tinta, face = "bold", hjust = 0),
      plot.title.position = "plot"
    )
}

eixo_pct <- scale_x_continuous(labels = \(x) pct_txt(x, 0), expand = expansion(mult = c(0, .18)))

salvar <- \(g, nome, largura = 9, altura = 6) {
  ggsave(file.path(dir_fig, nome), g, width = largura, height = altura, dpi = 200,
         device = ragg::agg_png, bg = COR$fundo)
}

fonte <- glue::glue("Amostra aleatória de 2025 (gpt-6-luna, instrumento v3), {int_txt(N_ESCOPO)} processos no escopo. ",
                    "Barras de erro: IC 95% de Wilson.")
fonte_sem_ic <- glue::glue("Amostra aleatória de 2025 (gpt-6-luna, instrumento v3), {int_txt(N_ESCOPO)} processos no escopo.")

agrupar <- \(q, mapa) {
  valores |>
    filter(q == !!q, valor %in% names(mapa)) |>
    mutate(rotulo = unname(mapa[valor])) |>
    group_by(rotulo) |>
    summarise(supr = any(is.na(n)), n = sum(n, na.rm = TRUE), .groups = "drop")
}

# ---- 1. perfil de vítima e autor -----------------------------------------------------------

mapa_faixa <- c("Criança (0–11 anos)" = "Criança", "Adolescente (12–17 anos)" = "Adolescente",
                "Adulta (18–59 anos)" = "Adulto(a)", "Idosa (60 anos ou mais)" = "Idoso(a)")
mapa_raca <- c("Branca" = "Branca", "Parda" = "Parda", "Preta" = "Preta", "Amarela" = "Outras",
               "Indígena" = "Outras", "Albina" = "Outras")
mapa_esc <- c("Analfabeto" = "Até fundamental incompleto", "1º Grau incompleto" = "Até fundamental incompleto",
              "1º Grau completo" = "Fundamental completo", "2º grau incompleto" = "Médio incompleto",
              "2º Grau completo" = "Médio completo", "Superior incompleto" = "Superior incompleto",
              "Superior completo" = "Superior completo ou mais", "Pós-graduação" = "Superior completo ou mais")

perfil <- \(qv, qa, mapa, ordem, variavel) {
  bind_rows(agrupar(qv, mapa) |> mutate(papel = "Vítima"), agrupar(qa, mapa) |> mutate(papel = "Autor")) |>
    group_by(papel) |>
    mutate(base = sum(n)) |>
    ungroup() |>
    com_ic() |>
    mutate(rotulo = factor(rotulo, levels = ordem), variavel = variavel)
}

d_perfil <- bind_rows(
  perfil(31, 53, mapa_faixa, unique(mapa_faixa), "Faixa etária"),
  perfil(34, 56, mapa_raca, c("Branca", "Parda", "Preta", "Outras"), "Raça/cor"),
  perfil(41, 61, mapa_esc, unique(mapa_esc), "Escolaridade")
) |>
  mutate(papel = factor(papel, levels = c("Vítima", "Autor")))

painel_perfil <- \(v, mostrar_legenda = FALSE) {
  d <- d_perfil |> filter(variavel == v)
  ggplot(d, aes(pct, fct_rev(rotulo), fill = papel)) +
    geom_col(position = position_dodge(width = .78), width = .7, colour = COR$fundo, linewidth = .6) +
    geom_text(aes(label = if_else(supr & n == 0, "menos de 5", pct_txt(pct))),
              position = position_dodge(width = .78), hjust = -.15,
              size = 3, colour = COR$tinta2, family = FONTE) +
    scale_fill_manual(values = c("Vítima" = COR$azul, "Autor" = COR$laranja)) +
    eixo_pct +
    labs(title = v, x = NULL, y = NULL) +
    tema() + theme(panel.grid.major.y = element_blank())
}

g1 <- (painel_perfil("Faixa etária") / painel_perfil("Raça/cor") / painel_perfil("Escolaridade")) +
  plot_layout(guides = "collect", heights = c(4, 4, 6)) +
  plot_annotation(
    title = "Perfil da vítima e do autor entre os processos com a informação",
    subtitle = "Percentual dentro de cada papel; \"sem informação\" fica fora do denominador (ver figura 2)",
    caption = fonte_sem_ic, theme = tema()
  ) & theme(legend.position = "top")
salvar(g1, "fig1_perfil.png", 8.5, 9)

# ---- 2. informação ausente -----------------------------------------------------------------

vars_sem_info <- tribble(
  ~variavel, ~papel, ~q,
  "Raça/cor", "Vítima", 34L, "Raça/cor", "Autor", 56L,
  "Escolaridade", "Vítima", 41L, "Escolaridade", "Autor", 61L,
  "Moradia", "Vítima", 35L, "Moradia", "Autor", 57L,
  "Faixa etária", "Vítima", 31L, "Faixa etária", "Autor", 53L,
  "Nacionalidade", "Vítima", 32L, "Nacionalidade", "Autor", 54L,
  "Deficiência ou doença limitante", "Vítima", 47L,
  "Dificuldade financeira ou desemprego", "Autor", 65L
)

supr_sem <- situ |> filter(situacao == "sem_informacao") |> transmute(q, suprimido = is.na(n))
d_sem <- vars_sem_info |>
  left_join(situ |> filter(situacao %in% c("respondida", "sem_informacao")) |>
              pivot_wider(names_from = situacao, values_from = n, values_fill = 0), by = "q") |>
  mutate(across(c(respondida, sem_informacao), \(x) replace_na(x, 0))) |>  # suprimido (<5) vira zero
  mutate(n = sem_informacao, base = respondida + sem_informacao) |>
  com_ic() |>
  left_join(supr_sem, by = "q") |>
  mutate(papel = factor(papel, levels = c("Vítima", "Autor"))) |>
  complete(variavel, papel)  # células sem o papel ficam vazias, e as barras mantêm a mesma largura

ordem_sem <- d_sem |> group_by(variavel) |> summarise(m = max(pct, na.rm = TRUE)) |> arrange(m) |> pull(variavel)
maior <- d_sem |> filter(!is.na(pct)) |> slice_max(pct, n = 1)
PD <- position_dodge(width = .8)

g2 <- ggplot(d_sem, aes(pct, factor(variavel, levels = ordem_sem), fill = papel)) +
  geom_col(position = PD, width = .8, colour = COR$fundo, linewidth = .6) +
  geom_errorbar(aes(xmin = lo, xmax = hi), position = PD, width = .3,
                colour = COR$tinta2, linewidth = .35, orientation = "y") +
  geom_text(aes(x = replace_na(hi, 0), label = if_else(is.na(pct), "", if_else(suprimido & n == 0, "menos de 5", pct_txt(pct)))),
            position = PD, hjust = -.2, size = 3, colour = COR$tinta2, family = FONTE) +
  scale_fill_manual(values = c("Vítima" = COR$azul, "Autor" = COR$laranja)) +
  scale_x_continuous(labels = \(x) pct_txt(x, 0), expand = expansion(mult = c(0, .14))) +
  labs(title = "Informação ausente nos autos, por variável",
       subtitle = glue::glue("Percentual de processos em que o dado não consta; a maior lacuna é {str_to_lower(maior$variavel)} ({str_to_lower(maior$papel)})"),
       x = NULL, y = NULL, caption = fonte) +
  tema() + theme(panel.grid.major.y = element_blank(), legend.position = "top")
salvar(g2, "fig2_informacao_ausente.png", 8.5, 5)

# ---- 3. tempo e dia da semana --------------------------------------------------------------

dt <- perg[["5"]]$datas
ordem_dias <- c("0 (mesmo dia)", "1 a 2", "3 a 7", "8 a 30", "31 a 90", "91 a 365", "mais de 365")
rot_dias <- c("Mesmo dia", "1 a 2 dias", "3 a 7 dias", "8 a 30 dias", "31 a 90 dias", "91 a 365 dias", "Mais de 1 ano")
d_dias <- tibble(faixa = names(dt$dias_ate_o_ajuizamento), n = map_dbl(dt$dias_ate_o_ajuizamento, num)) |>
  filter(faixa %in% ordem_dias) |>
  mutate(faixa = factor(faixa, levels = ordem_dias, labels = rot_dias), base = sum(n)) |>
  com_ic()

g3a <- ggplot(d_dias, aes(faixa, pct)) +
  geom_col(fill = COR$azul, width = .7) +
  geom_errorbar(aes(ymin = lo, ymax = hi), width = .2, colour = COR$tinta2, linewidth = .35) +
  geom_text(aes(y = hi, label = pct_txt(pct)), vjust = -.5, size = 3, colour = COR$tinta2, family = FONTE) +
  scale_y_continuous(labels = \(x) pct_txt(x, 0), expand = expansion(mult = c(0, .15))) +
  labs(title = "Tempo do fato ao ajuizamento", subtitle = "Proporção dos processos por faixa de dias", x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.x = element_blank(), axis.text.x = element_text(angle = 20, hjust = 1))

ordem_sem_dia <- c("segunda", "terça", "quarta", "quinta", "sexta", "sábado", "domingo")
d_dow <- tibble(dia = names(dt$por_dia_da_semana), n = map_dbl(dt$por_dia_da_semana, num)) |>
  mutate(dia = factor(dia, levels = ordem_sem_dia), base = sum(n),
         fim = dia %in% c("sábado", "domingo")) |>
  com_ic()

g3b <- ggplot(d_dow, aes(dia, pct, fill = fim)) +
  geom_col(width = .7) +
  geom_hline(yintercept = 1 / 7, colour = COR$tinta2, linewidth = .4) +
  geom_errorbar(aes(ymin = lo, ymax = hi), width = .2, colour = COR$tinta2, linewidth = .35) +
  geom_text(aes(y = .006, label = pct_txt(pct), colour = fim), vjust = 0, size = 3.2, family = FONTE) +
  scale_colour_manual(values = c("FALSE" = COR$tinta, "TRUE" = "#ffffff"), guide = "none") +
  scale_fill_manual(values = c("FALSE" = COR$cinza, "TRUE" = COR$azul), guide = "none") +
  scale_y_continuous(labels = \(x) pct_txt(x, 0), expand = expansion(mult = c(0, .15))) +
  labs(title = "Dia da semana do fato", subtitle = "Linha: distribuição uniforme (14,3% por dia)", x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.x = element_blank())

g3 <- (g3a | g3b) +
  plot_annotation(title = "Quando ocorre a violência e quando o pedido chega ao Judiciário",
                  subtitle = "Pedidos chegam em poucos dias; fins de semana concentram mais fatos que o esperado",
                  caption = fonte, theme = tema())
salvar(g3, "fig3_tempo.png", 10, 4.8)

# ---- 4. relação ----------------------------------------------------------------------------

d_vinc <- valores |>
  filter(q == 73) |>
  mutate(rotulo = case_when(
    valor == "Romântico/sexual" ~ "Romântico ou sexual",
    valor == "Parentesco" ~ "Parentesco",
    str_detect(valor, "^Sem relação") ~ "Sem relação íntima de afeto",
    TRUE ~ "Amizade ou trabalho")) |>
  group_by(rotulo) |>
  summarise(n = sum(n, na.rm = TRUE), .groups = "drop") |>
  filter(n > 0) |>
  mutate(base = situ |> filter(q == 73, situacao %in% c("respondida", "sem_informacao")) |> pull(n) |> sum(na.rm = TRUE)) |>
  com_ic()

g4a <- ggplot(d_vinc, aes(pct, fct_reorder(rotulo, pct))) +
  geom_col(fill = COR$azul, width = .65) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .2, colour = COR$tinta2, linewidth = .35, orientation = "y") +
  geom_text(aes(x = hi, label = pct_txt(pct)), hjust = -.2, size = 3, colour = COR$tinta2, family = FONTE) +
  eixo_pct + labs(title = "Vínculo entre vítima e autor", x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank())

s82 <- situ |> filter(q == 82) |> select(situacao, n) |> deframe()
v82 <- valores |> filter(q == 82)
n_nao <- v82 |> filter(valor == "Não") |> pull(n)
n_ni <- s82[["sem_informacao"]]
n_base82 <- s82[["respondida"]] + s82[["sem_informacao"]]
d_82 <- tibble(rotulo = c("Não há conflito", "Sem informação", "Algum conflito"),
               n = c(n_nao, n_ni, n_base82 - n_nao - n_ni), base = n_base82) |> com_ic()

g4b <- ggplot(d_82, aes(pct, fct_reorder(rotulo, pct))) +
  geom_col(fill = COR$azul, width = .65) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .2, colour = COR$tinta2, linewidth = .35, orientation = "y") +
  geom_text(aes(x = hi, label = pct_txt(pct)), hjust = -.2, size = 3, colour = COR$tinta2, family = FONTE) +
  eixo_pct +
  labs(title = "Conflito prévio de guarda, visita ou pensão",
       subtitle = glue::glue("Só nos {int_txt(n_base82)} processos com filhos (Q82)"), x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank())

sim_nao <- \(q) {
  v <- valores |> filter(q == !!q)
  n_sim <- v |> filter(valor == "Sim") |> pull(n)
  n_nao <- v |> filter(valor == "Não") |> pull(n)
  tibble(n = n_sim, base = n_sim + n_nao) |> com_ic()
}
d_sn <- bind_rows(
  sim_nao(151) |> mutate(rotulo = "Vítima quer representar criminalmente (Q151)"),
  sim_nao(156) |> mutate(rotulo = "Há ação de separação entre as partes (Q156)")
)
g4c <- ggplot(d_sn, aes(pct, rotulo)) +
  geom_col(fill = COR$azul, width = .55) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .2, colour = COR$tinta2, linewidth = .35, orientation = "y") +
  geom_text(aes(x = hi, label = pct_txt(pct)), hjust = -.2, size = 3, colour = COR$tinta2, family = FONTE) +
  eixo_pct + labs(title = "Respostas \"sim\" nas perguntas booleanas", x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank())

g4 <- (g4a / g4b / g4c) + plot_layout(heights = c(3, 2.4, 2)) +
  plot_annotation(title = "Relação entre as partes",
                  subtitle = "Relações românticas ou sexuais e de parentesco concentram quase todos os casos",
                  caption = fonte, theme = tema())
salvar(g4, "fig4_relacao.png", 8.5, 8)

# ---- 5. vara e decisão ---------------------------------------------------------------------

varas <- c("Especializada de Violência Doméstica e Familiar contra a Mulher" = "Especializada",
           "Criminal comum" = "Criminal comum", "Vara de Competência Cumulativa" = "Competência cumulativa",
           "Vara única" = "Vara única")
decisoes <- c("Deferiu as MPUs solicitadas" = "Deferiu integralmente",
              "Deferiu parcialmente as MPUs solicitas" = "Deferiu em parte",
              "Indeferiu o pedido" = "Indeferiu")

d_dec <- cruz |>
  filter(qa == 123, qb == 117, a %in% names(decisoes), b %in% names(varas)) |>
  mutate(decisao = factor(unname(decisoes[a]), levels = unname(decisoes)),
         vara = unname(varas[b]), n = replace_na(n, 0)) |>
  group_by(vara) |>
  mutate(base = sum(n)) |>
  ungroup() |>
  com_ic()
ordem_vara <- d_dec |> filter(decisao == "Indeferiu") |> arrange(pct) |> pull(vara)
d_dec <- d_dec |> mutate(vara = factor(vara, levels = ordem_vara))
rotulos_vara <- d_dec |> distinct(vara, base) |>
  mutate(rotulo = glue::glue("{vara}\n(n = {int_txt(base)})")) |> arrange(match(vara, ordem_vara))
d_dec <- d_dec |> mutate(vara = factor(vara, levels = ordem_vara, labels = rotulos_vara$rotulo))

fill_dec <- c("Deferiu integralmente" = COR$azul, "Deferiu em parte" = COR$laranja, "Indeferiu" = COR$aqua)
g5a <- ggplot(d_dec, aes(pct, vara, fill = fct_rev(decisao))) +
  geom_col(position = position_stack(), width = .7, colour = COR$fundo, linewidth = .8) +
  geom_text(aes(label = pct_txt(pct, 0), colour = decisao == "Deferiu integralmente"),
            position = position_stack(vjust = .5), size = 3, family = FONTE, show.legend = FALSE) +
  scale_colour_manual(values = c("TRUE" = "#ffffff", "FALSE" = COR$tinta)) +
  scale_fill_manual(values = fill_dec, breaks = names(fill_dec)) +
  scale_x_continuous(labels = \(x) pct_txt(x, 0), expand = expansion(mult = c(0, .02))) +
  labs(title = "Decisão sobre o primeiro pedido, por tipo de vara", x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank(), legend.position = "top")

d_ind <- d_dec |> filter(decisao == "Indeferiu")
taxa_geral <- sum(d_ind$n) / sum(d_ind$base)
g5b <- ggplot(d_ind, aes(pct, vara)) +
  geom_vline(xintercept = taxa_geral, colour = COR$tinta2, linewidth = .4) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .18, colour = COR$tinta2, linewidth = .5, orientation = "y") +
  geom_point(colour = COR$azul, size = 3.2) +
  geom_text(aes(x = hi, label = pct_txt(pct)), hjust = -.3, size = 3, colour = COR$tinta2, family = FONTE) +
  scale_x_continuous(labels = \(x) pct_txt(x, 0), expand = expansion(mult = c(.02, .3))) +
  labs(title = "Percentual de indeferimento", subtitle = "Linha: taxa das quatro varas somadas", x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank(), axis.text.y = element_blank())

g5 <- (g5a | g5b) + plot_layout(widths = c(1.7, 1)) +
  plot_annotation(title = "Varas especializadas indeferem mais; varas únicas deferem mais",
                  subtitle = "Juizado Especial Criminal e \"outra\" ficam fora (menos de 35 processos cada)",
                  caption = str_wrap(paste(fonte, "Fora: encaminhados ao setor técnico. \"Deferiu em parte\" tende a ser superestimado (viés do modelo na Q123)."), 140),
                  theme = tema())
salvar(g5, "fig5_vara_decisao.png", 10.5, 4.8)

# ---- 6. medidas concedidas -----------------------------------------------------------------

rot_medida <- \(v) case_when(
  str_detect(v, "^Proibição de contato") ~ "Proibição de contato",
  str_detect(v, "^Proibição de aproximação") ~ "Proibição de aproximação",
  str_detect(v, "frequentar lugares") ~ "Proibição de frequentar lugares",
  str_detect(v, "^Afastamento do agressor") ~ "Afastamento do lar",
  str_detect(v, "^Encaminhamento da ofendida") ~ "Encaminhamento da ofendida a programa",
  str_detect(v, "^Comparecimento do agressor") ~ "Programa de reeducação do agressor",
  str_detect(v, "^Recondução") ~ "Recondução da ofendida ao domicílio",
  str_detect(v, "^Acompanhamento psicossocial") ~ "Acompanhamento psicossocial do agressor",
  str_detect(v, "^Restrição ou suspensão das visitas") ~ "Restrição ou suspensão de visitas",
  str_detect(v, "^Suspensão da posse") ~ "Restrição do porte de armas",
  v == "Outra" ~ "Outra medida",
  TRUE ~ NA_character_)
base134 <- situ |> filter(q == 134, situacao == "respondida") |> pull(n)
d_med <- valores |>
  filter(q == 134) |>
  mutate(rotulo = rot_medida(valor)) |>
  filter(!is.na(rotulo), !is.na(n)) |>
  mutate(base = base134) |>
  com_ic()

g6a <- ggplot(d_med, aes(pct, fct_reorder(rotulo, pct))) +
  geom_col(fill = COR$azul, width = .65) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .25, colour = COR$tinta2, linewidth = .35, orientation = "y") +
  geom_text(aes(x = hi, label = pct_txt(pct)), hjust = -.2, size = 3, colour = COR$tinta2, family = FONTE) +
  eixo_pct +
  labs(title = "Medidas concedidas", subtitle = glue::glue("Percentual dos {int_txt(base134)} processos com deferimento"),
       x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank())

lista_k <- perg[["134"]]$opcoes_por_processo
d_k <- tibble(k = names(lista_k), n = map_dbl(lista_k, num)) |>
  filter(!is.na(n)) |> mutate(k = factor(k, levels = sort(as.integer(k))), base = sum(n)) |> com_ic()
g6b <- ggplot(d_k, aes(k, pct)) +
  geom_col(fill = COR$azul, width = .7) +
  geom_text(aes(label = pct_txt(pct)), vjust = -.5, size = 3, colour = COR$tinta2, family = FONTE) +
  scale_y_continuous(labels = \(x) pct_txt(x, 0), expand = expansion(mult = c(0, .15))) +
  labs(title = "Número de medidas por decisão", x = "Medidas concedidas na decisão", y = NULL) +
  tema() + theme(panel.grid.major.x = element_blank())

de_vara <- cruz |>
  filter(qa == 123, qb == 117, a %in% names(decisoes)[1:2], b %in% names(varas)) |>
  group_by(vara = unname(varas[b])) |>
  summarise(base = sum(replace_na(n, 0)), .groups = "drop")
med_vara <- cruz |>
  filter(qa == 134, qb == 117, b %in% names(varas), rot_medida(a) %in% c("Proibição de frequentar lugares", "Afastamento do lar")) |>
  mutate(vara = unname(varas[b]), medida = rot_medida(a), n = replace_na(n, 0)) |>
  select(vara, medida, n) |>
  left_join(de_vara, by = "vara") |>
  com_ic() |>
  mutate(vara = factor(vara, levels = unname(varas)))

g6c <- ggplot(med_vara, aes(pct, fct_rev(vara), colour = medida)) +
  geom_errorbar(aes(xmin = lo, xmax = hi), position = position_dodge(width = .5), width = .2, linewidth = .5,
                orientation = "y") +
  geom_point(position = position_dodge(width = .5), size = 3) +
  geom_text(aes(x = hi, label = pct_txt(pct, 0)), position = position_dodge(width = .5), hjust = -.3, size = 3,
            colour = COR$tinta2, family = FONTE) +
  scale_colour_manual(values = c("Proibição de frequentar lugares" = COR$azul, "Afastamento do lar" = COR$laranja),
                      labels = c("Proibição de frequentar lugares" = "Frequentar lugares", "Afastamento do lar" = "Afastamento do lar")) +
  scale_x_continuous(labels = \(x) pct_txt(x, 0), expand = expansion(mult = c(.02, .15)), limits = c(0, NA)) +
  labs(title = "Medidas que variam com a vara", subtitle = "Entre as decisões com deferimento", x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank(), legend.position = "top", legend.justification = "left")

g6 <- (g6a | (g6b / g6c)) + plot_layout(widths = c(1.35, 1)) +
  plot_annotation(title = "Medidas de distanciamento dominam; as demais são raras",
                  subtitle = "Contato e aproximação aparecem em quase todas as decisões; a proibição de frequentar lugares varia entre varas",
                  caption = fonte, theme = tema())
salvar(g6, "fig6_medidas.png", 11, 7)

# ---- 7. direito de família -----------------------------------------------------------------

base_fam <- situ |> filter(q == 154, situacao %in% c("respondida", "sem_informacao")) |> pull(n) |> sum()
rot_fam <- c("Restrição ou suspensão de visitas" = "Restrição ou suspensão de visitas",
             "Guarda do(s) filho(s)" = "Guarda dos filhos",
             "Prestação de alimentos para filho(s)" = "Alimentos para os filhos",
             "Prestação de alimentos para a vítima" = "Alimentos para a vítima", "Outros" = "Outros")
d_154 <- valores |> filter(q == 154, valor %in% names(rot_fam), !is.na(n)) |>
  mutate(rotulo = unname(rot_fam[valor]), base = base_fam) |> com_ic()
n_pedido154 <- base_fam - (valores |> filter(q == 154, valor %in% c("Não", "Não informado")) |> pull(n) |> sum())
p154 <- n_pedido154 / base_fam

g7a <- ggplot(d_154, aes(pct, fct_reorder(rotulo, pct))) +
  geom_col(fill = COR$azul, width = .65) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .22, colour = COR$tinta2, linewidth = .35, orientation = "y") +
  geom_text(aes(x = hi, label = pct_txt(pct)), hjust = -.2, size = 3, colour = COR$tinta2, family = FONTE) +
  eixo_pct +
  labs(title = "Pedido de MPU envolvendo direito de família (Q154)",
       subtitle = glue::glue("{pct_txt(p154)} dos processos têm algum pedido; um processo pode ter mais de um"),
       x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank())

base_157 <- situ |> filter(q == 157, situacao == "respondida") |> pull(n)
rot_157 <- c("Divórcio" = "Divórcio", "Guarda" = "Guarda", "Prestação de alimentos para filho(s)" = "Alimentos para os filhos",
             "Visita" = "Visitas", "Outros" = "Outros", "Prestação de alimentos para a vítima" = "Alimentos para a vítima")
d_157 <- valores |> filter(q == 157, valor %in% names(rot_157), !is.na(n)) |>
  mutate(rotulo = unname(rot_157[valor]), base = base_157) |> com_ic()
p157 <- 1 - (valores |> filter(q == 157, valor == "Não") |> pull(n)) / base_157

g7b <- ggplot(d_157, aes(pct, fct_reorder(rotulo, pct))) +
  geom_col(fill = COR$azul, width = .65) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .22, colour = COR$tinta2, linewidth = .35, orientation = "y") +
  geom_text(aes(x = hi, label = pct_txt(pct)), hjust = -.2, size = 3, colour = COR$tinta2, family = FONTE) +
  eixo_pct +
  labs(title = "Interesse da vítima em demandas de família (Q157)",
       subtitle = glue::glue("{pct_txt(p157)} manifestam algum interesse; pergunta de baixa concordância humana"),
       x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank())

conf <- cruz |>
  filter(qa == 154, qb == 82, a %in% c("Restrição ou suspensão de visitas", "Não")) |>
  mutate(n = replace_na(n, 0), grupo = if_else(a == "Não", "Sem pedido de família", "Pede restrição de visitas"),
         conflito = str_starts(b, "Sim")) |>
  group_by(grupo) |>
  summarise(base = sum(n), n = sum(n * conflito), .groups = "drop") |>
  com_ic()

g7c <- ggplot(conf, aes(pct, grupo)) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .15, colour = COR$tinta2, linewidth = .5, orientation = "y") +
  geom_point(colour = COR$azul, size = 3.4) +
  geom_text(aes(x = hi, label = glue::glue("{pct_txt(pct)} (n = {int_txt(base)})")), hjust = -.15, size = 3,
            colour = COR$tinta2, family = FONTE) +
  scale_x_continuous(labels = \(x) pct_txt(x, 0), limits = c(0, .62), expand = expansion(mult = c(.02, 0))) +
  labs(title = "Conflito prévio de guarda, visita ou pensão (Q82)",
       subtitle = "Entre processos com filhos; o pedido de visitas associa-se a mais conflito prévio",
       x = NULL, y = NULL) +
  tema() + theme(panel.grid.major.y = element_blank())

g7 <- (g7a | g7b) / g7c + plot_layout(heights = c(3, 1.4)) +
  plot_annotation(title = "Direito de família dentro e fora da medida protetiva",
                  caption = fonte, theme = tema())
salvar(g7, "fig7_familia.png", 11, 7.2)

# ---- 8. qualidade da codificação -----------------------------------------------------------

nomes_q <- c(`5` = "Q5 data do fato", `31` = "Q31 faixa etária (vítima)", `32` = "Q32 nacionalidade (vítima)",
             `34` = "Q34 raça/cor (vítima)", `35` = "Q35 moradia (vítima)", `41` = "Q41 escolaridade (vítima)",
             `44` = "Q44 orientação sexual (vítima)", `45` = "Q45 expressão de gênero (vítima)",
             `46` = "Q46 pessoa trans (vítima)", `47` = "Q47 deficiência (vítima)",
             `53` = "Q53 faixa etária (autor)", `54` = "Q54 nacionalidade (autor)", `56` = "Q56 raça/cor (autor)",
             `57` = "Q57 moradia (autor)", `61` = "Q61 escolaridade (autor)", `62` = "Q62 orientação sexual (autor)",
             `63` = "Q63 expressão de gênero (autor)", `64` = "Q64 pessoa trans (autor)",
             `65` = "Q65 dificuldade financeira (autor)", `73` = "Q73 vínculo", `75` = "Q75 tipo de relacionamento",
             `82` = "Q82 conflito prévio", `117` = "Q117 vara", `123` = "Q123 decisão", `134` = "Q134 medidas concedidas",
             `151` = "Q151 representação", `154` = "Q154 pedido de família", `156` = "Q156 ação de separação",
             `157` = "Q157 interesse em família")
d_q <- val_aceite$aceite_gpt6luna_v3 |>
  imap(\(x, q) bind_rows(imap(x, \(m, div) tibble(q = q, divisao = div, acuracia = m$acuracia, pares = m$n_pares))))
d_q <- list_rbind(d_q) |>
  filter(q %in% names(nomes_q)) |>
  mutate(rotulo = nomes_q[q], divisao = if_else(divisao == "test", "Teste", "Treino"))
faixa_pares <- d_q |> group_by(divisao) |> summarise(lo = min(pares), hi = max(pares))
ordem_q <- d_q |> filter(divisao == "Teste") |> arrange(acuracia, rotulo) |> pull(rotulo)

g8 <- ggplot(d_q, aes(acuracia, factor(rotulo, levels = ordem_q), colour = divisao)) +
  geom_point(position = position_dodge(width = .5), size = 2.6) +
  scale_colour_manual(values = c("Teste" = COR$azul, "Treino" = COR$laranja)) +
  scale_x_continuous(labels = \(x) pct_txt(x, 0), limits = c(.65, 1)) +
  labs(title = "Acurácia do gpt-6-luna (v3) contra o gold, nas perguntas da pesquisa",
       subtitle = glue::glue("Teste de aceite com 148 processos; de {faixa_pares$lo[faixa_pares$divisao == 'Teste']} a {faixa_pares$hi[faixa_pares$divisao == 'Teste']} pares por pergunta no teste e de {faixa_pares$lo[faixa_pares$divisao == 'Treino']} a {faixa_pares$hi[faixa_pares$divisao == 'Treino']} no treino"),
       x = "Acurácia (proporção de coincidências)", y = NULL,
       caption = "Q124 (texto livre) não tem métrica. Múltipla escolha: índice de Jaccard médio.") +
  tema() + theme(panel.grid.major.y = element_line(colour = COR$grade, linewidth = .25), legend.position = "top")
salvar(g8, "fig8_qualidade_codificacao.png", 8.5, 8)

# ---- tabela de proporções com IC -----------------------------------------------------------

alvo_q <- as.integer(names(nomes_q))
prop_ic <- valores |>
  filter(q %in% alvo_q, !is.na(n)) |>
  left_join(situ |> filter(situacao %in% c("respondida", "sem_informacao")) |>
              group_by(q) |> summarise(base = sum(n, na.rm = TRUE), .groups = "drop"), by = "q") |>
  com_ic() |>
  transmute(q, pergunta = nomes_q[as.character(q)], valor, n, base, pct = round(100 * pct, 1),
            ic95_inf = round(100 * lo, 1), ic95_sup = round(100 * hi, 1))
write_csv(prop_ic, file.path(dir_out, "proporcoes_ic.csv"))

# ---- testes --------------------------------------------------------------------------------

p_txt <- \(p) if (p < .001) "p < 0,001" else paste0("p = ", formatC(p, format = "f", digits = 3, decimal.mark = ","))
cramer <- \(t) sqrt(unname(suppressWarnings(chisq.test(t)$statistic)) / (sum(t) * (min(dim(t)) - 1)))
qui <- \(t) {
  r <- suppressWarnings(chisq.test(t))
  glue::glue("χ² = {formatC(r$statistic, format = 'f', digits = 1, decimal.mark = ',')}, gl = {r$parameter}, ",
             "{p_txt(r$p.value)}, V de Cramér = {formatC(cramer(t), format = 'f', digits = 2, decimal.mark = ',')}")
}
dif_prop <- \(x, n, rot) {
  r <- prop.test(x, n, correct = FALSE)
  d <- r$estimate[[1]] - r$estimate[[2]]
  glue::glue("{rot}: {pct_txt(r$estimate[[1]])} contra {pct_txt(r$estimate[[2]])} (diferença de ",
             "{formatC(100 * d, format = 'f', digits = 1, decimal.mark = ',')} p.p.; IC 95% de ",
             "{formatC(100 * r$conf.int[[1]], format = 'f', digits = 1, decimal.mark = ',')} a ",
             "{formatC(100 * r$conf.int[[2]], format = 'f', digits = 1, decimal.mark = ',')}; {p_txt(r$p.value)})")
}

linhas <- c("# Estatísticas e testes", "",
            glue::glue("Base: {int_txt(N_ESCOPO)} processos no escopo da amostra aleatória de 2025 (gpt-6-luna, instrumento v3). ",
                       "Contagens abaixo de 5 foram suprimidas e entram como zero nos testes. ",
                       "Os testes tratam a classificação do modelo como se fosse o valor verdadeiro; o erro de medida do modelo ",
                       "(ver validação) não entra nos intervalos."), "")

# dia da semana
dow <- d_dow |> arrange(dia)
t_dow <- suppressWarnings(chisq.test(dow$n, p = rep(1 / 7, 7)))
fds <- sum(dow$n[dow$fim]); n_dow <- sum(dow$n)
b_fds <- binom.test(fds, n_dow, p = 2 / 7)
linhas <- c(linhas, "## Dia da semana do fato", "",
            glue::glue("- Aderência à distribuição uniforme: χ² = {formatC(t_dow$statistic, format='f', digits=1, decimal.mark=',')}, gl = 6, {p_txt(t_dow$p.value)}."),
            glue::glue("- Fins de semana: {pct_txt(fds / n_dow)} dos fatos (IC 95% de {pct_txt(b_fds$conf.int[[1]])} a {pct_txt(b_fds$conf.int[[2]])}), contra 28,6% esperado; {p_txt(b_fds$p.value)}."), "")

# decisão x vara
tab_dv <- d_dec |> select(vara, decisao, n) |> pivot_wider(names_from = decisao, values_from = n) |> column_to_rownames("vara") |> as.matrix()
d_dec_raw <- cruz |>
  filter(qa == 123, qb == 117, a %in% names(decisoes), b %in% names(varas)) |>
  mutate(decisao = unname(decisoes[a]), vara = unname(varas[b]), n = replace_na(n, 0))
get <- \(v, d) d_dec_raw |> filter(vara == v, decisao == d) |> pull(n)
tot <- \(v) d_dec_raw |> filter(vara == v) |> pull(n) |> sum()
esp_ind <- get("Especializada", "Indeferiu"); esp_n <- tot("Especializada")
out_ind <- sum(d_dec_raw$n[d_dec_raw$vara != "Especializada" & d_dec_raw$decisao == "Indeferiu"])
out_n <- sum(d_dec_raw$n[d_dec_raw$vara != "Especializada"])
un_int <- get("Vara única", "Deferiu integralmente"); un_n <- tot("Vara única")
ou_int <- sum(d_dec_raw$n[d_dec_raw$vara != "Vara única" & d_dec_raw$decisao == "Deferiu integralmente"])
ou_n <- sum(d_dec_raw$n[d_dec_raw$vara != "Vara única"])
linhas <- c(linhas, "## Decisão e vara", "",
            glue::glue("- Decisão × tipo de vara (quatro varas, três decisões, n = {int_txt(sum(tab_dv))}): {qui(tab_dv)}."),
            glue::glue("- {dif_prop(c(esp_ind, out_ind), c(esp_n, out_n), 'Indeferimento, vara especializada contra as demais três')}."),
            glue::glue("- {dif_prop(c(un_int, ou_int), c(un_n, ou_n), 'Deferimento integral, vara única contra as demais três')}."), "")

# medidas x vara
linhas <- c(linhas, "## Medidas concedidas e vara", "")
for (m in c("Proibição de frequentar lugares", "Afastamento do lar")) {
  d_m <- med_vara |> filter(medida == m) |> mutate(nao = base - n)
  t_m <- d_m |> select(vara, n, nao) |> column_to_rownames("vara") |> as.matrix()
  linhas <- c(linhas, glue::glue("- {m} × vara (quatro varas, entre as decisões com deferimento): {qui(t_m)}."))
}
linhas <- c(linhas, "")

# conflito prévio x pedido de visitas
cp <- conf |> arrange(grupo)  # "Pede restrição de visitas" vem antes de "Sem pedido de família"
linhas <- c(linhas, "## Família", "",
            glue::glue("- {dif_prop(cp$n, cp$base, 'Conflito prévio (Q82), pedido de restrição de visitas contra sem pedido de família')}."), "")

# raça vítima x autor
tab_raca <- cruz |>
  filter(qa == 34, qb == 56, a %in% c("Branca", "Parda", "Preta"), b %in% c("Branca", "Parda", "Preta")) |>
  mutate(n = replace_na(n, 0)) |>
  select(a, b, n) |>
  pivot_wider(names_from = b, values_from = n, values_fill = 0) |>
  column_to_rownames("a") |> as.matrix()
tab_idade <- cruz |>
  filter(qa == 31, qb == 53, a %in% c("Adulta (18–59 anos)", "Idosa (60 anos ou mais)"), b %in% c("Adulta (18–59 anos)", "Idosa (60 anos ou mais)")) |>
  mutate(n = replace_na(n, 0)) |>
  select(a, b, n) |>
  pivot_wider(names_from = b, values_from = n, values_fill = 0) |>
  column_to_rownames("a") |> as.matrix()
linhas <- c(linhas, "## Vítima e autor", "",
            glue::glue("- Raça/cor da vítima × do autor (brancos, pardos e pretos com informação, n = {int_txt(sum(tab_raca))}): {qui(tab_raca)}."),
            glue::glue("- Faixa etária da vítima × do autor (adultos e idosos, n = {int_txt(sum(tab_idade))}): {qui(tab_idade)}."), "")

writeLines(as.character(linhas), file.path(dir_out, "estatisticas.md"))
message("Figuras e estatísticas gravadas em ", dir_out)
