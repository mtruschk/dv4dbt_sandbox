{{ config(schema='rdv',
           materialized='incremental',
           unique_key=['DEPARTMENT_HK', 'ldts']) }} 

{%- set yaml_metadata -%}
source_model: "stg_department" 
parent_hashkey: "DEPARTMENT_HK"
src_hashdiff: 'hd_sat_department'
src_payload: 
  - department_value

{%- endset -%}    

{%- set metadata_dict = fromyaml(yaml_metadata) -%}

{{ datavault4dbt.sat_v0(parent_hashkey=metadata_dict.get('parent_hashkey'),
                        src_hashdiff=metadata_dict.get('src_hashdiff'),
                        source_model=metadata_dict.get('source_model'),
                        src_payload=metadata_dict.get('src_payload')) }}