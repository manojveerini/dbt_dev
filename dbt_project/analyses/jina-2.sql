{% set apples = ["1", "2", "3"] %}

{% for item in apples %}
select '{{ item }}' as apple{% if not loop.last %}
union all
{% endif %}
{% endfor %} 