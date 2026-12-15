# 39. Yearly transactions by customer

Return one row per customer with their `customer_id` and four separate transaction counts for 2024, 2025, 2026, and 2027.

## Input

### `customers`

One row per customer.

| Column | MySQL definition | Meaning |
|---|---|---|
| `customer_id` | `INT PRIMARY KEY` | Unique customer ID. |
| `country` | `CHAR(2) NOT NULL` | Two-letter country code. |

**Data from [setup.sql](setup.sql)**

| `customer_id` | `country` |
| ---: | --- |
| 1 | US |
| 2 | CA |
| 3 | US |

### `transactions`

One row per transaction. A customer can make several transactions on the same day.

| Column | MySQL definition | Meaning |
|---|---|---|
| `transaction_id` | `INT PRIMARY KEY` | Unique transaction ID. |
| `customer_id` | `INT NOT NULL` | Customer who made the transaction. Matches `customers.customer_id`. |
| `transaction_date` | `DATE NOT NULL` | Calendar date of the transaction. |

**Data from [setup.sql](setup.sql)**

| `transaction_id` | `customer_id` | `transaction_date` |
| ---: | ---: | --- |
| 101 | 1 | 2024-12-31 |
| 102 | 1 | 2025-01-01 |
| 103 | 2 | 2024-06-10 |
| 105 | 1 | 2025-01-01 |
| 106 | 2 | 2026-03-15 |

## Rules

- Include every customer in `customers`, regardless of country, even if they have no transactions.
- Match transactions by `customer_id`. Use the calendar year of `transaction_date` and ignore years outside 2024–2027.
- Count each transaction once, even when a customer makes several on the same day.
- Show `0` for each year in which a customer made no transactions.
- Return the five columns shown below, ordered by `customer_id` ascending.

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/39_yearly_transactions
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)

## Expected output

| customer_id | transactions_24 | transactions_25 | transactions_26 | transactions_27 |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 2 | 0 | 0 |
| 2 | 1 | 0 | 1 | 0 |
| 3 | 0 | 0 | 0 | 0 |

Customer 1 made two transactions on January 1, 2025. Both count. Customer 3 has no transactions because transaction 104 is commented out in [setup.sql](setup.sql). No customer made a transaction in 2027, so the entire last column is zero.
