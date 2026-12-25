{%- macro icon(text) -%}
    {%- if text == 'control' -%}
        ![control](https://img.shields.io/badge/CONTROL-0000F0)
    {%- elif text == 'risk' -%}
        ![risk](https://img.shields.io/badge/RISK-c00000)
    {%- elif text == 'performance' -%}
        ![performance](https://img.shields.io/badge/PERFORMANCE-0F00)
    {%- else -%}
        {{ text }}
    {%- endif -%}
{%- endmacro -%}


| Domain | Metric | Type | Query |
|--|--|--|--|
{% for domain, entries in data.items() -%}
{% for x in entries -%}
| {{ domain if loop.first else '' }} | [{{ x['title'] }}](#{{ x['metric_id'] }}) | {{ icon(x['type']) }} | {{ "![yes](https://img.shields.io/badge/YES-00F0)" if x['measured'] else "![No](https://img.shields.io/badge/NO-00F)" }} |
{% endfor -%}
{% endfor %}

## List of metrics
{% for entries in data.values() %}{% for x in entries %}
<a id="{{ x['metric_id'] }}"></a>

### {{ x['title'] }}

{{ x['description'] }}

| Attribute | Value |
|-----------|-------|
|**Metric id**|`{{ x['metric_id'] }}`|
|**Domain**|{{ x['domain'] }}|
|**SLO**|{{ "{:.2f}".format(x['slo_min'] * 100) }}% - {{ "{:.2f}".format(x['slo'] * 100) }}%|
|**Weight**|{{ x['weight'] }}|
|**Type**|{{ icon(x['type']) }}|
|**Files**|{% for v in x['variants'] %}`{{ v.filename }}`{% if not loop.last %}, {% endif %}{% endfor %}|

{% endfor %}{% endfor %}
