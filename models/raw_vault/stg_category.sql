{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'category'
hashed_columns:
  CATEGORY_HK:
    - category_id
  CATEGORY_DEPARTMENT_HK:
    - category_id
    - department_id
  CATEGORY_HK:
    - category_id
  DEPARTMENT_HK:
    - department_id
  hd_sat_category:
    is_hashdiff: true
    columns:
      - category_value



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