-- Compare margins by product category and discount level (descriptive, not causal).
SELECT category,discount_pct,COUNT(*) orders,SUM(quantity) units,
 ROUND(SUM(revenue),2) revenue,ROUND(SUM(profit),2) profit,
 ROUND(100.0*SUM(profit)/NULLIF(SUM(revenue),0),2) margin_pct,
 SUM(CASE WHEN profit<0 THEN 1 ELSE 0 END) loss_orders
FROM sales GROUP BY category,discount_pct ORDER BY category,discount_pct;
