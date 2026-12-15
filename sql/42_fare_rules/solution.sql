SELECT r.ride_id,
       COUNT(f.rule_id) AS match_count,
       CASE COUNT(f.rule_id)
         WHEN 0 THEN 'MISSING'
         WHEN 1 THEN 'OK'
         ELSE 'OVERLAP'
       END AS match_status,
       CASE WHEN COUNT(f.rule_id) = 1 THEN MAX(f.rule_id) END AS rule_id,
       CASE WHEN COUNT(f.rule_id) = 1 THEN MAX(f.base_fare) END AS base_fare
FROM rides AS r
LEFT JOIN fare_rules AS f
  ON f.market = r.market
 AND r.started_at >= f.valid_from
 AND (r.started_at < f.valid_to OR f.valid_to IS NULL)
GROUP BY r.ride_id
ORDER BY r.ride_id;
