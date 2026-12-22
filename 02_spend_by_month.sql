-- 02: Spend by month, running total, month-over-month (Questions 1 and 3)
-- Timestamps are stored in UTC; converted to Pacific before truncating to month.

with monthly_spend as (
    select
        date_trunc('month', convert_timezone('UTC', 'America/Los_Angeles', created_at)) as month_pt,
        count(*) as requests,
        sum(cost_total) as spend
    from all_activities
    group by month_pt
)
select
    month_pt,
    requests,
    spend,
    sum(spend) over (order by month_pt) as running_total,
    spend - lag(spend) over (order by month_pt) as mom_change,
    round((spend - lag(spend) over (order by month_pt))
          / nullif(lag(spend) over (order by month_pt), 0) * 100, 1) as mom_pct
from monthly_spend
order by month_pt;
