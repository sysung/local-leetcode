# 46. Count rolling active riders

Difficulty: Hard

Return seven-calendar-day distinct active riders for every supplied market and reporting date.

## Input

### `markets`

Include every listed market, even if it has no rides.

| Column | MySQL definition | Meaning |
|---|---|---|
| `market_id` | `INT PRIMARY KEY` | Unique market ID. |

**Data from [setup.sql](setup.sql)**

| `market_id` |
| ---: |
| 3 |
| 1 |
| 2 |

### `report_calendar`

These are the requested output dates. They can have gaps.

| Column | MySQL definition | Meaning |
|---|---|---|
| `report_date` | `DATE PRIMARY KEY` | Calendar date to report. |

**Data from [setup.sql](setup.sql)**

| `report_date` |
| --- |
| 2026-01-10 |
| 2026-01-07 |
| 2026-01-08 |

### `ride_activity`

Completed rides can appear in any order, including rides before the first reporting date.

| Column | MySQL definition | Meaning |
|---|---|---|
| `ride_id` | `INT PRIMARY KEY` | Unique ride ID. |
| `market_id` | `INT NOT NULL` | Market where the ride took place. Matches `markets.market_id`. |
| `rider_id` | `INT NOT NULL` | Rider who completed the ride. |
| `activity_date` | `DATE NOT NULL` | Calendar date of the ride. |

**Data from [setup.sql](setup.sql)**

| `ride_id` | `market_id` | `rider_id` | `activity_date` |
| ---: | ---: | ---: | --- |
| 8 | 1 | 13 | 2026-01-08 |
| 1 | 1 | 10 | 2026-01-01 |
| 2 | 1 | 10 | 2026-01-02 |
| 3 | 1 | 11 | 2026-01-01 |
| 4 | 1 | 12 | 2026-01-07 |
| 5 | 1 | 12 | 2026-01-07 |
| 6 | 2 | 10 | 2026-01-01 |
| 7 | 1 | 99 | 2025-12-31 |
| 9 | 1 | 14 | 2026-01-11 |

## Rules

1. For each market-date, count distinct riders active from `report_date - INTERVAL 6 DAY` through `report_date`, inclusive.
2. A rider with multiple rides or activity on multiple days counts once within that market's window. Riders can appear in multiple markets.
3. Include every market-date, returning zero where appropriate. Only supplied dates belong in the output; missing activity dates still occupy calendar time.
4. Return `market_id, report_date, active_riders`, ordered by market and date.

## Expected output

| market_id | report_date | active_riders |
| --- | --- | --- |
| 1 | 2026-01-07 | 3 |
| 1 | 2026-01-08 | 3 |
| 1 | 2026-01-10 | 2 |
| 2 | 2026-01-07 | 1 |
| 2 | 2026-01-08 | 0 |
| 2 | 2026-01-10 | 0 |
| 3 | 2026-01-07 | 0 |
| 3 | 2026-01-08 | 0 |
| 3 | 2026-01-10 | 0 |

Market 1 on January 7 includes riders 10, 11, and 12. On January 8, January 1 expires and rider 13 enters. January 10 includes only riders 12 and 13. Summing daily distinct counts would count rider 10 repeatedly.

## Stretch follow-up

Design an exact approach for years of daily output at large scale. Compare a range join with merging each rider's overlapping seven-day activity intervals.

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/46_rolling_riders
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)
