WITH ranked_changes AS (
  SELECT ride_id, version, operation, ride_status,
         ROW_NUMBER() OVER (
           PARTITION BY ride_id
           ORDER BY version DESC, (operation = 'DELETE') DESC, ingestion_id DESC
         ) AS change_rank
  FROM ride_changes
  WHERE ingested_at <= '2026-01-02 12:00:00'
)
SELECT ride_id, version, ride_status
FROM ranked_changes
WHERE change_rank = 1 AND operation = 'UPSERT'
ORDER BY ride_id;
