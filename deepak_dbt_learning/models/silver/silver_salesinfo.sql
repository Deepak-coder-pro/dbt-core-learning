with
    bronze_sales as (
        select
            sales_id,
            product_sk,
            customer_sk,
            gross_amount,
            payment_method,
            {{ multipy("unit_price", "quantity") }} as calculated_gross_amount
        from {{ ref("bronze_sales") }}
    ),
    bronze_product as (select product_sk, category from {{ ref("bronze_product") }}),

    bronze_customer as (select customer_sk, gender from {{ ref("bronze_customer") }}),
    joined_query as (
        select s.sales_id, s.gross_amount, s.payment_method, p.category, c.gender
        from bronze_sales as s
        inner join bronze_product as p on s.product_sk = p.product_sk
        inner join bronze_customer as c on s.customer_sk = c.customer_sk
    )

select category, gender, round(sum(gross_amount), 2) as total_sales
from joined_query
group by category, gender
order by total_sales desc
