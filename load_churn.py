import pandas as pd
import pyodbc
from dotenv import load_dotenv
import os

# === 1. Cargar .env ===
load_dotenv()

server = os.getenv("SQL_SERVER") 
database = os.getenv("SQL_DATABASE")
driver = os.getenv("SQL_DRIVER")

# === 2. Conexión con pyodbc (funciona siempre) ===
conn_str = (
    f"DRIVER={{{driver}}};"
    f"SERVER={server};"
    f"DATABASE={database};"
    f"Trusted_Connection=yes;"
)

print("Probando conexión con pyodbc...")
conn = pyodbc.connect(conn_str)
cursor = conn.cursor()
print("Conexión exitosa a SQL Server.")

# === 3. Cargar CSV ===
df = pd.read_csv("churn.csv")
print("CSV cargado correctamente")

# === 4. Crear tabla automáticamente (DROP + CREATE) ===
cursor.execute("IF OBJECT_ID('churn', 'U') IS NOT NULL DROP TABLE churn;")

# construir CREATE TABLE
cols = []
for col, dtype in df.dtypes.items():
    if "int" in str(dtype):
        sql_type = "INT"
    elif "float" in str(dtype):
        sql_type = "FLOAT"
    else:
        sql_type = "NVARCHAR(255)"
    cols.append(f"[{col}] {sql_type}")

create_table_sql = f"CREATE TABLE churn ({', '.join(cols)});"
cursor.execute(create_table_sql)
conn.commit()
print("Tabla churn creada correctamente.")

# === 5. Insertar datos ===
print("Insertando datos...")
placeholders = ", ".join("?" * len(df.columns))
insert_sql = f"INSERT INTO churn VALUES ({placeholders})"

for row in df.itertuples(index=False, name=None):
    cursor.execute(insert_sql, row)

conn.commit()
cursor.close()
conn.close()

print("¡Datos insertados exitosamente en SQL Server!")
