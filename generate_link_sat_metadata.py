# generate_link_sat_metadata.py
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
    
    fk_cols = [c for c in all_columns 
               if c.endswith('_id') 
               and c != bk_col
               and not c.startswith('_')]
    
    for fk in fk_cols:
        fk_entity = fk.replace('_id', '').upper()
        link_name = f"LINK_{table.upper()}_{fk_entity}"
        link_sat_name = f"SAT_EFF_{table.upper()}_{fk_entity}"
        link_sat_table = f"sat_eff_{table}_{fk.replace('_id', '')}"
        lhk_name = f"{table.upper()}_{fk_entity}_HK"
        
        print(f"{link_sat_name}\t{link_sat_table}\t{source_id}\t{vf_col}\t{link_name}\t{lhk_name}\tEFFECTIVE_FROM\t1\t")

cursor.close()
conn.close()