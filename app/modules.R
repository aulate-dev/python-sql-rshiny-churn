# ============================================================
# modules.R — Módulos reutilizables del EDA (Shiny + MVC)
# ============================================================

# ------------------------------------------------------------
# MÓDULO 1 — Vista previa del dataset
# ------------------------------------------------------------

preview_data_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Vista previa del dataset"),
    tableOutput(ns("tbl_preview"))
  )
}

preview_data_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    output$tbl_preview <- renderTable({
      head(data(), 10)
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 2 — Valores faltantes
# ------------------------------------------------------------

missing_data_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Valores faltantes por columna"),
    tableOutput(ns("tbl_missing"))
  )
}

missing_data_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    output$tbl_missing <- renderTable({
      df <- data()
      data.frame(
        variable = names(df),
        na_count = colSums(is.na(df)),
        na_percent = round(colSums(is.na(df)) / nrow(df) * 100, 2)
      )
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 3 — Matriz de correlación (RENOMBRADO)
# ------------------------------------------------------------

mod_corr_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Matriz de correlación"),
    plotOutput(ns("plot_corr"), height = "500px")
  )
}

mod_corr_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    output$plot_corr <- renderPlot({
      df <- data()
      df_num <- df %>% select(where(is.numeric))
      cor_mat <- cor(df_num, use = "pairwise.complete.obs")
      
      ggplot(as.data.frame(as.table(cor_mat)),
             aes(Var1, Var2, fill = Freq)) +
        geom_tile() +
        scale_fill_gradient2() +
        theme_minimal() +
        theme(axis.text.x = element_text(angle = 45, hjust = 1))
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 4 — Histogramas
# ------------------------------------------------------------

histogram_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Histogramas de variables numéricas"),
    selectInput(ns("var_hist"), "Seleccione variable:", choices = NULL),
    plotOutput(ns("plot_hist"))
  )
}

histogram_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    observe({
      df <- data()
      num_vars <- names(df)[sapply(df, is.numeric)]
      updateSelectInput(session, "var_hist", choices = num_vars)
    })
    
    output$plot_hist <- renderPlot({
      req(input$var_hist)
      df <- data()
      
      ggplot(df, aes_string(input$var_hist)) +
        geom_histogram(bins = 30, fill = "#4B9CD3", color = "white") +
        theme_minimal() +
        labs(title = paste("Histograma de", input$var_hist),
             x = input$var_hist, y = "Frecuencia")
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 5 — Boxplots
# ------------------------------------------------------------

boxplot_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Boxplot de variables numéricas"),
    selectInput(ns("var_box"), "Seleccione variable:", choices = NULL),
    plotOutput(ns("plot_box"))
  )
}

boxplot_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    observe({
      df <- data()
      num_vars <- names(df)[sapply(df, is.numeric)]
      updateSelectInput(session, "var_box", choices = num_vars)
    })
    
    output$plot_box <- renderPlot({
      req(input$var_box)
      df <- data()
      
      ggplot(df, aes_string(y = input$var_box)) +
        geom_boxplot(fill = "#F39C12") +
        theme_minimal() +
        labs(title = paste("Boxplot de", input$var_box),
             y = input$var_box)
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 6 — Churn vs Variable
# ------------------------------------------------------------

churn_bivar_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Análisis Churn vs Variable"),
    selectInput(ns("var_bivar"), "Seleccione variable:", choices = NULL),
    plotOutput(ns("plot_bivar"))
  )
}

churn_bivar_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    observe({
      df <- data()
      vars <- setdiff(names(df), "Churn")
      updateSelectInput(session, "var_bivar", choices = vars)
    })
    
    output$plot_bivar <- renderPlot({
      req(input$var_bivar)
      df <- data()
      
      ggplot(df, aes_string(x = "Churn", y = input$var_bivar, fill = "Churn")) +
        geom_boxplot() +
        theme_minimal() +
        labs(title = paste("Churn vs", input$var_bivar),
             x = "Churn", y = input$var_bivar)
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 7 — Scatterplot
# ------------------------------------------------------------

scatter_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Relación entre dos variables numéricas"),
    selectInput(ns("x_var"), "Variable X:", choices = NULL),
    selectInput(ns("y_var"), "Variable Y:", choices = NULL),
    plotOutput(ns("plot_scatter"))
  )
}

scatter_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    observe({
      df <- data()
      num_vars <- names(df)[sapply(df, is.numeric)]
      updateSelectInput(session, "x_var", choices = num_vars)
      updateSelectInput(session, "y_var", choices = num_vars)
    })
    
    output$plot_scatter <- renderPlot({
      req(input$x_var, input$y_var)
      df <- data()
      
      ggplot(df, aes_string(input$x_var, input$y_var)) +
        geom_point(alpha = 0.5) +
        theme_minimal() +
        labs(title = paste("Scatterplot:", input$x_var, "vs", input$y_var),
             x = input$x_var, y = input$y_var)
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 8 — Heatmap de correlación
# ------------------------------------------------------------

heatmap_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Heatmap avanzado de correlación"),
    plotOutput(ns("plot_heatmap"), height = "600px")
  )
}

