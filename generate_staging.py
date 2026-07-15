import yaml, pyodbc
from pathlib import Path

# Verbindung zum Warehouse
conn = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=xnlmrnkuha2etf2karcaklncty-txlcyj42gtluvc3yq3vtd75eyi.datawarehouse.fabric.microsoft.com;"
    "DATABASE=stock_lakehouse;"
    "Authentication=ActiveDirectoryPassword;"
    "UID=meik.truschkowski@sturmbarth.de;"
    "PWD=Mupibaer99!;"
)
cursor = conn.cursor()

with open("models/staging/sources.yml", "r") as f:
    sources = yaml.safe_load(f)

tables = sources["sources"][0]["tables"]

for table in tables:
    table_name = table["name"]

    # Spalten aus dem Warehouse holen
    cursor.execute(f"""
        SELECT COLUMN_NAME 
        FROM INFORMATION_SCHEMA.COLUMNS 
        WHERE TABLE_NAME = '{table_name}'
        AND TABLE_SCHEMA = 'dbo'
        ORDER BY ORDINAL_POSITION
    """)
    
    all_columns = [row[0] for row in cursor.fetchall()]
    
    # Business Key und Valid From rausfiltern
    bk_col = f"{table_name}_id"
    vf_col = f"{table_name}_valid_from"
    
    payload_cols = [c for c in all_columns 
                    if c not in [bk_col, vf_col]]
    
    # Foreign Keys = Spalten die auf _id enden (außer dem eigenen BK)
    fk_cols = [c for c in payload_cols if c.endswith('_id')]
    attr_cols = [c for c in payload_cols if not c.endswith('_id')]

    # Hashkeys für Foreign Keys
    hashed_columns = {
        f"{table_name.upper()}_HK": bk_col,
        f"{table_name.upper()}_HASHDIFF": payload_cols
    }
    for fk in fk_cols:
        entity = fk.replace('_id', '').upper()
        hashed_columns[f"{entity}_HK"] = fk

    hashed_str = "{\n"
    for k, v in hashed_columns.items():
        if isinstance(v, list):
            cols = ",\n            ".join(f"'{c}'" for c in v)
            hashed_str += f"        '{k}': [{cols}],\n"
        else:
            hashed_str += f"        '{k}': '{v}',\n"
    hashed_str += "    }"

    content = f"""{{{{ config(materialized='view') }}}}

{{{{ datavault4dbt.stage(
    source_model={{'stock_lakehouse': 'stg_{table_name}'}},
    ldts='CAST(GETUTCDATE() AS DATETIME2)',
    rsrc="'stock_lakehouse.{table_name}'",
    hashed_columns={hashed_str},
    derived_columns={{
        'SRC_FROM': '{vf_col}'
    }}
) }}}}
"""

    path = Path(f"models/staging/stg_{table_name}.sql")
    if path.exists():
        backup_dir = Path("models/staging/backup")
        backup_dir.mkdir(exist_ok=True)
        backup = backup_dir / (path.name + ".bak")
        if backup.exists():
            backup.unlink()
        path.rename(backup)
        print(f"  backed up: {backup}")
    path.write_text(content, encoding="utf-8")

    print(f"  created: {path} ({len(all_columns)} columns, {len(fk_cols)} FKs)")

cursor.close()
conn.close()
print("Done.")