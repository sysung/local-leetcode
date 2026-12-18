-- Write your MySQL 8.4 query here.
SELECT *
FROM (
    SELECT 
        market,
        origin,
        destination,
        SUM(amount) AS net_revenue,
        DENSE_RANK() OVER(PARTITION BY market ORDER BY SUM(amount) DESC) AS revenue_rank 
    FROM route_ledger
    GROUP BY market, origin, destination
) a
WHERE a.revenue_rank <= 3

