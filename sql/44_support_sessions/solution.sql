WITH previous_contacts AS (
  SELECT contact_id, rider_id, contacted_at,
         LAG(contacted_at) OVER (
           PARTITION BY rider_id ORDER BY contacted_at, contact_id
         ) AS previous_at
  FROM support_contacts
), session_starts AS (
  SELECT contact_id, rider_id, contacted_at,
         CASE WHEN previous_at IS NULL
                    OR contacted_at > previous_at + INTERVAL 30 MINUTE
              THEN 1 ELSE 0 END AS starts_session
  FROM previous_contacts
), numbered_contacts AS (
  SELECT rider_id, contacted_at,
         SUM(starts_session) OVER (
           PARTITION BY rider_id ORDER BY contacted_at, contact_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
         ) AS session_number
  FROM session_starts
)
SELECT rider_id, session_number,
       MIN(contacted_at) AS session_start,
       MAX(contacted_at) AS session_end,
       COUNT(*) AS contact_count
FROM numbered_contacts
GROUP BY rider_id, session_number
ORDER BY rider_id, session_number;
