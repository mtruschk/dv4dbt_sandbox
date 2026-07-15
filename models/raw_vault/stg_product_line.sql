{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'product_line'
hashed_columns:
  PRODUCT_LINE_HK:
    - product_line_id
  PRODUCT_LINE_SUB_CATEGORY_HK:
    - product_line_id
    - sub_category_id
  PRODUCT_LINE_HK:
    - product_line_id
  SUB_CATEGORY_HK:
    - sub_category_id
  hd_sat_product_line:
    is_hashdiff: true
    columns:
      - product_line_value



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