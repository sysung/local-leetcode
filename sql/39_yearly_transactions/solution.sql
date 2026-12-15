SELECT
    c.customer_id,
    COUNT(CASE WHEN YEAR(t.transaction_date) = 2024 THEN 1 END) AS transactions_24,
    COUNT(CASE WHEN YEAR(t.transaction_date) = 2025 THEN 1 END) AS transactions_25,
    COUNT(CASE WHEN YEAR(t.transaction_date) = 2026 THEN 1 END) AS transactions_26,
    COUNT(CASE WHEN YEAR(t.transaction_date) = 2027 THEN 1 END) AS transactions_27
FROM customers AS c
LEFT JOIN transactions AS t ON t.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY c.customer_id;
