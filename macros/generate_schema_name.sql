{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- set schema_map = {'stg': 'staging', 'rdv': 'raw_vault'} -%}
    {%- if custom_schema_name is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ schema_map.get(custom_schema_name | trim, custom_schema_name | trim) }}
    {%- endif -%}
{%- endmacro %}