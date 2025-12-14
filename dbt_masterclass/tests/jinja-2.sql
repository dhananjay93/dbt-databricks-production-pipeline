{%- set apples = ["Gala", "Fuji", "Honeycrisp","mcintosh", "Granny Smith"] -%}


{%- for apple in apples -%}
  {% if apple == "Fuji" %}
    {{apple}}
  {% else %}
    {{- apple | lower -}}
  {% endif %}
{%- endfor -%}