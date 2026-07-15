{{ config(schema='rdv',
          materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_supplier
    fk_columns: 
      - 'SUPPLIER_HK'
      - 'SUPPLIER_GROUP_HK'
    rsrc_static: 'psa.supplier'
link_hashkey: SUPPLIER_SUPPLIER_GROUP_HK 
foreign_hashkeys: 
  - 'SUPPLIER_HK'
  - 'SUPPLIER_GROUP_HK'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.link(link_hashkey=metadata_dict.get("link_hashkey"),
        foreign_hashkeys=metadata_dict.get("foreign_hashkeys"),
        source_models=metadata_dict.get("source_models")) }}