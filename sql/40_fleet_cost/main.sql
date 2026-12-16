-- Write your MySQL query here.
SELECT 
    b.market,
    COUNT(DISTINCT car_id) AS cars,
    SUM(miles) AS miles,
    SUM(cost_usd) AS cost_usd,
    ROUND(SUM(cost_usd) / SUM(miles), 2) AS cost_per_mile
FROM (
    SELECT 
        a.car_id,
        a.market,
        a.miles,
        COALESCE(SUM(r.cost_usd), 0) AS cost_usd,
        COALESCE(a.miles / SUM(r.cost_usd), 0) AS cost_per_mile
    FROM (
        SELECT 
            f.car_id,
            f.market,
            COALESCE(SUM(t.miles), 0) AS miles
        FROM fleet f
        LEFT JOIN trips t
            ON f.car_id = t.car_id
        GROUP BY f.car_id
    ) a
    LEFT JOIN repairs r
        ON a.car_id = r.car_id
    GROUP BY a.car_id
) b
GROUP BY b.market
