-- 04: Top model each month (Question 4)
-- ROW_NUMBER ranks models by spend within each month;
-- QUALIFY keeps only rank 1, so no CTE is needed.

select
    date_trunc('month', convert_timezone('UTC', 'America/Los_Angeles', created_at)) as month_pt,
    model_permaslug,
    count(*) as requests,
    sum(cost_total) as spend
from all_activities
group by month_pt, model_permaslug
qualify row_number() over (partition by month_pt order by sum(cost_total) desc) = 1
order by month_pt;
