# 47. Measure second-ride conversion

Difficulty: Hard

Measure each daily acquisition cohort's conversion to a second ride within 14 days, using only riders whose full conversion window is observable.

## Input

### `completed_rides`

The rows contain each rider’s complete history, including rides after the cutoff. Rides can appear in any order. All timestamps use UTC.

| Column | MySQL definition | Meaning |
|---|---|---|
| `ride_id` | `INT PRIMARY KEY` | Unique ride ID. |
| `rider_id` | `INT NOT NULL` | Rider who completed the ride. |
| `completed_at` | `DATETIME NOT NULL` | Time the ride ended. |

**Data from [setup.sql](setup.sql)**

| `ride_id` | `rider_id` | `completed_at` |
| ---: | ---: | --- |
| 2 | 10 | 2026-01-15 09:00:00 |
| 1 | 10 | 2026-01-01 09:00:00 |
| 4 | 11 | 2026-01-01 10:00:00 |
| 3 | 11 | 2026-01-01 10:00:00 |
| 5 | 12 | 2026-01-01 11:00:00 |
| 6 | 12 | 2026-01-15 11:00:01 |
| 7 | 13 | 2026-01-02 08:00:00 |
| 8 | 13 | 2026-01-21 08:00:00 |
| 9 | 14 | 2026-01-10 08:00:00 |
| 10 | 14 | 2026-01-11 08:00:00 |
| 11 | 15 | 2026-01-06 12:00:00 |
| 12 | 15 | 2026-01-20 12:00:00 |
| 13 | 16 | 2026-01-06 12:00:01 |
| 14 | 16 | 2026-01-07 12:00:01 |

### `observation_settings`

This table contains exactly one row.

| Column | MySQL definition | Meaning |
|---|---|---|
| `cutoff_at` | `DATETIME NOT NULL` | Latest UTC timestamp included in the observation period. |

**Data from [setup.sql](setup.sql)**

| `cutoff_at` |
| --- |
| 2026-01-20 12:00:00 |

## Rules

1. Ignore rides after the cutoff. Order each rider's remaining rides by `completed_at`, then ride ID. Separate ride IDs at the same timestamp represent separate rides.
2. The first ride defines the cohort date and the start of that rider's conversion window.
3. Include a rider only when `first_ride_at + INTERVAL 14 DAY <= cutoff_at`. This eligibility applies per rider, even within the same cohort date.
4. A rider converts if their second ride is at or before that deadline. Equality counts. A same-time second ride also counts.
5. Omit cohorts without eligible riders. Return `cohort_date, eligible_riders, converted_riders, conversion_rate`, ordered by date. Round the fraction to four decimal places.

## Expected output

| cohort_date | eligible_riders | converted_riders | conversion_rate |
| --- | --- | --- | --- |
| 2026-01-01 | 3 | 2 | 0.6667 |
| 2026-01-02 | 1 | 0 | 0.0000 |
| 2026-01-06 | 1 | 1 | 1.0000 |

Rider 10 converts exactly at the deadline; rider 11 converts at the first ride's timestamp. Rider 12's second ride is one second late. Rider 14 is immature. Rider 15's full window ends exactly at the cutoff; rider 16 starts one second later on the same date and is excluded.

## Stretch follow-up

How would late-arriving rides change cohort assignment and previously published conversion metrics? Propose a restatement policy.

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/47_rider_cohorts
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)
