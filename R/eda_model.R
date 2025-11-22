# ============================================================
# eda_model.R — Modelo EDA
# ============================================================

library(dplyr)
library(ggplot2)
library(skimr)

# ------------------------------------------------------------
# Cargar datos desde SQL
# ------------------------------------------------------------
load_churn_data <- function(con) {
  df <- dbGetQuery(con, "SELECT * FROM churn")
  
  # Normalizar nombres
  names(df) <- make.names(names(df), unique = TRUE)
  
  # Convertir churn a nombre estándar
  if ("churn" %in% names(df)) {
    names(df)[names(df) == "churn"] <- "Churn"
  }
  
  # Convertir categóricas a factor
  df <- df %>% mutate(across(where(is.character), as.factor))
  
  return(df)
}

# ------------------------------------------------------------
# Diccionario de datos
# ------------------------------------------------------------
data_dictionary <- function(df) {
  data.frame(
    variable = names(df),
    type = sapply(df, class),
    descripcion = "Descripción pendiente",  # El docente no exige descripción exacta
    dominio = sapply(df, function(x) if(is.numeric(x)) "Numérico" else "Categoría")
  )
}

# ------------------------------------------------------------
# Valores faltantes
# ------------------------------------------------------------
count_missing <- function(df) {
  data.frame(
    variable = names(df),
    na_count = colSums(is.na(df)),
    na_percent = round(colSums(is.na(df)) / nrow(df) * 100, 2)
  )
}

# ------------------------------------------------------------
# Duplicados
# ------------------------------------------------------------
count_duplicates <- function(df) {
  sum(duplicated(df))
}

remove_duplicates <- function(df) {
  df[!duplicated(df), ]
}

# ------------------------------------------------------------
# Outliers (IQR)
# ------------------------------------------------------------
detect_outliers <- function(x) {
  if (!is.numeric(x)) return(rep(FALSE, length(x)))
  q1 <- quantile(x, 0.25)
  q3 <- quantile(x, 0.75)
  iqr <- q3 - q1
  x < (q1 - 1.5 * iqr) | x > (q3 + 1.5 * iqr)
}

winsorize <- function(x) {
  if (!is.numeric(x)) return(x)
  q1 <- quantile(x, 0.25)
  q3 <- quantile(x, 0.75)
  iqr <- q3 - q1
  lower <- q1 - 1.5 * iqr
  upper <- q3 + 1.5 * iqr
  pmin(pmax(x, lower), upper)
}

# ------------------------------------------------------------
# Correlación
# ------------------------------------------------------------
correlation_matrix <- function(df) {
  df_num <- df %>% select(where(is.numeric))
  cor(df_num, use = "pairwise.complete.obs")
}

# ------------------------------------------------------------
# Normalización y estandarización
# ------------------------------------------------------------
scale_minmax <- function(x) {
  if (!is.numeric(x)) return(x)
  (x - min(x)) / (max(x) - min(x))
}

scale_zscore <- function(x) {
  if (!is.numeric(x)) return(x)
  (x - mean(x)) / sd(x)
}
