{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_product
    fk_columns: 
      - 'PRODUCT_HK'
      - 'MODEL_HK'
    rsrc_static: 'psa.product'
link_hashkey: PRODUCT_MODEL_HK 
foreign_hashkeys: 
  - 'PRODUCT_HK'
  - 'MODEL_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}