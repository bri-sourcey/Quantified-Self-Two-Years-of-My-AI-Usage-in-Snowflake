-- 03: When do I use it most? (Question 2)

-- By day of week, in calendar order
select dayname(convert_timezone('UTC', 'America/Los_Angeles', created_at)) as weekday,
       dayofweek(convert_timezone('UTC', 'America/Los_Angeles', created_at)) as day_num,
       count(*) as requests,
       sum(cost_total) as spend
from all_activities
group by weekday, day_num
order by day_num;

-- By hour of day (0 = midnight, Pacific time)
select hour(convert_timezone('UTC', 'America/Los_Angeles', created_at)) as hour_pt,
       count(*) as requests,
       sum(cost_total) as spend
from all_activities
group by hour_pt
order by hour_pt;
