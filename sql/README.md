# MySQL practice for Waymo data engineering

Jump to [Run with Docker](#run-with-docker) to run a SQL file from your terminal.

Start with **40** for a realistic metrics question. For a harder mock, try **49** without running SQL for the first 25 minutes. Before you execute it, explain which trips should appear and why. Then use Docker to check your prediction.

| Exercise | Level | Decision to get right | Input tables |
|---|---|---|---|
| [39. Yearly transactions by customer](39_yearly_transactions/README.md) | Warm-up | How do you show zero counts for missing years and customers with no transactions? | [`customers`](39_yearly_transactions/README.md#customers), [`transactions`](39_yearly_transactions/README.md#transactions) |
| [40. Fleet cost per mile](40_fleet_cost/README.md) | Medium | How do parked cars affect the market rate? | [`fleet`](40_fleet_cost/README.md#fleet), [`trips`](40_fleet_cost/README.md#trips), [`repairs`](40_fleet_cost/README.md#repairs) |
| [41. Ride state](41_ride_state/README.md) | Medium | Which update wins when versions tie? | [`ride_changes`](41_ride_state/README.md#ride_changes) |
| [42. Fare rules](42_fare_rules/README.md) | Medium | Can a ride have zero or two valid prices? | [`rides`](42_fare_rules/README.md#rides), [`fare_rules`](42_fare_rules/README.md#fare_rules) |
| [43. Route rankings](43_route_rankings/README.md) | Medium | Who qualifies after a tie for second? | [`route_ledger`](43_route_rankings/README.md#route_ledger) |
| [44. Support sessions](44_support_sessions/README.md) | Medium | Does a contact at the timeout start a session? | [`support_contacts`](44_support_sessions/README.md#support_contacts) |
| [45. Payment reconciliation](45_payment_reconciliation/README.md) | Hard | How much does a reversal cancel after a correction? | [`invoices`](45_payment_reconciliation/README.md#invoices), [`payment_events`](45_payment_reconciliation/README.md#payment_events) |
| [46. Rolling riders](46_rolling_riders/README.md) | Hard | When does a returning rider leave the window? | [`markets`](46_rolling_riders/README.md#markets), [`report_calendar`](46_rolling_riders/README.md#report_calendar), [`ride_activity`](46_rolling_riders/README.md#ride_activity) |
| [47. Rider cohorts](47_rider_cohorts/README.md) | Hard | Which riders had enough time to convert? | [`completed_rides`](47_rider_cohorts/README.md#completed_rides), [`observation_settings`](47_rider_cohorts/README.md#observation_settings) |
| [48. Fleet downtime](48_downtime/README.md) | Hard | How much downtime survives nested outages and midnight? | [`report_days`](48_downtime/README.md#report_days), [`outages`](48_downtime/README.md#outages) |
| [49. Warehouse audit](49_warehouse_audit/README.md) | Hard | Can you distinguish a missing row from an unknown fare? | [`changes`](49_warehouse_audit/README.md#changes), [`facts`](49_warehouse_audit/README.md#facts) |

## Run with Docker

Open Docker Desktop and wait for the engine to start. Save your query in `main.sql`. From the repository root, enter the exercise folder and run your query.

```bash
cd sql/39_yearly_transactions
../run
```

**After each edit, run `../run` again.** It starts the shared MySQL 8.4 container if needed, loads fresh sample data from `setup.sql`, and runs `main.sql`. The first run may take a minute to download MySQL. A file containing only comments prints nothing.

To check the setup or compare results, run `../run solution.sql`. For exercise 39, expect three customers with separate counts for 2024 through 2027.

To stop MySQL when you're done, run `docker stop leet-mysql`. The next `../run` starts it again.

## Interview practice

Try a three-part mock on the same fleet data in 40. First list cars without repairs, then compute the market report, then explain how you would update it after a late repair. For a senior-level follow-up, name the key of each intermediate result and explain which rows could multiply in a join.

See [research and selection notes](../docs/waymo_sql.md) for the evidence behind the questions.
