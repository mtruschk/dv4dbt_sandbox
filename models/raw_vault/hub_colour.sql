{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_colour
    bk_columns: 'colour_id'
    hk_column: COLOUR_HK
    rsrc_static: 'psa.colour'
hashkey: COLOUR_HK
business_keys: 
  - 'colour_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