heatmap_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    output$plot_heatmap <- renderPlot({
      df <- data()
      df_num <- df %>% select(where(is.numeric))
      cor_mat <- cor(df_num, use = "pairwise.complete.obs")
      
      ggplot(as.data.frame(as.table(cor_mat)),
             aes(Var1, Var2, fill = Freq)) +
        geom_tile(color = "white") +
        scale_fill_gradient2(low = "#3498db", high = "#e74c3c", mid = "white") +
        theme_minimal() +
        theme(axis.text.x = element_text(angle = 45, hjust = 1))
    })
  })
}
# ------------------------------------------------------------
# MÓDULO 9 — Diccionario de datos
# ------------------------------------------------------------

dict_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Diccionario de datos"),
    tableOutput(ns("tbl_dict"))
  )
}

dict_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    output$tbl_dict <- renderTable({
      df <- data()
      data.frame(
        variable = names(df),
        tipo = sapply(df, class),
        descripcion = "Descripción pendiente",
        dominio = ifelse(
          sapply(df, is.numeric), "Numérico", "Categoría"
        )
      )
    })
  })
}
# ------------------------------------------------------------
# MÓDULO 10 — Estructura del dataset
# ------------------------------------------------------------

structure_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Dimensiones"),
    verbatimTextOutput(ns("txt_dim")),
    h3("Estructura (str)"),
    verbatimTextOutput(ns("txt_str")),
    h3("Resumen estadístico (summary)"),
    verbatimTextOutput(ns("txt_summary"))
  )
}

structure_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    
    output$txt_dim <- renderPrint({
      df <- data()
      dim(df)
    })
    
    output$txt_str <- renderPrint({
      df <- data()
      str(df)
    })
    
    output$txt_summary <- renderPrint({
      df <- data()
      summary(df)
    })
    
  })
}
# ------------------------------------------------------------
# MÓDULO 11 — Duplicados
# ------------------------------------------------------------

duplicates_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Detección de duplicados"),
    textOutput(ns("txt_dups"))
  )
}

duplicates_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    output$txt_dups <- renderText({
      df <- data()
      paste("Registros duplicados:", sum(duplicated(df)))
    })
  })
}
# ------------------------------------------------------------
# MÓDULO 12 — NA Handling
# ------------------------------------------------------------

na_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Tratamiento de datos faltantes"),
    selectInput(ns("method"), "Método:",
                choices = c("Eliminar filas", "Imputar con media", "Imputar con mediana")),
    actionButton(ns("apply"), "Aplicar"),
    tableOutput(ns("tbl_preview"))
  )
}

na_server <- function(id, data, update_data) {
  moduleServer(id, function(input, output, session) {
    
    observeEvent(input$apply, {
      df <- data()
      
      if (input$method == "Eliminar filas") {
        df <- na.omit(df)
      }
      if (input$method == "Imputar con media") {
        df <- df %>% mutate(across(where(is.numeric),
                                   ~ ifelse(is.na(.), mean(., na.rm = TRUE), .)))
      }
      if (input$method == "Imputar con mediana") {
        df <- df %>% mutate(across(where(is.numeric),
                                   ~ ifelse(is.na(.), median(., na.rm = TRUE), .)))
      }
      
      update_data(df)
    })
    
    output$tbl_preview <- renderTable({
      head(data(), 10)
    })
    
  })
}
# ------------------------------------------------------------
# MÓDULO 13 — Outliers
# ------------------------------------------------------------

outliers_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Tratamiento de Outliers"),
    actionButton(ns("clean"), "Winsorizar datos"),
    tableOutput(ns("tbl_preview"))
  )
}

outliers_server <- function(id, data, update_data) {
  moduleServer(id, function(input, output, session) {
    
    observeEvent(input$clean, {
      df <- data()
      df <- df %>% mutate(across(where(is.numeric), winsorize))
      update_data(df)
    })
    
    output$tbl_preview <- renderTable(head(data(), 10))
  })
}
# ------------------------------------------------------------
# MÓDULO 14 — Normalización
# ------------------------------------------------------------

normalization_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Normalización / Estandarización"),
    selectInput(ns("method"), "Método:",
                c("Min-Max", "Z-Score")),
    actionButton(ns("apply"), "Aplicar"),
    tableOutput(ns("tbl_preview"))
  )
}

normalization_server <- function(id, data, update_data) {
  moduleServer(id, function(input, output, session) {
    
    observeEvent(input$apply, {
      df <- data()
      
      if (input$method == "Min-Max") {
        df <- df %>% mutate(across(where(is.numeric), scale_minmax))
      } else {
        df <- df %>% mutate(across(where(is.numeric), scale_zscore))
      }
      
      update_data(df)
    })
    
    output$tbl_preview <- renderTable(head(data(), 10))
  })
}
# ------------------------------------------------------------
# MÓDULO 15 — Exportación
# ------------------------------------------------------------

