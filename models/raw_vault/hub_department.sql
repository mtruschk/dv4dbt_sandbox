{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_department
    bk_columns: 'department_id'
    hk_column: DEPARTMENT_HK
    rsrc_static: 'psa.department'
hashkey: DEPARTMENT_HK
business_keys: 
  - 'department_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
