{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_brand
    bk_columns: 'brand_id'
    hk_column: BRAND_HK
    rsrc_static: 'psa.brand'
hashkey: BRAND_HK
business_keys: 
  - 'brand_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
