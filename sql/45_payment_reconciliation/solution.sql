WITH ranked AS (
    SELECT e.*, ROW_NUMBER() OVER (
        PARTITION BY event_id ORDER BY version DESC, ingestion_id DESC
    ) AS version_rank
    FROM payment_events AS e
), payments AS (
    SELECT invoice_id, COALESCE(reverses_event_id, event_id) AS payment_id,
           MAX(CASE WHEN event_type = 'PAYMENT' THEN amount END) AS paid,
           MAX(event_type = 'REVERSAL') AS reversed
    FROM ranked
    WHERE version_rank = 1
    GROUP BY invoice_id, COALESCE(reverses_event_id, event_id)
), totals AS (
    SELECT invoice_id, SUM(IF(reversed, 0, paid)) AS net_paid
    FROM payments GROUP BY invoice_id
)
SELECT i.invoice_id, i.amount, COALESCE(t.net_paid, 0.00) AS net_paid,
       i.amount - COALESCE(t.net_paid, 0.00) AS balance
FROM invoices AS i
LEFT JOIN totals AS t ON t.invoice_id = i.invoice_id
ORDER BY i.invoice_id;
