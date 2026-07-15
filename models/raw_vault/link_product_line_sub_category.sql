{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_product_line
    fk_columns: 
      - 'PRODUCT_LINE_HK'
      - 'SUB_CATEGORY_HK'
    rsrc_static: 'psa.product_line'
link_hashkey: PRODUCT_LINE_SUB_CATEGORY_HK 
foreign_hashkeys: 
  - 'PRODUCT_LINE_HK'
  - 'SUB_CATEGORY_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}