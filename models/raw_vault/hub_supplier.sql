{{ config(schema='rdv',
    materialized='incremental') }}

{%- set yaml_metadata -%}
source_models: 
  - name: stg_supplier
    bk_columns: 'supplier_id'
    hk_column: SUPPLIER_HK
    rsrc_static: 'psa.supplier'
hashkey: SUPPLIER_HK
business_keys: 
  - 'supplier_id'
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.hub(hashkey=metadata_dict.get("hashkey"),
        business_keys=metadata_dict.get("business_keys"),
        source_models=metadata_dict.get("source_models")) }}
