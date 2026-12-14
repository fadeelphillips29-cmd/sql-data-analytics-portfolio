# Challenge 5: Product category profitability

**Date:** 2026-12-14

## Problem
For each product category, show the number of orders, units sold, revenue, gross profit and margin %. Exclude cancelled orders and sort by gross profit, highest first.

## My first attempt
```sql
SELECT 
    p.category,
    COUNT(o.order_id) AS total_orders,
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
GROUP BY p.category
HAVING o.status != 'cancelled'
ORDER BY gross_profit ASC;
```

## Feedback (from AI tutor)
- Filter rows with WHERE, not HAVING.
- 'Cancelled' needs a capital C.
- Use COUNT(DISTINCT o.order_id) after joining order items.
- Sort DESC for highest first.

## Final solution
See `sql/queries/challenge-05-category-profitability.sql`.

## Finding
(write your one sentence here)
