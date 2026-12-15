-- Write your MySQL query here.

SELECT 
    c.customer_id,
    COALESCE(transactions_24, 0) AS transactions_24,
    COALESCE(transactions_25, 0) AS transactions_25,
    COALESCE(transactions_26, 0) AS transactions_26,
    COALESCE(transactions_27, 0) AS transactions_27,
    DENSE_RANK() OVER(ORDER BY COALESCE(transactions_27, 0) ) AS rank_27
FROM customers c
LEFT JOIN (
    SELECT 
        customer_id,
        COUNT(IF(YEAR(transaction_date) = '2024', 1, NULL)) AS transactions_24,
        COUNT(IF(YEAR(transaction_date) = '2025', 1, NULL)) AS transactions_25,
        COUNT(IF(YEAR(transaction_date) = '2026', 1, NULL)) AS transactions_26,
        COUNT(IF(YEAR(transaction_date) = '2027', 1, NULL)) AS transactions_27
    FROM transactions
    GROUP BY customer_id
) t
    ON c.customer_id = t.customer_id;