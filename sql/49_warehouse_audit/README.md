# 49. Audit the trip warehouse · Hard

The noon warehouse load finished successfully. Find every trip whose stored fare or presence disagrees with the source as of 2026-01-01 12:00:00 UTC.

## Input

### `changes`

Source events can arrive in any order. A trip can have multiple revisions.

| Column | MySQL definition | Meaning |
|---|---|---|
| `event_id` | `INT PRIMARY KEY` | Unique source event ID. |
| `trip_id` | `INT` | Trip affected by the change. |
| `revision` | `INT` | Version of the trip record. |
| `arrived_at` | `DATETIME` | Time the event arrived in UTC. |
| `action_code` | `CHAR(1)` | `U` inserts or replaces a fare. `D` removes a trip. |
| `cents` | `INT` | Fare in cents. `NULL` on an update means the fare is unknown. |

**Data from [setup.sql](setup.sql)**

| `event_id` | `trip_id` | `revision` | `arrived_at` | `action_code` | `cents` |
| ---: | ---: | ---: | --- | --- | ---: |
| 1 | 10 | 1 | 2026-01-01 08:00:00 | U | 100 |
| 2 | 10 | 2 | 2026-01-01 09:00:00 | U | 120 |
| 3 | 10 | 1 | 2026-01-01 11:00:00 | U | 100 |
| 4 | 11 | 1 | 2026-01-01 09:00:00 | U | `NULL` |
| 5 | 12 | 1 | 2026-01-01 09:00:00 | U | 50 |
| 6 | 12 | 2 | 2026-01-01 12:00:00 | D | `NULL` |
| 7 | 13 | 1 | 2026-01-01 11:00:00 | U | `NULL` |
| 8 | 14 | 1 | 2026-01-01 10:00:00 | U | `NULL` |
| 9 | 14 | 2 | 2026-01-01 12:01:00 | U | 99 |
| 10 | 15 | 1 | 2026-01-01 09:00:00 | U | 10 |
| 11 | 15 | 1 | 2026-01-01 09:00:00 | U | 20 |

### `facts`

The noon warehouse snapshot contains at most one row per trip. A row with an unknown fare still represents a trip.

| Column | MySQL definition | Meaning |
|---|---|---|
| `trip_id` | `INT PRIMARY KEY` | Unique trip ID in the snapshot. Matches `changes.trip_id` when a source event exists. |
| `cents` | `INT` | Stored fare in cents. `NULL` means unknown, while `0` means a known zero fare. |

**Data from [setup.sql](setup.sql)**

| `trip_id` | `cents` |
| ---: | ---: |
| 10 | 100 |
| 12 | 50 |
| 13 | 0 |
| 14 | `NULL` |
| 15 | 20 |
| 16 | `NULL` |

## Rules

1. Include events arriving at or before noon. For each trip, prefer the highest revision, then latest arrival, then highest event ID.
2. A winning U inserts or replaces the fare. A winning D removes the trip.
3. Report source-only trips as `missing`, warehouse-only trips as `extra`, and different fares as `mismatch`. Two unknown fares agree. Zero differs from unknown.
4. Omit matches. Show NULL for absent values and order by ascending trip ID.

## Expected output

| trip_id | issue | expected_cents | actual_cents |
|---:|---|---:|---:|
| 10 | mismatch | 120 | 100 |
| 11 | missing | NULL | NULL |
| 12 | extra | NULL | 50 |
| 13 | mismatch | NULL | 0 |
| 16 | extra | NULL | NULL |

Trip 10 receives an older revision late. Trip 12 is deleted exactly at noon. Trip 14 agrees because its correction arrives after noon.

**Follow-up** A correction arrives tomorrow for a trip from last month. Which keys and partitions would you reprocess? How would you catch warehouse-only rows?

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/49_warehouse_audit
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)
