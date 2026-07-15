{{ config(schema='rdv',
           materialized='incremental',
           unique_key=['CLIENT_LOCATION_HK', 'ldts']) }}

{%- set yaml_metadata -%}
source_model: "stg_client"
tracked_hashkey: "CLIENT_LOCATION_HK"
additional_columns:
  - client_valid_from

{%- endset -%}

{%- set metadata_dict = fromyaml(yaml_metadata) -%}

{{ datavault4dbt.eff_sat_v0(tracked_hashkey=metadata_dict.get('tracked_hashkey'),
                             source_model=metadata_dict.get('source_model')) }}
