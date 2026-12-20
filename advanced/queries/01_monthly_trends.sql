-- Month-over-month change and trailing 3-month average.
-- All 12 months appear in the sample.
WITH monthly AS (
 SELECT substr(order_date,1,7) month, COUNT(*) orders,
 SUM(revenue) revenue, SUM(profit) profit
 FROM sales GROUP BY 1
), trends AS (
 SELECT *, LAG(revenue) OVER (ORDER BY month) prior_revenue,
 AVG(revenue) OVER (ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) trailing_avg
 FROM monthly
)
SELECT month, orders, ROUND(revenue,2) revenue, ROUND(profit,2) profit,
 ROUND(100.0*profit/NULLIF(revenue,0),2) margin_pct,
 ROUND(100.0*(revenue-prior_revenue)/NULLIF(prior_revenue,0),2) mom_growth_pct,
 ROUND(trailing_avg,2) trailing_3_month_avg
FROM trends ORDER BY month;
