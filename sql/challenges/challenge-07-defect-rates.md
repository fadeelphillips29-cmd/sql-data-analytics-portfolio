# Challenge 7: Defect rates by line and product

**Date:** 2026-12-14

## Problem
Find the line and product combinations with a defect rate above 2.5%, with shifts, units, defects and downtime.

## My first attempt
```sql
SELECT 
    pl.line_name,
    p.product_name,
    COUNT(*) AS shifts,
    SUM(pl.units_produced) AS units_produced,
    SUM(pl.units_defective) AS units_defective,
    ROUND(SUM(pl.units_defective) / NULLIF(SUM(pl.units_produced), 0) * 100.0, 2) AS defect_rate_pct,
    SUM(pl.downtime_minutes) AS downtime_minutes
FROM production_log pl
JOIN products p
    ON pl.product_id = p.product_id
WHERE SUM(pl.units_defective) * 100.0 / NULLIF(SUM(pl.units_produced), 0) > 2.5
GROUP BY pl.line_name
ORDER BY defect_rate_pct DESC;
```

## Feedback (from AI tutor)
- Aggregates belong in HAVING, after GROUP BY.
- Group by both line_name and product_name.
- Multiply by 100.0 before dividing, to avoid integer division.

## Final solution
See `sql/queries/challenge-07-defect-rates.sql`.

## Finding
I would investigate Line C – Axial Fan 900 mm first because although its defect rate is the lowest of the four at 2.76%, its massive production volume (1,267 units) generates the most total defective units (35) and by far the highest downtime (795 minutes).
