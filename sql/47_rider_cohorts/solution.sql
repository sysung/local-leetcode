WITH ordered_rides AS (
 SELECT r.*, s.cutoff_at,
        ROW_NUMBER() OVER (
         PARTITION BY rider_id ORDER BY completed_at, ride_id
        ) AS ride_number
 FROM completed_rides AS r
 CROSS JOIN observation_settings AS s
 WHERE r.completed_at <= s.cutoff_at
), rider_history AS (
 SELECT rider_id, cutoff_at,
        MAX(CASE WHEN ride_number = 1 THEN completed_at END) AS first_ride_at,
        MAX(CASE WHEN ride_number = 2 THEN completed_at END) AS second_ride_at
 FROM ordered_rides
 GROUP BY rider_id, cutoff_at
), eligible AS (
 SELECT DATE(first_ride_at) AS cohort_date,
        CASE WHEN second_ride_at <= DATE_ADD(first_ride_at, INTERVAL 14 DAY)
             THEN 1 ELSE 0 END AS converted
 FROM rider_history
 WHERE DATE_ADD(first_ride_at, INTERVAL 14 DAY) <= cutoff_at
)
SELECT cohort_date, COUNT(*) AS eligible_riders,
       SUM(converted) AS converted_riders,
       ROUND(SUM(converted) / COUNT(*), 4) AS conversion_rate
FROM eligible
GROUP BY cohort_date
ORDER BY cohort_date;
