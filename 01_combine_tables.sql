-- 01: Combine the six OpenRouter exports into one table
-- Five workspace exports + one account-wide export.
-- The account-wide export overlaps the workspace exports from 2026-02-16 on,
-- so only its earlier rows are kept. Its extra column (SPEND_IS_KNOWN) is
-- excluded so every UNION ALL branch has the same columns.

create or replace table all_activities as
select 'workspace_one' as workspace, * from default
union all
select 'workspace_two' as workspace, * from claude
union all
select 'workspace_three' as workspace, * from glm
union all
select 'workspace_four' as workspace, * from grokws
union all
select 'workspace_five' as workspace, * from kimi
union all
select 'pre_workspaces' as workspace, * exclude (spend_is_known)
from account_all_time
where created_at < '2026-02-16';

-- Check: should return 37,671 (matches the full account-wide export)
select count(*) from all_activities;
