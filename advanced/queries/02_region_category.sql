-- Profit rankings and percentage of regional revenue.
WITH totals AS (
 SELECT region, category, COUNT(*) orders, SUM(revenue) revenue, SUM(profit) profit
 FROM sales GROUP BY region, category
)
SELECT region,category,orders,ROUND(revenue,2) revenue,ROUND(profit,2) profit,
 ROUND(100.0*profit/NULLIF(revenue,0),2) margin_pct,
 ROUND(100.0*revenue/NULLIF(SUM(revenue) OVER(PARTITION BY region),0),2) share_of_region_pct,
 DENSE_RANK() OVER(PARTITION BY region ORDER BY profit DESC) profit_rank
FROM totals ORDER BY region,profit_rank,category;
