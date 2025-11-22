# ============================================================
# eda_controller.R — Controlador
# ============================================================

get_missing_table <- function(df) count_missing(df)

get_correlation_plot <- function(df) {
  cor_mat <- correlation_matrix(df)
  
  ggplot(as.data.frame(as.table(cor_mat)),
         aes(Var1, Var2, fill = Freq)) +
    geom_tile() +
    scale_fill_gradient2() +
    theme_minimal() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
}

get_dict <- function(df) data_dictionary(df)
