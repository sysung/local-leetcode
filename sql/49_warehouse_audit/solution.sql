WITH ranked AS (
    SELECT c.*, ROW_NUMBER() OVER (
        PARTITION BY trip_id ORDER BY revision DESC, arrived_at DESC, event_id DESC
    ) AS rn
    FROM changes AS c
    WHERE arrived_at <= '2026-01-01 12:00:00'
), sides AS (
    SELECT trip_id, cents, 1 AS from_source
    FROM ranked WHERE rn = 1 AND action_code = 'U'
    UNION ALL
    SELECT trip_id, cents, 0 FROM facts
), paired AS (
    SELECT trip_id, SUM(from_source) AS has_source, SUM(1 - from_source) AS has_fact,
           MAX(CASE WHEN from_source = 1 THEN cents END) AS expected_cents,
           MAX(CASE WHEN from_source = 0 THEN cents END) AS actual_cents
    FROM sides GROUP BY trip_id
)
SELECT trip_id,
       CASE WHEN has_source = 0 THEN 'extra'
            WHEN has_fact = 0 THEN 'missing'
            ELSE 'mismatch' END AS issue,
       expected_cents, actual_cents
FROM paired
WHERE has_source = 0 OR has_fact = 0 OR NOT (expected_cents <=> actual_cents)
ORDER BY trip_id;
