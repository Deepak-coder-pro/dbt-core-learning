with
    bronze_returns as (
        select sales_id, date_sk, store_sk, product_sk, refund_amount
        from {{ ref("bronze_returns") }}
    ),
    bronze_store as (
        select store_sk, store_code, store_name, country from {{ ref("bronze_store") }}
    ),
    bronze_date as (
        select date_sk, month(to_date(month_name, 'MMMM')) as month_name, year
        from {{ ref("bronze_date") }}
    ),

    joined_query as (
        select
            s.store_code, s.store_name, d.month_name, d.year, r.refund_amount, s.country
        from bronze_returns as r
        inner join bronze_store as s on s.store_sk = r.store_sk
        inner join bronze_date as d on d.date_sk = r.date_sk
    ),
    agg_query as (
        select
            store_code,
            store_name,
            country,
            lpad(month_name, 2, "0") as month,
            year,
            sum(refund_amount) as total_refund_amount
        from joined_query
        group by store_code, store_name, month_name, year, country
        order by month
    ),
    rank_query as (
        select
            store_code,
            store_name,
            country,
            month,
            year,
            total_refund_amount,
            row_number() over (
                partition by month, year
                order by total_refund_amount desc
                rows between unbounded preceding and current row
            ) as rnk
        from agg_query
    )

select * except (rnk)
from rank_query
where rnk = 1
