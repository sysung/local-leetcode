# 40. Fleet cost per mile · Medium

Which markets spend the most on repairs relative to miles driven? Produce one row per market for the supplied month.

## Input

### `fleet`

Each car belongs to one market.

| Column | MySQL definition | Meaning |
|---|---|---|
| `car_id` | `INT PRIMARY KEY` | Unique car ID. |
| `market` | `VARCHAR(10)` | Market assigned to the car. |

**Data from [setup.sql](setup.sql)**

| `car_id` | `market` |
| ---: | --- |
| 1 | SF |
| 2 | SF |
| 3 | LA |
| 4 | LA |
| 5 | PHX |
| 6 | SEA |

### `trips`

A car can make multiple trips.

| Column | MySQL definition | Meaning |
|---|---|---|
| `trip_id` | `INT PRIMARY KEY` | Unique trip ID. |
| `car_id` | `INT` | Car that made the trip. Matches `fleet.car_id`. |
| `miles` | `INT` | Miles driven on this trip. |

**Data from [setup.sql](setup.sql)**

| `trip_id` | `car_id` | `miles` |
| ---: | ---: | ---: |
| 1 | 1 | 10 |
| 2 | 1 | 10 |
| 3 | 2 | 80 |
| 4 | 3 | 50 |
| 5 | 5 | 0 |

### `repairs`

A car can have multiple repairs.

| Column | MySQL definition | Meaning |
|---|---|---|
| `repair_id` | `INT PRIMARY KEY` | Unique repair ID. |
| `car_id` | `INT` | Car that received the repair. Matches `fleet.car_id`. |
| `cost_usd` | `INT` | Cost of this repair in US dollars. |

**Data from [setup.sql](setup.sql)**

| `repair_id` | `car_id` | `cost_usd` |
| ---: | ---: | ---: |
| 1 | 1 | 15 |
| 2 | 1 | 15 |
| 3 | 4 | 25 |
| 4 | 5 | 10 |

## Rules

Count every fleet car. Include all repair costs, even for parked cars. Missing trips and repairs contribute zero. Divide total market cost by total market miles, round to two decimals, and return NULL for zero miles. Sort by market ascending.

## Expected output

| market | cars | miles | cost_usd | cost_per_mile |
|---|---:|---:|---:|---:|
| LA | 2 | 50 | 25 | 0.50 |
| PHX | 1 | 0 | 10 | NULL |
| SEA | 1 | 0 | 0 | NULL |
| SF | 2 | 100 | 30 | 0.30 |

SF car 1 has two different $15 repairs and two 10-mile trips. Car 2 adds 80 miles without any repairs.

**Follow-up** Explain how a direct join could inflate both totals. Would equal inflation always preserve the market ratio?

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/40_fleet_cost
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)
