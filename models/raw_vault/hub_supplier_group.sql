{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_supplier_group
    bk_columns: 'supplier_group_id'
    hk_column: SUPPLIER_GROUP_HK
    rsrc_static: 'psa.supplier_group'
hashkey: SUPPLIER_GROUP_HK
business_keys: 
  - 'supplier_group_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
