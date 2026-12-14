# Challenge 6: Province performance

**Date:** 2026-12-14

## Problem
For each province, show all customers, customers with a non-cancelled order, and revenue excluding cancelled orders. Keep customers who never ordered.

## My first attempt
```sql
SELECT 
    c.province,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(DISTINCT o.customer_id) AS active_customers,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0))), 2) AS revenue
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
LEFT JOIN order_items oi 
    ON o.order_id = oi.order_id
WHERE o.status != 'cancelled'
GROUP BY c.province
ORDER BY revenue DESC;
```

## Feedback (from AI tutor)
- A WHERE filter on orders removed customers who never ordered; put it in ON.
- 'Cancelled' needs a capital C.
- Use COALESCE so a province with no revenue shows 0.

## Final solution
See `sql/queries/challenge-06-province-performance.sql` (combined fix provided by the tutor).

## Finding
I would look into Gauteng because it has the largest customer base (9) and the most inactive customers (3), yet earns less than half the revenue of the Western Cape, which suggests room to grow.