export_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Descargar dataset procesado"),
    downloadButton(ns("download"), "Descargar CSV")
  )
}

export_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    output$download <- downloadHandler(
      filename = function() {
        paste0("churn_clean_", Sys.Date(), ".csv")
      },
      content = function(file) {
        write.csv(data(), file, row.names = FALSE)
      }
    )
  })
}

# ------------------------------------------------------------
# MÓDULO 16 — Variables categóricas (barplots)
# ------------------------------------------------------------

catplot_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Distribución de variables categóricas"),
    selectInput(ns("var_cat"), "Seleccione variable:", choices = NULL),
    radioButtons(ns("type"), "Mostrar:",
                 choices = c("Frecuencias", "Proporciones")),
    plotOutput(ns("plot_cat"))
  )
}

catplot_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    
    observe({
      df <- data()
      cat_vars <- names(df)[sapply(df, is.factor)]
      updateSelectInput(session, "var_cat", choices = cat_vars)
    })
    
    output$plot_cat <- renderPlot({
      req(input$var_cat)
      df <- data()
      var <- input$var_cat
      
      plot_data <- df %>% 
        group_by(.data[[var]]) %>%
        summarise(n = n()) %>%
        mutate(prop = n / sum(n))
      
      ggplot(plot_data, aes(x = .data[[var]], y = ifelse(input$type == "Frecuencias", n, prop))) +
        geom_bar(stat = "identity", fill = "#7D3C98") +
        theme_minimal() +
        labs(title = paste("Distribución de", var),
             x = var,
             y = ifelse(input$type == "Frecuencias", "Frecuencia", "Proporción"))
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 17 — Categórica vs categórica (agrupado)
# ------------------------------------------------------------

cat_bivar_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Relación entre dos variables categóricas"),
    selectInput(ns("var_x"), "Variable X:", choices = NULL),
    selectInput(ns("var_fill"), "Variable agrupadora:", choices = NULL),
    plotOutput(ns("plot_cat_bivar"))
  )
}
cat_bivar_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    
    observe({
      df <- data()
      cat_vars <- names(df)[sapply(df, is.factor)]
      updateSelectInput(session, "var_x", choices = cat_vars)
      updateSelectInput(session, "var_fill", choices = cat_vars)
    })
    
    output$plot_cat_bivar <- renderPlot({
      req(input$var_x, input$var_fill)
      df <- data()
      
      ggplot(df, aes_string(x = input$var_x, fill = input$var_fill)) +
        geom_bar(position = "dodge") +
        theme_minimal() +
        labs(title = paste("Relación entre", input$var_x, "y", input$var_fill),
             x = input$var_x,
             y = "Frecuencia")
    })
  })
}

# ------------------------------------------------------------
# MÓDULO 18 — Resumen de Outliers por variable numérica
# ------------------------------------------------------------

outliers_summary_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Resumen de outliers por variable numérica"),
    tableOutput(ns("tbl_outliers_summary"))
  )
}
outliers_summary_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    
    output$tbl_outliers_summary <- renderTable({
      df <- data()
      num_vars <- names(df)[sapply(df, is.numeric)]
      
      summary_tbl <- data.frame(
        variable = num_vars,
        outliers_count = sapply(num_vars, function(v) {
          sum(detect_outliers(df[[v]]), na.rm = TRUE)
        }),
        outliers_percent = sapply(num_vars, function(v) {
          round(sum(detect_outliers(df[[v]]), na.rm = TRUE) / nrow(df) * 100, 2)
        })
      )
      
      summary_tbl
    })
    
  })
}
# ------------------------------------------------------------
# MÓDULO 19 — Reporte Automático EDA (HTML)
# ------------------------------------------------------------

report_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Generar reporte EDA automático (HTML)"),
    downloadButton(ns("btn_report"), "Descargar reporte HTML")
  )
}
report_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    
    output$btn_report <- downloadHandler(
      filename = function() {
        paste0("EDA_Report_", Sys.Date(), ".html")
      },
      content = function(file) {
        # Necesita DataExplorer
        DataExplorer::create_report(
          data(),
          output_file = file,
          report_title = "Reporte Automático del EDA - Churn"
        )
      }
    )
    
  })
}
# ------------------------------------------------------------
# MÓDULO 20 — Exportación Dataset Escalado
# ------------------------------------------------------------

export_scaled_ui <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Descargar dataset escalado"),
    downloadButton(ns("btn_scaled"), "Descargar CSV escalado")
  )
}
export_scaled_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    
    output$btn_scaled <- downloadHandler(
      filename = function() {
        paste0("churn_scaled_", Sys.Date(), ".csv")
      },
      content = function(file) {
        write.csv(data(), file, row.names = FALSE)
      }
    )
    
  })
}




# ============================================================
# FIN DE MÓDULOS
# ============================================================
