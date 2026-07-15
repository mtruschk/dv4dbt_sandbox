{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_purchase
    bk_columns: 'purchase_id'
    hk_column: PURCHASE_HK
    rsrc_static: 'psa.purchase'
hashkey: PURCHASE_HK
business_keys: 
  - 'purchase_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
