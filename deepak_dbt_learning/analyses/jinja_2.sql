{%- set apples = ["Gala", "Honeycrisp", "Fuji", "Granny Smith", "Red Delicious", "Golden Delicious"] -%}

{% for i in apples %}
    {% if i != "Honeycrisp" %}
        {{i}}
    {% else %} 
        I love {{i}}
    {% endif %}
{% endfor %}
