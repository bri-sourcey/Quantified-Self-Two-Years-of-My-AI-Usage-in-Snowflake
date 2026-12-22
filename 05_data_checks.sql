-- 05: Data checks used while building the dataset

-- Date range and row count per source
select workspace,
       min(created_at) as first_request,
       max(created_at) as last_request,
       count(*) as requests
from all_activities
group by workspace
order by first_request;

-- How much of the account-wide export overlaps the workspace exports
select
  min(created_at) as first_request,
  max(created_at) as last_request,
  count(*) as total_rows,
  count_if(created_at >= '2026-02-16') as rows_since_workspaces
from account_all_time;

-- Compare columns between the account export and a workspace export
-- (found the extra SPEND_IS_KNOWN column)
describe table account_all_time;
describe table default;

-- How many requests change month when converted from UTC to Pacific
select count(*)
from all_activities
where date_trunc('month', created_at)
   != date_trunc('month', convert_timezone('UTC', 'America/Los_Angeles', created_at));

-- Failed requests: no output and no cost
select count(*) as failed_requests,
       round(count(*) * 100 / (select count(*) from all_activities), 1) as pct
from all_activities
where tokens_completion = 0 and cost_total = 0;

-- Grand totals
select sum(cost_total) as total_spend, count(*) as requests
from all_activities;
