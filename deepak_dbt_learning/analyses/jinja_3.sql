{% set incr_flag =1 %}
{% set last_load_dt = 3 %}
{% set column_name = ["sales_id", "date_sk", "store_sk", "product_sk", "quantity"] %}

select 
    {% for i in column_name %}
        {{- i -}}
        {%-if not loop.last -%}, {% endif %}
    {%- endfor %}
from {{ref("bronze_sales")}} 
{% if incr_flag == 1 %}
    where date_sk > {{last_load_dt}}
{% endif %}



