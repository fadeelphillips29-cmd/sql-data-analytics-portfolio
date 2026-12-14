# Challenge 8: Sales rep scorecard

**Date:** 2026-12-14

## Problem
For each rep with 10 or more non-cancelled orders, show their manager, orders, customers served, revenue and average order value.

## My first attempt
```sql
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS salesperson,
    CONCAT(m.first_name, ' ', m.last_name) AS manager,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS customers_served,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0))), 2) AS revenue,
    ROUND(AVG(oi.quantity * oi.unit_price * (1 - COALESCE(oi.discount, 0))), 2) AS avg_order_value
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id
JOIN orders o
    ON e.employee_id = o.salesperson_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY e.employee_id, e.first_name, e.last_name, m.first_name, m.last_name
HAVING COUNT(DISTINCT o.order_id) >= 10
ORDER BY avg_order_value DESC;
```

## Feedback (from AI tutor)
- The orders column is employee_id, not salesperson_id.
- AVG gives the average order line. Divide total revenue by distinct orders.

## Final solution
See `sql/queries/challenge-08-sales-rep-scorecard.sql`.

## Finding
No—Megan Fourie generates the highest total revenue (1,658,562.08) through sheer order volume (30 orders), whereas Naledi Khumalo leads in average order value (56,442.01), showing that pairing Megan's high-volume prospecting with Naledi's larger deal-sizing strategies could lift team performance across the board.

## Note after review
The average order gap between Naledi and Megan is only about 2%. Sipho's is about 20% below Naledi's.
