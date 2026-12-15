# 41. Materialize ride state — Medium

## Objective

Return the live state of each ride as known at `2026-01-02 12:00:00` from an unordered change log.

## Input

### `ride_changes`

Each row records a full replacement or deletion. Changes can arrive out of version order, and the same change can appear under multiple ingestion IDs.

| Column | MySQL definition | Meaning |
|---|---|---|
| `ingestion_id` | `INT PRIMARY KEY` | Unique ID for this arrival. |
| `ride_id` | `INT NOT NULL` | Ride affected by the change. |
| `version` | `INT NOT NULL` | Version of the ride record. |
| `operation` | `VARCHAR(6) NOT NULL` | `UPSERT` replaces the ride state. `DELETE` removes it. |
| `ride_status` | `VARCHAR(20)` | Full status after an upsert, or `NULL` for a deletion. |
| `ingested_at` | `DATETIME NOT NULL` | Time the change arrived. |

**Data from [setup.sql](setup.sql)**

| `ingestion_id` | `ride_id` | `version` | `operation` | `ride_status` | `ingested_at` |
| ---: | ---: | ---: | --- | --- | --- |
| 8 | 102 | 2 | DELETE | `NULL` | 2026-01-02 09:00:00 |
| 1 | 101 | 1 | UPSERT | requested | 2026-01-01 09:00:00 |
| 5 | 101 | 2 | UPSERT | completed | 2026-01-02 08:00:00 |
| 2 | 102 | 1 | UPSERT | requested | 2026-01-01 10:00:00 |
| 9 | 102 | 2 | UPSERT | completed | 2026-01-02 10:00:00 |
| 10 | 103 | 1 | UPSERT | requested | 2026-01-02 10:00:00 |
| 11 | 103 | 1 | UPSERT | cancelled | 2026-01-02 12:00:00 |
| 12 | 101 | 3 | DELETE | `NULL` | 2026-01-02 12:00:01 |
| 13 | 104 | 1 | UPSERT | requested | 2026-01-03 00:00:00 |
| 14 | 102 | 2 | DELETE | `NULL` | 2026-01-02 11:00:00 |
| 15 | 101 | 1 | UPSERT | requested | 2026-01-02 11:30:00 |

## Rules

- Include changes ingested at or before the cutoff.
- For each ride, highest version wins. At equal versions, `DELETE` wins over `UPSERT`; then greatest ingestion ID wins.
- Omit rides whose winning change is a delete. Do not discard deletes before selecting winners.
- Return `ride_id`, `version`, and `ride_status`, ordered by ride ID.

## Expected output

| ride_id | version | ride_status |
|---|---|---|
| 101 | 2 | completed |
| 103 | 1 | cancelled |

Ride 101's deletion arrived after the cutoff, and its late version 1 cannot replace version 2. Ride 102's version 2 deletes beat its version 2 upsert. Ride 103's larger ingestion ID wins at the exact cutoff. Ride 104 was not yet known.

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/41_ride_state
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)

## Stretch follow-up

How would the contract and query change for patch records that omit unchanged fields? Discuss an index and the cost of rebuilding state for every cutoff.
