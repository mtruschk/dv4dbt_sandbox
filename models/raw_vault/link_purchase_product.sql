{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_purchase
    fk_columns: 
      - 'PURCHASE_HK'
      - 'PRODUCT_HK'
    rsrc_static: 'psa.purchase'
link_hashkey: PURCHASE_PRODUCT_HK 
foreign_hashkeys: 
  - 'PURCHASE_HK'
  - 'PRODUCT_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}