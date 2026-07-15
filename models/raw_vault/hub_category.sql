{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_category
    bk_columns: 'category_id'
    hk_column: CATEGORY_HK
    rsrc_static: 'psa.category'
hashkey: CATEGORY_HK
business_keys: 
  - 'category_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
