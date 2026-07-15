{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'purchase'
hashed_columns:
  PURCHASE_HK:
    - purchase_id
  PURCHASE_CLIENT_HK:
    - purchase_id
    - client_id
  PURCHASE_PRODUCT_HK:
    - purchase_id
    - product_id
  CLIENT_HK:
    - client_id
  PRODUCT_HK:
    - product_id
  PURCHASE_HK:
    - purchase_id
    - purchase_id
  hd_sat_purchase:
    is_hashdiff: true
    columns:
      - purchase_value
      - purchase_quantity
      - purchase_price
      - purchase_order_date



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