{{ config(schema='rdv',
           materialized='incremental',
           unique_key=['PRODUCT_PRODUCT_LINE_HK', 'ldts']) }}

{%- set yaml_metadata -%}
source_model: "stg_product"
tracked_hashkey: "PRODUCT_PRODUCT_LINE_HK"
additional_columns:
  - product_valid_from

{%- endset -%}

{%- set metadata_dict = fromyaml(yaml_metadata) -%}

{{ datavault4dbt.eff_sat_v0(tracked_hashkey=metadata_dict.get('tracked_hashkey'),
                             source_model=metadata_dict.get('source_model')) }}
