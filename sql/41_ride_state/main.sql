-- Write your MySQL 8.4 query here.
SELECT 
    ride_id,
    version,
    ride_status
FROM (  
    SELECT 
        *,
        RANK() OVER(PARTITION BY ride_id ORDER BY version DESC, operation, ingested_at DESC) AS ingest_rank
    FROM ride_changes
    WHERE ingested_at <= '2026-01-02 12:00:00'
    ORDER BY ride_id
) r2
WHERE r2.ingest_rank = 1
AND operation != 'DELETE'