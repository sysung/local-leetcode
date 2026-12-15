# 44. Sessionize support contacts — Medium

## Objective

Group each rider's contacts into sessions separated by more than 30 minutes of inactivity.

## Input

### `support_contacts`

Contacts can appear in any order. Two contacts for the same rider at the same time both count. All timestamps use the same time zone.

| Column | MySQL definition | Meaning |
|---|---|---|
| `contact_id` | `INT PRIMARY KEY` | Unique contact ID. |
| `rider_id` | `INT NOT NULL` | Rider who contacted support. |
| `contacted_at` | `DATETIME NOT NULL` | Time of the contact. |

**Data from [setup.sql](setup.sql)**

| `contact_id` | `rider_id` | `contacted_at` |
| ---: | ---: | --- |
| 6 | 1 | 2026-01-01 11:30:01 |
| 2 | 1 | 2026-01-01 09:00:00 |
| 8 | 2 | 2026-01-02 00:10:00 |
| 4 | 1 | 2026-01-01 10:00:00 |
| 1 | 1 | 2026-01-01 09:00:00 |
| 7 | 2 | 2026-01-01 23:50:00 |
| 5 | 1 | 2026-01-01 10:30:01 |
| 3 | 1 | 2026-01-01 09:30:00 |
| 9 | 3 | 2026-01-01 12:00:00 |

## Rules

- Process each rider's contacts by timestamp, then contact ID.
- The first contact starts session 1. A subsequent contact starts a new session only if its gap from the previous contact exceeds 30 minutes.
- A gap of exactly 30 minutes stays in the same session. Sessions may cross midnight or last longer than 30 minutes overall.
- Return one row per session with the columns below, ordered by rider ID and session number.

## Expected output

| rider_id | session_number | session_start | session_end | contact_count |
|---|---|---|---|---|
| 1 | 1 | 2026-01-01 09:00:00 | 2026-01-01 10:00:00 | 4 |
| 1 | 2 | 2026-01-01 10:30:01 | 2026-01-01 10:30:01 | 1 |
| 1 | 3 | 2026-01-01 11:30:01 | 2026-01-01 11:30:01 | 1 |
| 2 | 1 | 2026-01-01 23:50:00 | 2026-01-02 00:10:00 | 2 |
| 3 | 1 | 2026-01-01 12:00:00 | 2026-01-01 12:00:00 | 1 |

Rider 1's first four contacts form a chain of gaps no longer than 30 minutes, including two simultaneous contacts. The next gap exceeds the limit by one second. Rider 2's session spans midnight without a split.

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/44_support_sessions
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)

## Stretch follow-up

How can a late contact merge two previously separate sessions? Discuss stable identifiers and recomputing only the affected rider's history.
