{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_model
    fk_columns: 
      - 'MODEL_HK'
      - 'PRODUCT_FAMILY_HK'
    rsrc_static: 'psa.model'
link_hashkey: MODEL_PRODUCT_FAMILY_HK 
foreign_hashkeys: 
  - 'MODEL_HK'
  - 'PRODUCT_FAMILY_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}