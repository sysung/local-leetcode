# 43. Rank route revenue — Medium

## Objective

Find the routes occupying the top three revenue positions in each market, retaining every tie.

## Input

### `route_ledger`

Entries can appear in any order. A route is the directed pair `(origin, destination)` within a market. Group unknown destinations together for each market and origin.

| Column | MySQL definition | Meaning |
|---|---|---|
| `entry_id` | `INT PRIMARY KEY` | Unique ledger entry ID. |
| `market` | `VARCHAR(20) NOT NULL` | Market for this route. |
| `origin` | `VARCHAR(20) NOT NULL` | Starting location. |
| `destination` | `VARCHAR(20)` | Ending location, or `NULL` if unknown. |
| `amount` | `DECIMAL(10,2) NOT NULL` | Positive for a charge and negative for a refund. |

**Data from [setup.sql](setup.sql)**

| `entry_id` | `market` | `origin` | `destination` | `amount` |
| ---: | --- | --- | --- | ---: |
| 1 | Austin | Airport | Downtown | 120.00 |
| 2 | Austin | Airport | Downtown | -20.00 |
| 3 | Austin | Downtown | Airport | 90.00 |
| 4 | Austin | Station | `NULL` | 40.00 |
| 5 | Austin | Station | `NULL` | 50.00 |
| 6 | Austin | Mall | Station | 80.00 |
| 7 | Austin | Park | Airport | -5.00 |
| 8 | Phoenix | Airport | Downtown | 10.00 |
| 9 | Phoenix | Downtown | Airport | -10.00 |
| 10 | Denver | A | B | 50.00 |
| 11 | Denver | B | C | 40.00 |
| 12 | Denver | C | D | 30.00 |
| 13 | Denver | D | E | 30.00 |
| 14 | Denver | E | F | 20.00 |

## Rules

- Sum all ledger amounts per route; retain zero and negative totals.
- Use competition ranking: equal totals share a rank, and later ranks skip positions. Totals `100, 90, 90, 80` rank `1, 2, 2, 4`.
- Return ranks at most 3. A tie at rank 3 can produce more than three rows.
- Return the columns below, ordered by market, rank, origin, and destination ascending. MySQL's default NULL-first ascending order applies. Output tie-breakers must not change revenue ranks.

## Expected output

| market | origin | destination | net_revenue | revenue_rank |
|---|---|---|---|---|
| Austin | Airport | Downtown | 100.00 | 1 |
| Austin | Downtown | Airport | 90.00 | 2 |
| Austin | Station | NULL | 90.00 | 2 |
| Denver | A | B | 50.00 | 1 |
| Denver | B | C | 40.00 | 2 |
| Denver | C | D | 30.00 | 3 |
| Denver | D | E | 30.00 | 3 |
| Phoenix | Airport | Downtown | 10.00 | 1 |
| Phoenix | Downtown | Airport | -10.00 | 2 |

Austin's refund reduces its leading route to 100. The two 90 routes push the 80 route to fourth place. Denver retains both third-place routes. Phoenix retains its negative route because it has only two routes.

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/43_route_rankings
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)

## Stretch follow-up

Change the requirement to the three highest distinct revenue totals. Explain how the output changes and which ranking function fits.
