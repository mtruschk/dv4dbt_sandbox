from pathlib import Path
import shutil

SITE_PACKAGES = Path("C:/Daten/dv4dbt_sandbox/Lib/site-packages/turbovault4dbt")

##################################################################################################################################
# Fix 1: sources.py - split('_') → split('_', 1)
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/procs/sqlite3/sources.py"
content = filepath.read_text(encoding="utf-8")
content = content.replace(
    "source_name,source_object = source.split('_')",
    "source_name,source_object = source.split('_', 1)"
)
filepath.write_text(content, encoding="utf-8")
print("Fixed: sources.py")

##################################################################################################################################
# Fix 2: excel.py - stg_hub_*/stg_link_* überspringen, source_object prefix removal
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/excel.py"
content = filepath.read_text(encoding="utf-8")
old = """cursor = self.data_structure['cursor']
                query = f"SELECT SOURCE_SYSTEM FROM source_data WHERE SOURCE_OBJECT = '{node}' LIMIT 1\""""
new = """cursor = self.data_structure['cursor']
                if node.lower().startswith('stg_hub_') or node.lower().startswith('stg_link_'):
                    continue
                import re
                source_object = re.sub(r'^(hub|sat|link)_', '', node.lower())
                query = f"SELECT SOURCE_SYSTEM FROM source_data WHERE SOURCE_OBJECT = '{source_object}' LIMIT 1\""""
content = content.replace(old, new)
filepath.write_text(content, encoding="utf-8")
print("Fixed: excel.py")

##################################################################################################################################
# Fix 3: stage.py - source_object prefix removal
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/procs/sqlite3/stage.py"
content = filepath.read_text(encoding="utf-8")
old1 = """if has_column(cursor, "source_data", "output_dir"):
        query = f\"\"\"SELECT Source_Schema_Physical_Name"""
new1 = """if has_column(cursor, "source_data", "output_dir"):
        import re
        source_object = re.sub(r'^(hub|sat|link)_', '', source_object.lower())
        query = f\"\"\"SELECT Source_Schema_Physical_Name"""
old2 = """else:
        query = f\"\"\"SELECT Source_Schema_Physical_Name,Source_Table_Physical_Name, Record_Source_Column, Load_Date_Column, Source_System FROM source_data src"""
new2 = """else:
        import re
        source_object = re.sub(r'^(hub|sat|link)_', '', source_object.lower())
        query = f\"\"\"SELECT Source_Schema_Physical_Name,Source_Table_Physical_Name, Record_Source_Column, Load_Date_Column, Source_System FROM source_data src"""
content = content.replace(old1, new1)
content = content.replace(old2, new2)
filepath.write_text(content, encoding="utf-8")
print("Fixed: stage.py")

"""
##################################################################################################################################
# Fix 4: hub.py - get_groupname None-safe
##################################################################################################################################

import re

filepath = SITE_PACKAGES / "backend/procs/sqlite3/hub.py"
content = filepath.read_text(encoding="utf-8")
content = re.sub(
    r'(def get_groupname\(cursor,object_id\):.*?cursor\.execute\(query\)\n)    return cursor\.fetchone\(\)\[0\]',
    r"\1    result = cursor.fetchone()\n    return result[0] if result and result[0] else ''",
    content,
    flags=re.DOTALL
)
filepath.write_text(content, encoding="utf-8")
print("Fixed: hub.py")

##################################################################################################################################
# Fix 5: satellite.py - get_groupname None-safe
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/procs/sqlite3/satellite.py"
content = filepath.read_text(encoding="utf-8")
content = re.sub(
    r'(def get_groupname\(cursor,object_id\):.*?cursor\.execute\(query\)\n)    return cursor\.fetchone\(\)\[0\]',
    r"\1    result = cursor.fetchone()\n    return result[0] if result and result[0] else ''",
    content,
    flags=re.DOTALL
)
filepath.write_text(content, encoding="utf-8")
print("Fixed: satellite.py")

##################################################################################################################################
# Fix 6: link.py - get_groupname None-safe
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/procs/sqlite3/link.py"
content = filepath.read_text(encoding="utf-8")
content = re.sub(
    r'(def get_groupname\(cursor,object_id\):.*?cursor\.execute\(query\)\n)    return cursor\.fetchone\(\)\[0\]',
    r"\1    result = cursor.fetchone()\n    return result[0] if result and result[0] else ''",
    content,
    flags=re.DOTALL
)
filepath.write_text(content, encoding="utf-8")
print("Fixed: link.py")
"""

##################################################################################################################################
# Fix 4,5,6: get_groupname None-safe in hub.py, satellite.py, link.py
##################################################################################################################################

import re

for filename in ["hub.py", "satellite.py", "link.py"]:
    filepath = SITE_PACKAGES / f"backend/procs/sqlite3/{filename}"
    content = filepath.read_text(encoding="utf-8")
    # Fehlerhafte Zeile mit Backslash-Quotes ersetzen
    content = content.replace(
        "return result[0] if result and result[0] else \\'\\'\n",
        "return result[0] if result and result[0] else ''\n"
    )
    content = content.replace(
        'return result[0] if result and result[0] else \\\'\\\'',
        "return result[0] if result and result[0] else ''"
    )
    filepath.write_text(content, encoding="utf-8")
    print(f"Fixed: {filename}")

