{{ config(schema='rdv',
           materialized='incremental',
           unique_key=['PRODUCT_HK', 'ldts']) }} 

{%- set yaml_metadata -%}
source_model: "stg_product" 
parent_hashkey: "PRODUCT_HK"
src_hashdiff: 'hd_sat_product'
src_payload:
  - product_value
  - product_price
  - product_definition

{%- endset -%}    

{%- set metadata_dict = fromyaml(yaml_metadata) -%}

{{ datavault4dbt.sat_v0(parent_hashkey=metadata_dict.get('parent_hashkey'),
                        src_hashdiff=metadata_dict.get('src_hashdiff'),
                        source_model=metadata_dict.get('source_model'),
                        src_payload=metadata_dict.get('src_payload')) }}