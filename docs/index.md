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

# Cyber Metrics Library

Cyber security metrics for people who have to report on security. Each one says what it measures, what counts as a pass, the target and, where it can be measured, the query that does it.

You can use the list as a reference for your own reporting, or run the queries against your own data with the [code on GitHub](https://github.com/massyn/metrics): [posture](https://github.com/massyn/posture) collects the data from your security tools and a script scores it.

## Types of metric

| Type | What it tells you | Example |
|------|-------------------|---------|
| ![control](https://img.shields.io/badge/CONTROL-1E90FF) | Whether something that reduces risk is in place | Devices with a screen lock |
| ![risk](https://img.shields.io/badge/RISK-DC143C) | Where you are exposed | Systems without urgent vulnerabilities |
| ![performance](https://img.shields.io/badge/PERFORMANCE-32CD32) | Whether the work is getting done in time | Systems without overdue urgent vulnerabilities |

## Reading a score

A score is the percentage of resources that pass, so 100% is always good. Each metric has a minimum and a target: below the minimum is red, between the two is amber, and at or above the target is green.

## Vulnerability metrics

A vulnerability is urgent if its CVE is on CISA's [Known Exploited Vulnerabilities (KEV) list](https://www.cisa.gov/known-exploited-vulnerabilities-catalog), or can be attacked over the network with no login and no user action and gives full control. Everything else is normal. By default an urgent one should be off a system within 14 days of being detected, and a normal one within 90.

{% for category in data -%}
## {{ category }}

| Metric | Type |
|--------|------|
{% for m in data[category] -%}
|[{{ m['title'] }}]({{ m['metric_id'] }}.md)|{{ icon(m['type']) }}|
{% endfor %}

{% endfor %}