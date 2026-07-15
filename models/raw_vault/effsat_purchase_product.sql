{{ config(schema='rdv',
           materialized='incremental',
           unique_key=['PURCHASE_PRODUCT_HK', 'ldts']) }}

{%- set yaml_metadata -%}
source_model: "stg_purchase"
tracked_hashkey: "PURCHASE_PRODUCT_HK"
additional_columns:
  - purchase_valid_from

{%- endset -%}

{%- set metadata_dict = fromyaml(yaml_metadata) -%}

{{ datavault4dbt.eff_sat_v0(tracked_hashkey=metadata_dict.get('tracked_hashkey'),
                             source_model=metadata_dict.get('source_model')) }}
