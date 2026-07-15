{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_brand
    fk_columns: 
      - 'BRAND_HK'
      - 'MANUFACTURER_HK'
    rsrc_static: 'psa.brand'
link_hashkey: BRAND_MANUFACTURER_HK 
foreign_hashkeys: 
  - 'BRAND_HK'
  - 'MANUFACTURER_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}