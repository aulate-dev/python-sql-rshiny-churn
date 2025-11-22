# ============================================================
# global.R — Se carga antes de ui y server
# ============================================================

library(shiny)
library(shinythemes)
library(dplyr)
library(ggplot2)
library(DBI)
library(odbc)
library(dotenv)
library(skimr)

# Cargar conexión
source("../R/db_connect.R")
source("../R/eda_model.R")
source("../R/eda_controller.R")
source("../R/eda_views.R")
source("modules.R")

# Crear conexión SQL Server
con <- get_connection()

# Cargar datos
df_churn <- load_churn_data(con)

# Reactivo global
df_reactive <- reactiveVal(df_churn)
