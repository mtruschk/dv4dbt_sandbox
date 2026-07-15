{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_client
    fk_columns: 
      - 'CLIENT_HK'
      - 'CLIENT_CLASS_HK'
    rsrc_static: 'psa.client'
link_hashkey: CLIENT_CLIENT_CLASS_HK 
foreign_hashkeys: 
  - 'CLIENT_HK'
  - 'CLIENT_CLASS_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}