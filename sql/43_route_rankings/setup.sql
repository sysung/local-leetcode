DROP TEMPORARY TABLE IF EXISTS route_ledger;
CREATE TEMPORARY TABLE route_ledger (
  entry_id INT PRIMARY KEY, market VARCHAR(20) NOT NULL,
  origin VARCHAR(20) NOT NULL, destination VARCHAR(20),
  amount DECIMAL(10,2) NOT NULL
);
INSERT INTO route_ledger VALUES
(1, 'Austin', 'Airport', 'Downtown', 120.00),
(2, 'Austin', 'Airport', 'Downtown', -20.00),
(3, 'Austin', 'Downtown', 'Airport', 90.00),
(4, 'Austin', 'Station', NULL, 40.00),
(5, 'Austin', 'Station', NULL, 50.00),
(6, 'Austin', 'Mall', 'Station', 80.00),
(7, 'Austin', 'Park', 'Airport', -5.00),
(8, 'Phoenix', 'Airport', 'Downtown', 10.00),
(9, 'Phoenix', 'Downtown', 'Airport', -10.00),
(10, 'Denver', 'A', 'B', 50.00),
(11, 'Denver', 'B', 'C', 40.00),
(12, 'Denver', 'C', 'D', 30.00),
(13, 'Denver', 'D', 'E', 30.00),
(14, 'Denver', 'E', 'F', 20.00);
