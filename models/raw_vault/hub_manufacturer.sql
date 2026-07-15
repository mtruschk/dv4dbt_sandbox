{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_manufacturer
    bk_columns: 'manufacturer_id'
    hk_column: MANUFACTURER_HK
    rsrc_static: 'psa.manufacturer'
hashkey: MANUFACTURER_HK
business_keys: 
  - 'manufacturer_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
