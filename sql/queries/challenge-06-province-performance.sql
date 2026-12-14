-- Challenge 6: Province performance
-- Date: 2026-12-14
-- Purpose: Total and active customers and revenue by province, excluding cancelled orders

SELECT 
    c.province,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(DISTINCT o.customer_id) AS active_customers,
    COALESCE(ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 2), 0) AS revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
    AND o.status != 'Cancelled'
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.province
ORDER BY revenue DESC;