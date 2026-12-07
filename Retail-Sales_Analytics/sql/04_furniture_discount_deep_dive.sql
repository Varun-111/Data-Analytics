select
    sub_category,
    case
        when discount < 0.30 then 'Below 30%'
        else '30% and above'
    end as discount_group,
    count(*) as total_records,
    round(sum(sales), 2) as revenue,
    round(sum(profit), 2) as profit,
    round(
        sum(profit) * 100.0 / NULLIF(sum(sales), 0),
        2
    ) as profit_margin_pct
from sales_raw
where category = 'Furniture'
group by
    sub_category,
    case
        when discount < 0.30 then 'Below 30%'
        else '30% and above'
    end
order by sub_category, discount_group;