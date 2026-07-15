{{ config(schema='rdv',
           materialized='incremental',
           unique_key=['LOCATION_REGION_HK', 'ldts']) }}

{%- set yaml_metadata -%}
source_model: "stg_location"
tracked_hashkey: "LOCATION_REGION_HK"
additional_columns:
  - location_valid_from

{%- endset -%}

{%- set metadata_dict = fromyaml(yaml_metadata) -%}

{{ datavault4dbt.eff_sat_v0(tracked_hashkey=metadata_dict.get('tracked_hashkey'),
                             source_model=metadata_dict.get('source_model')) }}
