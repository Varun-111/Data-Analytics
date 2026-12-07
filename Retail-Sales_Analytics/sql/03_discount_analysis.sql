-- Discount vs. profitability for Furniture category
select
    discount,
    count(*) as total_records,
    round(sum(sales), 2) as revenue,
    round(sum(profit), 2) as profit,
    round(
        sum(profit) * 100.0 / NULLIF(SUM(sales), 0),
        2
    ) as profit_margin_pct
from sales_raw
where category = 'Furniture'
group by discount
order by discount

-- After running the above query we can draw that, 
-- Furniture sales with discounts of 30% or higher are associated with 
-- negative aggregate profit margins in this dataset, while discount groups of 20% 
-- or lower remain profitable overall.
