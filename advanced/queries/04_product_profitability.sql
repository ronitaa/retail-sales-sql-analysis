-- Rank products and compare revenue contribution with gross margin.
WITH product AS (
 SELECT product_id,name,category,COUNT(*) orders,SUM(quantity) units,
 SUM(revenue) revenue,SUM(profit) profit
 FROM sales GROUP BY product_id,name,category
)
SELECT product_id,name,category,orders,units,ROUND(revenue,2) revenue,
 ROUND(profit,2) profit,ROUND(100.0*profit/NULLIF(revenue,0),2) margin_pct,
 ROUND(100.0*revenue/NULLIF(SUM(revenue) OVER(),0),2) revenue_share_pct,
 DENSE_RANK() OVER(ORDER BY profit DESC) profit_rank
FROM product ORDER BY profit_rank,product_id;
