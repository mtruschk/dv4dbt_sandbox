{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_client_class
    bk_columns: 'client_class_id'
    hk_column: CLIENT_CLASS_HK
    rsrc_static: 'psa.client_class'
hashkey: CLIENT_CLASS_HK
business_keys: 
  - 'client_class_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
