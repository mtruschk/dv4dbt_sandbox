{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'product'
hashed_columns:
  PRODUCT_HK:
    - product_id
  PRODUCT_BRAND_HK:
    - product_id
    - brand_id
  PRODUCT_COLOUR_HK:
    - product_id
    - colour_id
  PRODUCT_LOCATION_HK:
    - product_id
    - location_id
  PRODUCT_MODEL_HK:
    - product_id
    - model_id
  PRODUCT_PRODUCT_LINE_HK:
    - product_id
    - product_line_id
  BRAND_HK:
    - brand_id
  COLOUR_HK:
    - colour_id
  LOCATION_HK:
    - location_id
  MODEL_HK:
    - model_id
  PRODUCT_HK:
    - product_id
    - product_id
    - product_id
    - product_id
    - product_id
  PRODUCT_LINE_HK:
    - product_line_id
  hd_sat_product:
    is_hashdiff: true
    columns:
      - product_value
      - product_price
      - product_definition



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