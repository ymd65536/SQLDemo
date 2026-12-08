SELECT
    c.country,
    SUM(o.amount) AS total_amount,
    SUM(o.amount) FILTER (WHERE o.status = 'completed') AS revenue
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id
GROUP BY c.country
ORDER BY c.country;
