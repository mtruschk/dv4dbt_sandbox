{{ config(materialized='view') }}
{{ config(schema='stg') }}

{%- set yaml_metadata -%}
source_model: 
  'psa': 'client'
hashed_columns:
  CLIENT_HK:
    - client_id
  CLIENT_CLIENT_CLASS_HK:
    - client_id
    - client_class_id
  CLIENT_LOCATION_HK:
    - client_id
    - location_id
  CLIENT_CLASS_HK:
    - client_class_id
  CLIENT_HK:
    - client_id
    - client_id
  LOCATION_HK:
    - location_id
  hd_sat_client:
    is_hashdiff: true
    columns:
      - client_value
      - client_post_address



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