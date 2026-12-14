-- Challenge 8: Sales rep scorecard
-- Date: 2026-12-14
-- Purpose: Orders, customers, revenue and average order value for reps with 10+ orders

SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS salesperson,
    CONCAT(m.first_name, ' ', m.last_name) AS manager,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS customers_served,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0))), 2) AS revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0)))
        / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS avg_order_value
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id
JOIN orders o
    ON e.employee_id = o.employee_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY e.employee_id, e.first_name, e.last_name, m.first_name, m.last_name
HAVING COUNT(DISTINCT o.order_id) >= 10
ORDER BY avg_order_value DESC;
