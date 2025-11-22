# ============================================================
# db_connect.R — Conexión a SQL Server usando .env
# ============================================================

library(DBI)
library(odbc)
library(dotenv)

get_connection <- function() {
  
  dotenv::load_dot_env("../.env")
  
  con <- dbConnect(odbc(),
                   Driver   = Sys.getenv("SQL_DRIVER"),
                   Server   = Sys.getenv("SQL_SERVER"),
                   Database = Sys.getenv("SQL_DATABASE"),
                   Trusted_Connection = Sys.getenv("SQL_TRUSTED"))
  return(con)
}
