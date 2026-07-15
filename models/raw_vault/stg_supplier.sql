{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'supplier'
hashed_columns:
  SUPPLIER_HK:
    - supplier_id
  SUPPLIER_SUPPLIER_GROUP_HK:
    - supplier_id
    - supplier_group_id
  SUPPLIER_GROUP_HK:
    - supplier_group_id
  SUPPLIER_HK:
    - supplier_id
  hd_sat_supplier:
    is_hashdiff: true
    columns:
      - supplier_value



rsrc: '_src_file' 
ldts: '_load_ts'
include_source_columns: true

{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.stage(source_model=metadata_dict.get('source_model'),
                        ldts=metadata_dict.get('ldts'),
                        rsrc=metadata_dict.get('rsrc'),
                        hashed_columns=metadata_dict.get('hashed_columns'),
                        derived_columns=metadata_dict.get('derived_columns'),
                        prejoined_columns=metadata_dict.get('prejoined_columns'),
                        missing_columns=metadata_dict.get('missing_columns')) }}