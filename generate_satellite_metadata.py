# generate_satellite_metadata.py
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

print("Satellite_Identifier\tTarget_Satellite_Table_Physical_Name\tSource_Table_Identifier\tSource_Column_Physical_Name\tParent_Identifier\tParent_Primary_Key_Physical_Name\tTarget_Column_Physical_Name\tTarget_Column_Sort_Order\tGroup_Name")

for table in tables:
    cursor.execute(f"""
        SELECT COLUMN_NAME 
        FROM INFORMATION_SCHEMA.COLUMNS 
        WHERE TABLE_NAME = '{table}' AND TABLE_SCHEMA = 'psa'
        ORDER BY ORDINAL_POSITION
    """)
    
    all_columns = [row[0] for row in cursor.fetchall()]
    bk_col = f"{table}_id"
    vf_col = f"{table}_valid_from"
    source_id = f"psa_*-*_{table}"
    
    # Payload: keine BK, keine valid_from, keine FKs, keine technischen Spalten
    payload_cols = [c for c in all_columns 
                    if c not in [bk_col, vf_col, '_src_file', '_load_ts']
                    and not c.endswith('_id')]
    
    sat_name = f"SAT_{table.upper()}"
    hub_name = f"HUB_{table.upper()}"
    hk_name = f"{table.upper()}_HK"
    
    for idx, col in enumerate(payload_cols, start=1):
        print(f"{sat_name}\tsat_{table}\t{source_id}\t{col}\t{hub_name}\t{hk_name}\t{col}\t{idx}\t")

cursor.close()
conn.close()