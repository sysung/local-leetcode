# 45. Reconcile invoice payments

Difficulty: Hard

Reconcile each invoice against corrected payment events without multiplying its billed amount.

## Input

### `invoices`

Each row records the amount billed on one invoice.

| Column | MySQL definition | Meaning |
|---|---|---|
| `invoice_id` | `INT PRIMARY KEY` | Unique invoice ID. |
| `amount` | `DECIMAL(12,2) NOT NULL` | Original amount billed. |

**Data from [setup.sql](setup.sql)**

| `invoice_id` | `amount` |
| ---: | ---: |
| 3 | 50.00 |
| 1 | 100.00 |
| 4 | 60.00 |
| 2 | 80.00 |

### `payment_events`

Event versions can arrive in any order. Each reversal targets an existing payment on the same invoice and reverses its entire winning amount. At most one winning reversal targets each payment.

| Column | MySQL definition | Meaning |
|---|---|---|
| `ingestion_id` | `INT PRIMARY KEY` | Unique ID for this arrival. |
| `event_id` | `INT NOT NULL` | ID shared by all versions of one payment or reversal. |
| `version` | `INT NOT NULL` | Version of this event. |
| `invoice_id` | `INT NOT NULL` | Invoice affected by the event. Matches `invoices.invoice_id`. |
| `event_type` | `VARCHAR(8) NOT NULL` | `PAYMENT` or `REVERSAL`. |
| `amount` | `DECIMAL(12,2) NOT NULL` | Positive amount recorded on this version of the event. |
| `reverses_event_id` | `INT NULL` | Target payment’s `event_id`, or `NULL` for a payment. |

**Data from [setup.sql](setup.sql)**

| `ingestion_id` | `event_id` | `version` | `invoice_id` | `event_type` | `amount` | `reverses_event_id` |
| ---: | ---: | ---: | ---: | --- | ---: | ---: |
| 6 | 103 | 1 | 1 | REVERSAL | 60.00 | 101 |
| 1 | 101 | 1 | 1 | PAYMENT | 60.00 | `NULL` |
| 8 | 201 | 1 | 2 | PAYMENT | 90.00 | `NULL` |
| 4 | 101 | 2 | 1 | PAYMENT | 65.00 | `NULL` |
| 2 | 102 | 1 | 1 | PAYMENT | 40.00 | `NULL` |
| 5 | 101 | 2 | 1 | PAYMENT | 70.00 | `NULL` |
| 7 | 103 | 1 | 1 | REVERSAL | 60.00 | 101 |
| 9 | 401 | 1 | 4 | PAYMENT | 60.00 | `NULL` |
| 10 | 402 | 1 | 4 | REVERSAL | 60.00 | 401 |

## Rules

1. Keep the greatest `version` for each event ID; break ties with greatest ingestion ID. Event ID identifies one logical event across all versions.
2. Sum winning payments, then subtract the winning amount of each reversal's target payment. The reversal's own amount is audit data and must not determine the subtraction.
3. Return every invoice, including unpaid and overpaid invoices. `balance = amount - net_paid`; do not clamp negative balances.
4. Return `invoice_id, amount, net_paid, balance`, ordered by invoice ID.

## Expected output

| invoice_id | amount | net_paid | balance |
| --- | --- | --- | --- |
| 1 | 100.00 | 40.00 | 60.00 |
| 2 | 80.00 | 90.00 | -10.00 |
| 3 | 50.00 | 0.00 | 50.00 |
| 4 | 60.00 | 0.00 | 60.00 |

Invoice 1 has a corrected payment of 70 and another payment of 40. The reversal removes 70, even though its recorded amount is 60. Invoice 4's payment is fully reversed. Aggregate event amounts before joining invoices so partial payments do not repeat invoice totals.

## Stretch follow-up

How would you quarantine missing reversal targets and support partial reversals while preserving an auditable balance?

## Run with Docker

Open Docker Desktop and save your query in [main.sql](main.sql). Run these commands from the repository root.

```bash
cd sql/45_payment_reconciliation
../run
```

After each edit, run `../run` again. Use `../run solution.sql` to compare results. [How the runner works](../README.md#run-with-docker)
