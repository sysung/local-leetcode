DROP TEMPORARY TABLE IF EXISTS ride_changes;
CREATE TEMPORARY TABLE ride_changes (
  ingestion_id INT PRIMARY KEY,
  ride_id INT NOT NULL,
  version INT NOT NULL,
  operation VARCHAR(6) NOT NULL,
  ride_status VARCHAR(20),
  ingested_at DATETIME NOT NULL
);
INSERT INTO ride_changes VALUES
(8, 102, 2, 'DELETE', NULL, '2026-01-02 09:00:00'),
(1, 101, 1, 'UPSERT', 'requested', '2026-01-01 09:00:00'),
(5, 101, 2, 'UPSERT', 'completed', '2026-01-02 08:00:00'),
(2, 102, 1, 'UPSERT', 'requested', '2026-01-01 10:00:00'),
(9, 102, 2, 'UPSERT', 'completed', '2026-01-02 10:00:00'),
(10, 103, 1, 'UPSERT', 'requested', '2026-01-02 10:00:00'),
(11, 103, 1, 'UPSERT', 'cancelled', '2026-01-02 12:00:00'),
(12, 101, 3, 'DELETE', NULL, '2026-01-02 12:00:01'),
(13, 104, 1, 'UPSERT', 'requested', '2026-01-03 00:00:00'),
(14, 102, 2, 'DELETE', NULL, '2026-01-02 11:00:00'),
(15, 101, 1, 'UPSERT', 'requested', '2026-01-02 11:30:00');
