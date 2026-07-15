{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_product_family
    bk_columns: 'product_family_id'
    hk_column: PRODUCT_FAMILY_HK
    rsrc_static: 'psa.product_family'
hashkey: PRODUCT_FAMILY_HK
business_keys: 
  - 'product_family_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
