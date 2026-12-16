# 40. Fleet cost per mile · Medium

Write a SQL query to calculate the **repair cost per mile** for each market. The input covers one month.

## Input

See [setup.sql](setup.sql) for the sample rows.

### `fleet`

Each car belongs to one market.

| Column | MySQL definition | Meaning |
|---|---|---|
| `car_id` | `INT PRIMARY KEY` | Unique car ID. |
| `market` | `VARCHAR(10)` | Market assigned to the car. |

### `trips`

A car can make multiple trips.

| Column | MySQL definition | Meaning |
|---|---|---|
| `trip_id` | `INT PRIMARY KEY` | Unique trip ID. |
| `car_id` | `INT` | Car that made the trip. Matches `fleet.car_id`. |
| `miles` | `INT` | Miles driven on this trip. |

### `repairs`

A car can have multiple repairs.

| Column | MySQL definition | Meaning |
|---|---|---|
| `repair_id` | `INT PRIMARY KEY` | Unique repair ID. |
| `car_id` | `INT` | Car that received the repair. Matches `fleet.car_id`. |
| `cost_usd` | `INT` | Cost of this repair in US dollars. |

## Rules

Return **one row per market** in `fleet`, sorted by `market` in ascending order.

- **`cars`** — Count each car once, even if it had no trips or repairs.
- **`miles`** — Add up the miles from all trips in the market. Cars with no trips contribute 0 miles.
- **`cost_usd`** — Add up all repair costs, including repairs on cars that never drove. Cars with no repairs contribute $0.
- **`cost_per_mile`** — Divide the market’s total `cost_usd` by its total `miles` and round to two decimal places. If the market drove 0 miles, return `NULL`.

## Expected output

| market | cars | miles | cost_usd | cost_per_mile |
|---|---:|---:|---:|---:|
| LA | 2 | 50 | 25 | 0.50 |
| PHX | 1 | 0 | 10 | NULL |
| SEA | 1 | 0 | 0 | NULL |
| SF | 2 | 100 | 30 | 0.30 |

### Explanation

- **SF** — Car 1 made two 10-mile trips and had two separate $15 repairs. Car 2 drove 80 miles and had no repairs. Together they drove 100 miles, so the cost per mile is `30 / 100 = 0.30`.
- **LA** — Car 3 drove 50 miles. Car 4 stayed parked but needed a $25 repair. Both cars count, so the cost per mile is `25 / 50 = 0.50`.
- **PHX and SEA** — PHX recorded a trip of 0 miles. SEA recorded no trips. Both markets report `NULL` for `cost_per_mile`.

## Follow-up

If you join `trips` and `repairs` directly on `car_id`, how many rows do you get for car 1? What happens to SF’s cost per mile if you count car 1’s trips and repairs twice but count car 2’s trip once?

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/40_fleet_cost
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)
