{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_category
    fk_columns: 
      - 'CATEGORY_HK'
      - 'DEPARTMENT_HK'
    rsrc_static: 'psa.category'
link_hashkey: CATEGORY_DEPARTMENT_HK 
foreign_hashkeys: 
  - 'CATEGORY_HK'
  - 'DEPARTMENT_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}