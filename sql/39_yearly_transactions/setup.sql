CREATE TEMPORARY TABLE customers (
    customer_id INT PRIMARY KEY,
    country CHAR(2) NOT NULL
);

CREATE TEMPORARY TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    transaction_date DATE NOT NULL
);

INSERT INTO customers VALUES (1, 'US'), (2, 'CA'), (3, 'US');

INSERT INTO transactions VALUES
    (101, 1, '2024-12-31'),
    (102, 1, '2025-01-01'),
    (103, 2, '2024-06-10'),
    -- (104, 3, '2024-08-20'),
    (105, 1, '2025-01-01'),
    (106, 2, '2026-03-15');