##################################################################################################################################
# Fix 7: hub.py - generate_hub_list source_object prefix removal
##################################################################################################################################

for filename, funcname in [("hub.py", "generate_hub_list"), 
                            ("satellite.py", "generate_satellite_list"),
                            ("link.py", "generate_link_list")]:
    filepath = SITE_PACKAGES / f"backend/procs/sqlite3/{filename}"
    lines = filepath.read_text(encoding="utf-8").splitlines()
    new_lines = []
    for i, line in enumerate(lines):
        new_lines.append(line)
        if f"def {funcname}" in line:
            new_lines.append("    import re")
            new_lines.append("    source_object = re.sub(r'^(hub|sat|link)_', '', source_object.lower())")
    filepath.write_text("\n".join(new_lines), encoding="utf-8")
    print(f"Fixed: {filename} - {funcname} source_object prefix removal")


##################################################################################################################################
# Fix 7: satellite.py - add 0 as suffix to "sat" and not before second last underscore
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/procs/sqlite3/satellite.py"
lines = filepath.read_text(encoding="utf-8").splitlines()
new_lines = []
for line in lines:
    if "satellite_model_name_splitted_list[-2] += '0'" in line:
        new_lines.append(line.replace("[-2]", "[0]"))
    else:
        new_lines.append(line)
filepath.write_text("\n".join(new_lines), encoding="utf-8")
print("Fixed: satellite.py - sat name 0 position")

##################################################################################################################################
# Fix 8: graph_utils.py - case-insensitive column name for Target_Link_table_physical_name
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/graph_utils.py"
content = filepath.read_text(encoding="utf-8")
content = content.replace(
    "link = row.get('Target_Link_table_physical_name')",
    "link = row.get('Target_Link_table_physical_name') or row.get('Target_link_table_physical_name')"
)
filepath.write_text(content, encoding="utf-8")
print("Fixed: graph_utils.py - Target_Link_table_physical_name case")

##################################################################################################################################
# Fix 9: excel.py - Fix aktualisieren auch für stg_link
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/excel.py"
content = filepath.read_text(encoding="utf-8")
content = content.replace(
    "source_object = re.sub(r'^(hub|sat|link|stg_hub)_', '', node.lower())",
    "if node.lower().startswith('stg_hub_') or node.lower().startswith('stg_link_'):\n                    continue\n                source_object = re.sub(r'^(hub|sat|link)_', '', node.lower())"
)
filepath.write_text(content, encoding="utf-8")
print("Fixed: excel.py - skip stg_link_* nodes")

##################################################################################################################################
# Fix 10:  excel.py - Link-Nodes beim Stage-Lookup überspringen
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/excel.py"
content = filepath.read_text(encoding="utf-8")
content = content.replace(
    "if node.lower().startswith('stg_hub_') or node.lower().startswith('stg_link_'):\n                    continue\n                source_object = re.sub(r'^(hub|sat|link)_', '', node.lower())",
    "if node.lower().startswith('stg_hub_') or node.lower().startswith('stg_link_') or node.lower().startswith('link_'):\n                    continue\n                source_object = re.sub(r'^(hub|sat)_', '', node.lower())"
)
filepath.write_text(content, encoding="utf-8")
print("Fixed: excel.py - skip link_* nodes in source lookup")

##################################################################################################################################
# Fix 11:  stage.py - remove prefix in gen_hashed_columns
##################################################################################################################################

filepath = SITE_PACKAGES / "backend/procs/sqlite3/stage.py"
content = filepath.read_text(encoding="utf-8")
content = content.replace(
    "def gen_hashed_columns(cursor, hashdiff_naming, source_name,source_object):\n  \n  command = \"\"",
    "def gen_hashed_columns(cursor, hashdiff_naming, source_name,source_object):\n  import re\n  source_object = re.sub(r'^(hub|sat|link)_', '', source_object.lower())\n  command = \"\""
)
filepath.write_text(content, encoding="utf-8")
print("Fixed: stage.py - gen_hashed_columns source_object prefix removal")

##################################################################################################################################
# Cache löschen
##################################################################################################################################

for cache in [
    SITE_PACKAGES / "backend/procs/sqlite3/__pycache__",
    SITE_PACKAGES / "backend/__pycache__"
]:
    if cache.exists():
        shutil.rmtree(cache)
print("Cleared: __pycache__")

# Temporär in fix_turbovault.py hinzufügen
filepath = SITE_PACKAGES / "backend/procs/sqlite3/hub.py"
content = filepath.read_text(encoding="utf-8")
content = content.replace(
    "    cursor.execute(query)\n    results = cursor.fetchall()\n    return results\ndef generate_source_models",
    "    print(f'DEBUG hub query: source_name={source_name}, source_object={source_object}')\n    cursor.execute(query)\n    results = cursor.fetchall()\n    print(f'DEBUG hub results: {results}')\n    return results\ndef generate_source_models"
)
filepath.write_text(content, encoding="utf-8")
print("Added debug to hub.py")

print("Done.")