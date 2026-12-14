-- Lesson 6: JOINs
-- Date: 2026-11-20
-- Purpose: INNER JOIN, LEFT JOIN (anti-join), self-join and a three-table join on business_db

-- 1. First 10 orders with customer and salesperson
SELECT o.order_id,
       o.order_date,
       c.company_name,
       e.first_name || ' ' || e.last_name AS salesperson
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN employees AS e
    ON o.employee_id = e.employee_id
ORDER BY o.order_id ASC
LIMIT 10;

-- 2. Customers who have never placed an order
SELECT c.company_name,
       c.province,
       c.customer_since
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_since;

-- 3. Employees with their managers (self-join)
SELECT e.first_name || ' ' || e.last_name AS employee,
       m.first_name || ' ' || m.last_name AS manager
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id
ORDER BY e.last_name;

-- 4. Bonus: top 5 customers by revenue (three tables)
SELECT c.company_name,
       ROUND(SUM(oi.unit_price * oi.quantity * (1 - oi.discount)), 2) AS total_revenue
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
JOIN order_items AS oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.company_name
ORDER BY total_revenue DESC
LIMIT 5;

-- Check: revenue across all orders matches the Lesson 4 total (6733846.33)
SELECT ROUND(SUM(oi.unit_price * oi.quantity * (1 - oi.discount)), 2) AS total_revenue
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id;