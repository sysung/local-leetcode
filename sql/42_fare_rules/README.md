# 42. Match effective fare rules — Medium

## Objective

Attach a fare rule to every ride and flag missing or ambiguous matches instead of silently selecting an arbitrary rule.

## Input

### `rides`

Each row represents one ride. Rows can appear in any order.

| Column | MySQL definition | Meaning |
|---|---|---|
| `ride_id` | `INT PRIMARY KEY` | Unique ride ID. |
| `market` | `VARCHAR(20) NOT NULL` | Market where the ride started. |
| `started_at` | `DATETIME NOT NULL` | Time the ride began. |

**Data from [setup.sql](setup.sql)**

| `ride_id` | `market` | `started_at` |
| ---: | --- | --- |
| 205 | Denver | 2026-02-10 08:00:00 |
| 202 | Austin | 2026-02-01 00:00:00 |
| 204 | Phoenix | 2026-02-10 08:00:00 |
| 201 | Austin | 2026-01-31 23:59:59 |
| 206 | Austin | 2025-12-31 23:59:59 |
| 203 | Phoenix | 2026-01-10 08:00:00 |

### `fare_rules`

Each row gives a price for a market and time interval. Rules can overlap even when prices are identical. Rows can appear in any order.

| Column | MySQL definition | Meaning |
|---|---|---|
| `rule_id` | `INT PRIMARY KEY` | Unique fare rule ID. |
| `market` | `VARCHAR(20) NOT NULL` | Market covered by the rule. |
| `valid_from` | `DATETIME NOT NULL` | First instant the rule applies. |
| `valid_to` | `DATETIME` | First instant the rule stops applying. `NULL` means no end date. |
| `base_fare` | `DECIMAL(8,2) NOT NULL` | Base price for a ride covered by this rule. |

**Data from [setup.sql](setup.sql)**

| `rule_id` | `market` | `valid_from` | `valid_to` | `base_fare` |
| ---: | --- | --- | --- | ---: |
| 1 | Austin | 2026-01-01 00:00:00 | 2026-02-01 00:00:00 | 5.00 |
| 2 | Austin | 2026-02-01 00:00:00 | `NULL` | 6.00 |
| 3 | Phoenix | 2026-01-01 00:00:00 | 2026-03-01 00:00:00 | 4.00 |
| 4 | Phoenix | 2026-02-01 00:00:00 | `NULL` | 4.00 |

## Rules

- Match the same market and the half-open interval `[valid_from, valid_to)`.
- Return every ride once, ordered by ride ID.
- Include `match_count` and `match_status`: `MISSING` for zero matches, `OK` for one, and `OVERLAP` for more than one.
- Return the matching `rule_id` and `base_fare` only for `OK`; otherwise return NULL for both. Error statuses are output rows, not SQL exceptions.

## Expected output

| ride_id | match_count | match_status | rule_id | base_fare |
|---|---|---|---|---|
| 201 | 1 | OK | 1 | 5.00 |
| 202 | 1 | OK | 2 | 6.00 |
| 203 | 1 | OK | 3 | 4.00 |
| 204 | 2 | OVERLAP | NULL | NULL |
| 205 | 0 | MISSING | NULL | NULL |
| 206 | 0 | MISSING | NULL | NULL |

Ride 202 falls exactly on the rule change and matches only the new rule. Ride 204 matches two rules even though their prices agree. Ride 205 lacks a market rule, while ride 206 predates its market's first rule.

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/42_fare_rules
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)

## Stretch follow-up

How would you prevent overlapping versions during concurrent ingestion? Explain which constraints and transactional checks you would need.
