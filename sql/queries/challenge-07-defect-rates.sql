-- Challenge 7: Defect rates by line and product
-- Date: 2026-12-14
-- Purpose: Line and product combinations with a defect rate above 2.5%

SELECT 
    pl.line_name,
    p.product_name,
    COUNT(*) AS shifts,
    SUM(pl.units_produced) AS units_produced,
    SUM(pl.units_defective) AS units_defective,
    ROUND(SUM(pl.units_defective) * 100.0 / NULLIF(SUM(pl.units_produced), 0), 2) AS defect_rate_pct,
    SUM(pl.downtime_minutes) AS downtime_minutes
FROM production_log pl
JOIN products p
    ON pl.product_id = p.product_id
GROUP BY pl.line_name, p.product_name
HAVING SUM(pl.units_defective) * 100.0 / NULLIF(SUM(pl.units_produced), 0) > 2.5
ORDER BY defect_rate_pct DESC;
