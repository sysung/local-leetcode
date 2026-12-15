# Waymo SQL research and question selection

These are [original MySQL exercises](../sql/README.md). I found no reliable public account establishing the exact SQL questions for this Senior Data Engineer opening. The [existing recruiter-based guide](waymo_interview_prep.md) describes a general coding screen. Use SQL as additional preparation.

## What the sources support

- [Waymo’s Senior Data Engineer listing](https://careers.withwaymo.com/jobs/senior-data-engineer-mountain-view-california-united-states) describes commercialization reporting, SQL, warehouse design, pipelines and data quality. The page displays 4266. The [supplied tracking link](https://careers.withwaymo.com/jobs/senior-data-engineer-mountain-view-california-united-states?gh_jid=7438328&gh_src=e2a2625d1us) did not resolve during research, so the ID match is unconfirmed.
- A [self-identified Waymo recruiter discussing a BI role](https://www.reddit.com/r/SQL/comments/1sy4nr5/senior_bia_waymo_looking_for_a_lead_who_thinks/) highlights how joining trips and repairs can inflate metrics, exclude idle vehicles or distort fleet rates. Exercise 40 adapts those issues. The author's identity is unverified.
- A [June 2026 data science account](https://www.screna.ai/experience/5e18e430-5fca-4721-8816-4b97948bd657) describes progressively harder ride queries, including finding users with no rides during a week. A [data analyst account](https://www.glassdoor.com/Interview/5-SQL-questions-all-on-the-same-problem-dataset-but-built-off-each-other-Business-case-and-how-you-would-query-and-analyze-QTN_5374878.htm) also reports several questions on one dataset. These related-role anecdotes informed the fleet mock and calendar coverage in 46.

## How the ten were selected

Two independent proposals converged on temporal joins, state changes, session boundaries, payments, cohorts and downtime. Both runners finished. The independent judge preferred A for financial and warehouse checks. I also chose A, keeping its source-to-warehouse audit as the capstone.

| Assessment out of five | Role fit | Breadth | Difficulty | Edge cases | MySQL feasibility |
|---|---:|---:|---:|---:|---:|
| Judge A | 5 | 5 | 4 | 5 | 4 |
| Judge B | 5 | 4 | 5 | 4 | 3 |
| My assessment A | 5 | 5 | 4 | 5 | 4 |
| My assessment B | 5 | 4 | 5 | 4 | 4 |

B contributed rolling distinct riders in place of a moving average, net route ranking in place of cancellation ranking, and a precise second-ride deadline for cohorts. The fleet question replaced campaign attribution because it has stronger direct support from a related role. A second correction-history puzzle would repeat the versioning work in 41 and 49.

All eleven reference queries, including the warm-up, ran in MySQL 8.4 through Docker and matched the example tables. Exercise 45 initially failed when MySQL reopened a temporary table. Grouping reversals with the payment they cancel fixed it. These runs cover the supplied examples only.
