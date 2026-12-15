DROP TEMPORARY TABLE IF EXISTS support_contacts;
CREATE TEMPORARY TABLE support_contacts (
  contact_id INT PRIMARY KEY, rider_id INT NOT NULL, contacted_at DATETIME NOT NULL
);
INSERT INTO support_contacts VALUES
(6, 1, '2026-01-01 11:30:01'),
(2, 1, '2026-01-01 09:00:00'),
(8, 2, '2026-01-02 00:10:00'),
(4, 1, '2026-01-01 10:00:00'),
(1, 1, '2026-01-01 09:00:00'),
(7, 2, '2026-01-01 23:50:00'),
(5, 1, '2026-01-01 10:30:01'),
(3, 1, '2026-01-01 09:30:00'),
(9, 3, '2026-01-01 12:00:00');
