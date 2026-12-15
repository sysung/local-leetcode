SELECT m.market_id, c.report_date, COUNT(DISTINCT a.rider_id) AS active_riders
FROM markets AS m
CROSS JOIN report_calendar AS c
LEFT JOIN ride_activity AS a
 ON a.market_id = m.market_id
 AND a.activity_date BETWEEN DATE_SUB(c.report_date, INTERVAL 6 DAY)
                         AND c.report_date
GROUP BY m.market_id, c.report_date
ORDER BY m.market_id, c.report_date;
