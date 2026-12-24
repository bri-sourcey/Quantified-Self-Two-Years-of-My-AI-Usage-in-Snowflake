# Quantified Self: Two Years of My AI Usage in Snowflake

My SQL experience was mostly SQL Server (T-SQL), and I wanted a fun, real-world way to learn Snowflake quickly. So I made myself the dataset: a quantified-self look at how I use AI, mostly for creative writing, brainstorming, storyboarding, and fleshing out ideas like this one. 

Lovingly built from two years of my own OpenRouter request logs.
**[View the interactive Tableau dashboard](https://public.tableau.com/app/profile/brianna.savoy/viz/TwoYearsofMyAIUsage/Dashboard)**: I spend the most on AI on evenings and weekends.

[![Dashboard showing AI spend by hour, weekday, month and top model](dashboard.png)](https://public.tableau.com/app/profile/brianna.savoy/viz/TwoYearsofMyAIUsage/Dashboard)

| | |
| --- | --- |
| **Data** | My OpenRouter request logs, November 2024 – December 2026 |
| **Size** | 37,671 requests across 6 exports |
| **Tools** | Snowflake (Snowsight) for all analysis in SQL, Tableau Public for the dashboard |
| **Raw data** | Not included. It contains personal information. |

## Repository

| File | What it does |
| --- | --- |
| [`01_combine_tables.sql`](01_combine_tables.sql) | Stacks the six exports into one table |
| [`02_spend_by_month.sql`](02_spend_by_month.sql) | Monthly spend, running total and month-over-month change (Questions 1 and 3) |
| [`03_weekday_and_hour.sql`](03_weekday_and_hour.sql) | Spend by day of week and by hour (Question 2) |
| [`04_top_model_by_month.sql`](04_top_model_by_month.sql) | Top model in each month (Question 4) |
| [`05_data_checks.sql`](05_data_checks.sql) | Row counts, overlap, time zone and failed-request checks |

## How I built the dataset

OpenRouter only added workspaces in early 2026, so my history was split across five workspace exports plus one account-wide export that holds everything from before workspaces existed.

I loaded each CSV into its own Snowflake table and stacked them with `UNION ALL`, tagging every row with its source. The account-wide export overlapped the workspace exports from Feb 16, 2026 on, so I kept only its earlier rows to avoid double counting. It also had one extra column (`SPEND_IS_KNOWN`) that I excluded so the tables lined up.

The final table has **37,671 rows**, matching the full account export.

---

## 1. How much did I spend each month?

**Query:** [`02_spend_by_month.sql`](02_spend_by_month.sql)

Across the full two years I averaged about $120 a month. My heaviest month was **May 2026 at $463**, nearly 4× an average month. Usage almost stopped in August–September 2025 (fewer than 110 requests a month), then built back up. Cost per request started around 5–6 cents, peaked at about 11 cents in April–May 2026, and was back to about 6 cents by November.

<details>
<summary>Full results (26 months)</summary>

| Month | Requests | Spend ($) | Running total ($) | MoM change ($) | MoM % |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2024-11 | 1,470 | 88.70 | 88.70 |  |  |
| 2024-12 | 2,537 | 133.79 | 222.49 | 45.09 | 50.8 |
| 2025-01 | 1,354 | 71.56 | 294.05 | -62.23 | -46.5 |
| 2025-02 | 1,088 | 50.80 | 344.84 | -20.77 | -29.0 |
| 2025-03 | 1,319 | 93.07 | 437.91 | 42.27 | 83.2 |
| 2025-04 | 2,457 | 187.29 | 625.20 | 94.23 | 101.2 |
| 2025-05 | 1,995 | 165.04 | 790.25 | -22.25 | -11.9 |
| 2025-06 | 2,043 | 166.07 | 956.31 | 1.02 | 0.6 |
| 2025-07 | 1,107 | 78.98 | 1,035.29 | -87.09 | -52.4 |
| 2025-08 | 107 | 5.72 | 1,041.01 | -73.26 | -92.8 |
| 2025-09 | 22 | 1.33 | 1,042.34 | -4.39 | -76.8 |
| 2025-10 | 520 | 36.54 | 1,078.89 | 35.22 | 2650.6 |
| 2025-11 | 1,052 | 78.06 | 1,156.94 | 41.51 | 113.6 |
| 2025-12 | 966 | 76.18 | 1,233.13 | -1.87 | -2.4 |
| 2026-01 | 553 | 47.00 | 1,280.13 | -29.18 | -38.3 |
| 2026-02 | 806 | 74.45 | 1,354.58 | 27.45 | 58.4 |
| 2026-03 | 1,356 | 137.03 | 1,491.61 | 62.58 | 84.1 |
| 2026-04 | 1,609 | 177.72 | 1,669.33 | 40.69 | 29.7 |
| 2026-05 | 4,116 | 462.98 | 2,132.31 | 285.26 | 160.5 |
| 2026-06 | 1,094 | 111.81 | 2,244.12 | -351.17 | -75.8 |
| 2026-07 | 1,131 | 35.61 | 2,279.74 | -76.20 | -68.1 |
| 2026-08 | 940 | 82.13 | 2,361.87 | 46.52 | 130.6 |
| 2026-09 | 2,601 | 219.04 | 2,580.91 | 136.91 | 166.7 |
| 2026-10 | 3,196 | 257.59 | 2,838.50 | 38.55 | 17.6 |
| 2026-11 | 1,917 | 119.68 | 2,958.17 | -137.91 | -53.5 |
| 2026-12 | 315 | 36.51 | 2,994.68 | -83.17 | -69.5 |

</details>

## 2. When do I use it most?

**Query:** [`03_weekday_and_hour.sql`](03_weekday_and_hour.sql)

**Weekends are my most active days.** Saturday and Sunday account for 46% of spend, and Sunday alone is 27%. In May 2026, the busiest stretch was Memorial Day weekend. 

| Day | Requests | Spend ($) |
| --- | ---: | ---: |
| Sunday | 9,621 | 804.18 |
| Monday | 4,934 | 391.10 |
| Tuesday | 5,231 | 405.46 |
| Wednesday | 3,731 | 305.99 |
| Thursday | 3,664 | 261.55 |
| Friday | 3,521 | 260.36 |
| Saturday | 6,969 | 566.03 |

**Evenings win.** I guessed I'd be most active mid-afternoon, but 5 p.m. to midnight is 58% of spend, peaking at 8–10 p.m. Afternoons are a steady plateau, and 2–7 a.m. is the quietest stretch of the day.

<details>
<summary>Full results by hour (Pacific)</summary>

| Hour (PT) | Requests | Spend ($) |
| ---: | ---: | ---: |
| 0 | 1,423 | 121.62 |
| 1 | 850 | 66.32 |
| 2 | 641 | 48.38 |
| 3 | 639 | 42.27 |
| 4 | 634 | 39.92 |
| 5 | 613 | 42.28 |
| 6 | 651 | 45.57 |
| 7 | 762 | 45.91 |
| 8 | 1,018 | 61.59 |
| 9 | 1,096 | 78.67 |
| 10 | 1,093 | 93.87 |
| 11 | 1,195 | 95.01 |
| 12 | 1,175 | 92.65 |
| 13 | 1,138 | 89.11 |
| 14 | 1,216 | 101.37 |
| 15 | 1,110 | 104.25 |
| 16 | 1,313 | 101.19 |
| 17 | 2,251 | 162.94 |
| 18 | 2,826 | 223.84 |
| 19 | 3,240 | 268.16 |
| 20 | 3,725 | 306.82 |
| 21 | 3,726 | 303.23 |
| 22 | 3,145 | 261.50 |
| 23 | 2,191 | 198.20 |

</details>

## 3. How has my spending changed over time?

**Query:** [`02_spend_by_month.sql`](02_spend_by_month.sql) (running total and month-over-month columns)

My running total crossed $1,000 in July 2025 and $2,000 in May 2026. Spend in 2026 ran about 74% higher than in 2025, which lines up with starting a new job (context, not something the data shows on its own).

One caution: October 2025 shows **+2,650%** month over month, but only because September was nearly zero. Percent change off a tiny base is misleading, so for months like that I read the dollar change.

The full running total and month-over-month results are in the Question 1 table.

## 4. Which model did I spend the most on each month?

**Query:** [`04_top_model_by_month.sql`](04_top_model_by_month.sql)

My top model changed five times, counting a one-month detour to Grok 4.5 and back:

| Period | Top model by spend |
| --- | --- |
| Nov 2024 – Feb 2025 | Claude 3.5 Sonnet |
| Mar 2025 – Aug 2025 | Claude 3.7 Sonnet |
| Sep 2025 – Jun 2026 | Claude Sonnet 4.5 |
| Jul 2026 | Grok 4.5 |
| Aug 2026 – Oct 2026 | Claude Sonnet 4.5 |
| Nov 2026 – present | Gemini 4 Argon |

Gemini 4 Argon launched in mid-October 2026 and made up about 92% of November's spend. It's also cheaper per request (about 7 cents vs. about 10 for Claude Sonnet 4.5). It's the first time I've moved away from Claude for more than a month.

Grok 4.5 led July 2026 with only $10 of about $36. July also had my lowest cost per request, at about 3 cents.


<details>
  
<summary>Full results (26 months)</summary>

| Month | Top model | Requests | Spend ($) |
| --- | --- | ---: | ---: |
| 2024-11 | `anthropic/claude-3.5-sonnet` | 1,202 | 78.10 |
| 2024-12 | `anthropic/claude-3.5-sonnet` | 2,530 | 133.74 |
| 2025-01 | `anthropic/claude-3.5-sonnet` | 1,295 | 68.60 |
| 2025-02 | `anthropic/claude-3.5-sonnet` | 835 | 39.53 |
| 2025-03 | `anthropic/claude-3-7-sonnet-20250219` | 1,316 | 93.07 |
| 2025-04 | `anthropic/claude-3-7-sonnet-20250219` | 2,429 | 187.15 |
| 2025-05 | `anthropic/claude-3-7-sonnet-20250219` | 1,979 | 164.92 |
| 2025-06 | `anthropic/claude-3-7-sonnet-20250219` | 2,035 | 165.81 |
| 2025-07 | `anthropic/claude-3-7-sonnet-20250219` | 1,107 | 78.98 |
| 2025-08 | `anthropic/claude-3-7-sonnet-20250219` | 107 | 5.72 |
| 2025-09 | `anthropic/claude-4.5-sonnet-20250929` | 22 | 1.33 |
| 2025-10 | `anthropic/claude-4.5-sonnet-20250929` | 520 | 36.54 |
| 2025-11 | `anthropic/claude-4.5-sonnet-20250929` | 941 | 75.21 |
| 2025-12 | `anthropic/claude-4.5-sonnet-20250929` | 966 | 76.18 |
| 2026-01 | `anthropic/claude-4.5-sonnet-20250929` | 543 | 46.75 |
| 2026-02 | `anthropic/claude-4.5-sonnet-20250929` | 792 | 73.96 |
| 2026-03 | `anthropic/claude-4.5-sonnet-20250929` | 1,345 | 136.86 |
| 2026-04 | `anthropic/claude-4.5-sonnet-20250929` | 1,609 | 177.72 |
| 2026-05 | `anthropic/claude-4.5-sonnet-20250929` | 4,116 | 462.98 |
| 2026-06 | `anthropic/claude-4.5-sonnet-20250929` | 1,094 | 111.81 |
| 2026-07 | `x-ai/grok-4.5-20260708` | 427 | 10.17 |
| 2026-08 | `anthropic/claude-4.5-sonnet-20250929` | 892 | 80.96 |
| 2026-09 | `anthropic/claude-4.5-sonnet-20250929` | 2,494 | 216.54 |
| 2026-10 | `anthropic/claude-4.5-sonnet-20250929` | 1,743 | 162.80 |
| 2026-11 | `google/gemini-4-argon-20261013` | 1,803 | 110.04 |
| 2026-12 | `google/gemini-4-argon-20261013` | 315 | 36.51 |

I switched to each later model within about a month of its release.

</details>



---

## Data issues I found and fixed

Queries: [`05_data_checks.sql`](05_data_checks.sql)

- **Missing history.** The workspace exports only went back to February 2026, even though my usage started in November 2024. Re-exporting with a longer date range didn't help. I traced it to workspaces being new and pulled the older history from an account-wide export, keeping only its pre-Feb 16 rows to avoid double counting.
- **Column mismatch.** The account export had one extra column (`SPEND_IS_KNOWN`), which broke the `UNION ALL` until I excluded it with `SELECT * EXCLUDE`.
- **Time zones.** Timestamps were stored in UTC, so I converted everything to Pacific time before grouping by hour, day or month. Without it, 554 requests land in the wrong month.
- **Failed requests.** 592 requests (1.6%) returned no output and cost nothing. I left them in the request counts; they don't affect spend.
- **Row-count checks.** After every load and rebuild I checked that row counts and totals matched the source files.

## SQL concepts used

- Common table expressions (CTEs)
- Window functions: `SUM() OVER`, `LAG`, `ROW_NUMBER`
- `QUALIFY` to filter on a window function
- `UNION ALL` with `SELECT * EXCLUDE`
- Time zone conversion with `CONVERT_TIMEZONE`
- Date functions: `DATE_TRUNC`, `DAYNAME`, `DAYOFWEEK`, `HOUR`
- `NULLIF` to avoid dividing by zero
