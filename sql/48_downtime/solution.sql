WITH ordered AS (
    SELECT o.*,
           MAX(ends) OVER (
               PARTITION BY car_id ORDER BY starts, id
               ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
           ) AS prior_end
    FROM outages AS o
), labeled AS (
    SELECT ordered.*,
           SUM(CASE WHEN prior_end IS NULL OR starts > prior_end THEN 1 ELSE 0 END)
               OVER (PARTITION BY car_id ORDER BY starts, id) AS block_id
    FROM ordered
), merged AS (
    SELECT car_id, block_id, MIN(starts) AS t0, MAX(ends) AS t1
    FROM labeled GROUP BY car_id, block_id
)
SELECT d.day_date,
       COALESCE(SUM(TIMESTAMPDIFF(MINUTE, GREATEST(m.t0, d.day_date),
                    LEAST(m.t1, d.day_date + INTERVAL 1 DAY))), 0) AS car_minutes
FROM report_days AS d
LEFT JOIN merged AS m ON m.t0 < d.day_date + INTERVAL 1 DAY AND m.t1 > d.day_date
GROUP BY d.day_date
ORDER BY d.day_date;
