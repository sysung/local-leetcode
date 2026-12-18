-- Write your MySQL 8.4 query here.
SELECT 
    ride_id,
    COUNT(fr.rule_id) AS match_count,
    CASE COUNT(fr.rule_id)
        WHEN 0 THEN 'MISSING'
        WHEN 1 THEN 'OK'
        ELSE 'OVERLAPPING'
    END AS match_status,
    CASE COUNT(fr.rule_id)
        WHEN 1 THEN MAX(fr.rule_id)
        ELSE NULL
    END AS rule_id,
    CASE COUNT(fr.rule_id)
        WHEN 1 THEN MAX(fr.base_fare)
        ELSE NULL
    END AS base_fare
FROM rides r
LEFT JOIN fare_rules fr
    ON r.market = fr.market
    AND (
        fr.valid_from <= r.started_at
        AND (
            r.started_at < fr.valid_to OR
            fr.valid_to IS NULL
        )
    )
GROUP BY ride_id