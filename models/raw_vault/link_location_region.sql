{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_location
    fk_columns: 
      - 'LOCATION_HK'
      - 'REGION_HK'
    rsrc_static: 'psa.location'
link_hashkey: LOCATION_REGION_HK 
foreign_hashkeys: 
  - 'LOCATION_HK'
  - 'REGION_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}