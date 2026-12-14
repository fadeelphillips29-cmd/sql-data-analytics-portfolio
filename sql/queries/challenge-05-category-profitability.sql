-- Challenge 5: Product category profitability
-- Date: 2026-12-14
-- Purpose: Orders, units, revenue, gross profit and margin by category, excluding cancelled orders

SELECT 
    p.category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0))), 2) AS revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0))) - SUM(oi.quantity * p.unit_cost), 
        2
    ) AS gross_profit,
    ROUND(
        (SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0))) - SUM(oi.quantity * p.unit_cost)) 
        / NULLIF(SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0))), 0) * 100, 
        1
    ) AS margin_pct
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.category
ORDER BY gross_profit DESC;
