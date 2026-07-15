{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_sub_category
    fk_columns: 
      - 'SUB_CATEGORY_HK'
      - 'CATEGORY_HK'
    rsrc_static: 'psa.sub_category'
link_hashkey: SUB_CATEGORY_CATEGORY_HK 
foreign_hashkeys: 
  - 'SUB_CATEGORY_HK'
  - 'CATEGORY_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}