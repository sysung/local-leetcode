# 48. Fleet downtime · Hard

How many car-minutes of service did the fleet lose each UTC day?

## Input

### `report_days`

Include every listed day, even if no car was down.

| Column | MySQL definition | Meaning |
|---|---|---|
| `day_date` | `DATE PRIMARY KEY` | UTC date to report. |

**Data from [setup.sql](setup.sql)**

| `day_date` |
| --- |
| 2026-01-01 |
| 2026-01-02 |
| 2026-01-03 |

### `outages`

Outages can appear in any order. Start and end times fall on whole minutes in UTC.

| Column | MySQL definition | Meaning |
|---|---|---|
| `id` | `INT PRIMARY KEY` | Unique outage ID. |
| `car_id` | `INT` | Car that was out of service. |
| `starts` | `DATETIME` | First minute the car was down for this outage. |
| `ends` | `DATETIME` | First minute outside this outage. |

**Data from [setup.sql](setup.sql)**

| `id` | `car_id` | `starts` | `ends` |
| ---: | ---: | --- | --- |
| 1 | 1 | 2025-12-31 23:30:00 | 2026-01-01 02:00:00 |
| 2 | 1 | 2026-01-01 00:15:00 | 2026-01-01 00:30:00 |
| 3 | 1 | 2026-01-01 01:30:00 | 2026-01-01 03:00:00 |
| 4 | 1 | 2026-01-01 23:45:00 | 2026-01-02 00:30:00 |
| 5 | 2 | 2026-01-01 23:00:00 | 2026-01-02 00:00:00 |
| 6 | 1 | 2026-01-02 00:30:00 | 2026-01-02 01:00:00 |

## Rules

- Count a car once per minute from its start up to but excluding its end. Outages can overlap, nest, touch or cross midnight.
- Two cars down for the same minute contribute two car-minutes.
- Include every supplied day, even with no downtime. Sort by date ascending. Avoid generating one row per minute.

## Expected output

| day_date | car_minutes |
|---|---:|
| 2026-01-01 | 255 |
| 2026-01-02 | 60 |
| 2026-01-03 | 0 |

On January 1, car 1 loses 180 minutes after midnight and 15 before the next midnight. Car 2 loses 60 minutes.

**Follow-up** Why can comparing each start with just the immediately preceding end double-count time? Identify the rows that expose this.

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/48_downtime
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)
