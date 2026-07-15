{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'model'
hashed_columns:
  MODEL_HK:
    - model_id
  MODEL_BASE_HK:
    - model_id
    - base_id
  MODEL_PRODUCT_FAMILY_HK:
    - model_id
    - product_family_id
  BASE_HK:
    - base_id
  MODEL_HK:
    - model_id
    - model_id
  PRODUCT_FAMILY_HK:
    - product_family_id
  hd_sat_model:
    is_hashdiff: true
    columns:
      - model_value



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