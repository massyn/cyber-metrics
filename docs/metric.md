{%- macro icon(text) -%}
    {%- if text == 'control' -%}
        ![control](https://img.shields.io/badge/CONTROL-1E90FF)
    {%- elif text == 'risk' -%}
        ![risk](https://img.shields.io/badge/RISK-DC143C)
    {%- elif text == 'performance' -%}
        ![performance](https://img.shields.io/badge/PERFORMANCE-32CD32)
    {%- else -%}
        {{ text }}
    {%- endif -%}
{%- endmacro -%}

# {{ data['title'] }}

## Description

{{ data['description'] }}

## Meta Data

| Attribute | Value |
|-----------|-------|
|**Metric id**|`{{ data['metric_id'] }}`|
|**Domain**|{{ data['domain'] }}|
|**SLO**|{{ "{:.2f}".format(data['slo_min'] * 100) }}% - {{ "{:.2f}".format(data['slo'] * 100) }}%|
|**Weight**|{{ data['weight'] }}|
|**Type**|{{ icon(data['type']) }}|

{% for v in data['variants'] %}
## `{{ v.filename }}`

{% if v.how %}
### How we measure it

{{ v.how }}
{% endif %}

{% if v.query %}
### Code

```sql
{{ v.query }}
```
{% else %}
There is no query for this metric yet.
{% endif %}
{% endfor %}
