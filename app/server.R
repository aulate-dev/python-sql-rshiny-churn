# ============================================================
# server.R — Servidor completo con TODOS los módulos integrados
# ============================================================

server <- function(input, output, session) {
  
  # Data reactiva principal
  data_r <- reactive({
    df_reactive()
  })
  
  # Función para actualizar el dataset global
  update_data <- function(newdf) {
    df_reactive(newdf)
  }
  
  # ------------------ 1. Vista previa ----------------------
  preview_data_server("mod_preview", data_r)
  
  # ------------------ 2. Valores faltantes -----------------
  missing_data_server("mod_missing", data_r)
  
  # ------------------ 3. Correlación -----------------------
  mod_corr_server("mod_corr", data_r)
  
  # ------------------ 4. Histogramas -----------------------
  histogram_server("mod_hist", data_r)
  
  # ------------------ 5. Boxplots --------------------------
  boxplot_server("mod_box", data_r)
  
  # ------------------ 6. Churn vs Variable -----------------
  churn_bivar_server("mod_bivar", data_r)
  
  # ------------------ 7. Scatterplot -----------------------
  scatter_server("mod_scatter", data_r)
  
  # ------------------ 8. Heatmap ---------------------------
  heatmap_server("mod_heat", data_r)
  
  # ------------------ 9. Diccionario -----------------------
  dict_server("mod_dict", data_r)
  
  # ------------------ 10. Estructura ------------------------
  structure_server("mod_structure", data_r)
  
  # ------------------ 11. Duplicados ------------------------
  duplicates_server("mod_duplicates", data_r)
  
  # ------------------ 12. NA Handling -----------------------
  na_server("mod_na", data_r, update_data)
  
  # ------------------ 13. Outliers --------------------------
  outliers_server("mod_outliers", data_r, update_data)
  
  # ------------------ 14. Normalización ---------------------
  normalization_server("mod_norm", data_r, update_data)
  
  # ------------------ 15. Exportación -----------------------
  export_server("mod_export", data_r)
  # ------------------ 16. Categorias --------------------
  catplot_server("mod_catplot", data_r)
  # ------------------ 17. cat vs cat  --------------------
  cat_bivar_server("mod_cat_bivar", data_r)
  # ------------------ 18. Resumen de Outliers por variable numérica  --------------------
  outliers_summary_server("mod_out_sum", data_r)
  # ------------------ 19 — Reporte Automático EDA (HTML)  --------------------
  report_server("mod_report", data_r)
  # ------------------ 20 — Exportación Dataset Escalado  --------------------
  export_scaled_server("mod_export_scaled", data_r)
  
  
}
