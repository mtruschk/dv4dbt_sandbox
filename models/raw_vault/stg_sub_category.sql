{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'sub_category'
hashed_columns:
  SUB_CATEGORY_HK:
    - sub_category_id
  SUB_CATEGORY_CATEGORY_HK:
    - sub_category_id
    - category_id
  CATEGORY_HK:
    - category_id
  SUB_CATEGORY_HK:
    - sub_category_id
  hd_sat_sub_category:
    is_hashdiff: true
    columns:
      - sub_category_value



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