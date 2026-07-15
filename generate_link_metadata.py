# generate_link_metadata.py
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

print("Link_Identifier\tTarget_link_table_physical_name\tSource_Table_Identifier\tSource_column_physical_name\tPrejoin_Table_Identifier\tPrejoin_Table_Column_Name\tPrejoin_Extraction_Column_Name\tPrejoin_Target_Column_Alias\tHub_identifier\tHub_primary_key_physical_name\tTarget_column_physical_name\tTarget_Column_Sort_Order\tTarget_Primary_Key_Physical_Name\tGroup_Name")

for table in tables:
    cursor.execute(f"""
        SELECT COLUMN_NAME 
        FROM INFORMATION_SCHEMA.COLUMNS 
        WHERE TABLE_NAME = '{table}' AND TABLE_SCHEMA = 'psa'
        ORDER BY ORDINAL_POSITION
    """)
    
    all_columns = [row[0] for row in cursor.fetchall()]
    bk_col = f"{table}_id"
    source_id = f"psa_*-*_{table}"
    
    fk_cols = [c for c in all_columns 
               if c.endswith('_id') 
               and c != bk_col
               and not c.startswith('_')]
    
    for fk in fk_cols:
        fk_entity = fk.replace('_id', '').upper()
        link_name = f"LINK_{table.upper()}_{fk_entity}"
        link_table = f"link_{table}_{fk.replace('_id', '')}"
        lhk_name = f"{table.upper()}_{fk_entity}_HK"
        
        print(f"{link_name}\t{link_table}\t{source_id}\t{bk_col}\t\t\t\t\tHUB_{table.upper()}\t{table.upper()}_HK\t{table.upper()}_HK\t1\t{lhk_name}\t")
        print(f"{link_name}\t{link_table}\t{source_id}\t{fk}\t\t\t\t\tHUB_{fk_entity}\t{fk_entity}_HK\t{fk_entity}_HK\t2\t{lhk_name}\t")

cursor.close()
conn.close()