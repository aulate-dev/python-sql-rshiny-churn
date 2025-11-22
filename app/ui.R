# ============================================================
# ui.R — Interfaz gráfica completa con TODOS los módulos
# ============================================================

library(shiny)
library(shinythemes)

ui <- fluidPage(
  
  theme = shinytheme("flatly"),
  
  titlePanel("Laboratorio #4 — EDA del dataset Churn"),
  
  tabsetPanel(
    
    # ------------------ 1. Vista previa ------------------
    tabPanel("Vista previa",
             preview_data_ui("mod_preview")
    ),
    
    # ------------------ 2. Valores faltantes --------------
    tabPanel("Valores faltantes",
             missing_data_ui("mod_missing")
    ),
    
    # ------------------ 3. Correlación ---------------------
    tabPanel("Correlación",
             mod_corr_ui("mod_corr")
    ),
    
    # ------------------ 4. Histogramas ---------------------
    tabPanel("Histogramas",
             histogram_ui("mod_hist")
    ),
    
    # ------------------ 5. Boxplots ------------------------
    tabPanel("Boxplots",
             boxplot_ui("mod_box")
    ),
    
    # ------------------ 6. Churn vs Variable ---------------
    tabPanel("Churn vs Variable",
             churn_bivar_ui("mod_bivar")
    ),
    
    # ------------------ 7. Scatterplot ---------------------
    tabPanel("Scatterplot",
             scatter_ui("mod_scatter")
    ),
    
    # ------------------ 8. Heatmap -------------------------
    tabPanel("Heatmap",
             heatmap_ui("mod_heat")
    ),
    
    # ------------------ 9. Diccionario ---------------------
    tabPanel("Diccionario",
             dict_ui("mod_dict")
    ),
    
    # ------------------ 10. Estructura ---------------------
    tabPanel("Estructura",
             structure_ui("mod_structure")
    ),
    
    # ------------------ 11. Duplicados ---------------------
    tabPanel("Duplicados",
             duplicates_ui("mod_duplicates")
    ),
    
    # ------------------ 12. NA Handling --------------------
    tabPanel("Tratamiento NA",
             na_ui("mod_na")
    ),
    
    # ------------------ 13. Outliers -----------------------
    tabPanel("Outliers",
             outliers_ui("mod_outliers")
    ),
    
    # ------------------ 14. Normalización ------------------
    tabPanel("Normalización",
             normalization_ui("mod_norm")
    ),
    
    # ------------------ 15. Exportación --------------------
    tabPanel("Exportar",
             export_ui("mod_export")
    ),
    # ------------------ 16. Categorias --------------------
    
    tabPanel("Categorías", catplot_ui("mod_catplot")),
    # ------------------ 17. cat vs cat  --------------------
    tabPanel("Cat vs Cat", cat_bivar_ui("mod_cat_bivar")),
    # ------------------ 18. Resumen de Outliers por variable numérica  --------------------
    tabPanel("Outliers Summary", outliers_summary_ui("mod_out_sum")),
    # ------------------ 19 — Reporte Automático EDA (HTML)  --------------------
    tabPanel("Reporte EDA", report_ui("mod_report")),
    # ------------------ 20 — Exportación Dataset Escalado  --------------------
    tabPanel("Exportar Escalado", export_scaled_ui("mod_export_scaled")),
    
    
    
  )
)
