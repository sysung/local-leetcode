WITH route_totals AS (
  SELECT market, origin, destination, SUM(amount) AS net_revenue
  FROM route_ledger
  GROUP BY market, origin, destination
), ranked_routes AS (
  SELECT market, origin, destination, net_revenue,
         RANK() OVER (PARTITION BY market ORDER BY net_revenue DESC) AS revenue_rank
  FROM route_totals
)
SELECT market, origin, destination, net_revenue, revenue_rank
FROM ranked_routes
WHERE revenue_rank <= 3
ORDER BY market, revenue_rank, origin, destination;
