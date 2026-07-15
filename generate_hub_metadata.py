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

print("Hub_Identifier\tTarget_Hub_table_physical_name\tSource_Table_Identifier\tSource_Column_Physical_Name\tBusiness_Key_Physical_Name\tTarget_Column_Sort_Order\tTarget_Primary_Key_Physical_Name\tIs_Primary_Source\tGroup_Name")

for table in tables:
    hub_name = f"HUB_{table.upper()}"
    hub_table = f"hub_{table}"
    bk_col = f"{table}_id"
    hk_name = f"{table.upper()}_HK"
    source_id = f"psa_*-*_{table}"

    print(f"{hub_name}\t{hub_table}\t{source_id}\t{bk_col}\t{bk_col}\t1\t{hk_name}\t1\t")

cursor.close()
conn.close()