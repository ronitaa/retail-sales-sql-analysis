-- Calculate cumulative customer share, ordered by revenue.
WITH totals AS (
 SELECT customer_id,SUM(revenue) revenue FROM sales GROUP BY customer_id
), ranked AS (
 SELECT *, ROW_NUMBER() OVER(ORDER BY revenue DESC,customer_id) customer_rank,
 SUM(revenue) OVER(ORDER BY revenue DESC,customer_id ROWS UNBOUNDED PRECEDING) cumulative_revenue,
 SUM(revenue) OVER() total_revenue
 FROM totals
)
SELECT customer_rank,customer_id,ROUND(revenue,2) revenue,
 ROUND(100.0*cumulative_revenue/NULLIF(total_revenue,0),2) cumulative_share_pct
FROM ranked ORDER BY customer_rank;
