WITH mileage AS (
    SELECT car_id, SUM(miles) AS miles FROM trips GROUP BY car_id
), spending AS (
    SELECT car_id, SUM(cost_usd) AS cost FROM repairs GROUP BY car_id
)
SELECT f.market, COUNT(*) AS cars,
       SUM(COALESCE(m.miles, 0)) AS miles,
       SUM(COALESCE(s.cost, 0)) AS cost_usd,
       ROUND(SUM(COALESCE(s.cost, 0)) / NULLIF(SUM(m.miles), 0), 2) AS cost_per_mile
FROM fleet AS f
LEFT JOIN mileage AS m USING (car_id)
LEFT JOIN spending AS s USING (car_id)
GROUP BY f.market
ORDER BY f.market;
