{% macro generate_schema_name(custom_schema_name, node) -%}
  {# Dedicated project database only: avoid MARTS_STAGING schema names. #}
  {{ custom_schema_name | trim if custom_schema_name else target.schema }}
{%- endmacro %}
