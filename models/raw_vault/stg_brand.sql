{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'brand'
hashed_columns:
  BRAND_HK:
    - brand_id
  BRAND_MANUFACTURER_HK:
    - brand_id
    - manufacturer_id
  BRAND_SUPPLIER_HK:
    - brand_id
    - supplier_id
  BRAND_HK:
    - brand_id
    - brand_id
  MANUFACTURER_HK:
    - manufacturer_id
  SUPPLIER_HK:
    - supplier_id
  hd_sat_brand:
    is_hashdiff: true
    columns:
      - brand_value



rsrc: '_src_file' 
ldts: '_load_ts'
include_source_columns: true

{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{ datavault4dbt.stage(source_model=metadata_dict.get('source_model'),
                        ldts=metadata_dict.get('ldts'),
                        rsrc=metadata_dict.get('rsrc'),
                        hashed_columns=metadata_dict.get('hashed_columns'),
                        derived_columns=metadata_dict.get('derived_columns'),
                        prejoined_columns=metadata_dict.get('prejoined_columns'),
                        missing_columns=metadata_dict.get('missing_columns')) }}