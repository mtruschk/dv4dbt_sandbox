{{ config(schema='rdv',
           materialized='incremental',
           unique_key=['PURCHASE_HK', 'ldts']) }} 

{%- set yaml_metadata -%}
source_model: "stg_purchase" 
parent_hashkey: "PURCHASE_HK"
src_hashdiff: 'hd_sat_purchase'
src_payload:
  - purchase_value
  - purchase_quantity
  - purchase_price
  - purchase_order_date

{%- endset -%}    

{%- set metadata_dict = fromyaml(yaml_metadata) -%}

{{ datavault4dbt.sat_v0(parent_hashkey=metadata_dict.get('parent_hashkey'),
                        src_hashdiff=metadata_dict.get('src_hashdiff'),
                        source_model=metadata_dict.get('source_model'),
                        src_payload=metadata_dict.get('src_payload')) }}