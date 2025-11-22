# ============================================================
# eda_views.R — Componentes UI reutilizables
# ============================================================

dictionary_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Diccionario de datos"),
    tableOutput(ns("tbl_dict"))
  )
}

structure_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Estructura básica"),
    verbatimTextOutput(ns("txt_str")),
    h3("Resumen estadístico"),
    verbatimTextOutput(ns("txt_summary"))
  )
}

duplicates_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Duplicados"),
    textOutput(ns("txt_dups"))
  )
}
