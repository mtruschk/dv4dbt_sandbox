# generate_source_metadata.py
import pyodbc

conn = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=xnlmrnkuha2etf2karcaklncty-txlcyj42gtluvc3yq3vtd75eyi.datawarehouse.fabric.microsoft.com;"
    "DATABASE=stock_lakehouse;"
    "Authentication=ActiveDirectoryPassword;"
    "UID=meik.truschkowski@sturmbarth.de;"
    "PWD=Mupibaer99!;"
)
cursor = conn.cursor()

tables = [
    "base", "brand", "category", "client", "client_class", "colour",
    "department", "location", "manufacturer", "model", "product",
    "product_family", "product_line", "purchase", "region",
    "sub_category", "supplier", "supplier_group"
]

print("Source_table_identifier\tSource_System\tSource_Object\tSource_Schema_Physical_Name\tSource_Table_Physical_Name\tRecord_Source_Column\tStatic_Part_of_Record_Source_Column\tLoad_Date_Column\tGroup_Name")

for table in tables:
    source_id = f"psa_*-*_{table}"
    print(f"{source_id}\tpsa\t{table}\tpsa\t{table}\trsrc\tpsa.{table}\tldts\t")

cursor.close()
conn.close()