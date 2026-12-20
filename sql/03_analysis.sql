-- kpis
SELECT COUNT(*) AS orders, ROUND(SUM(revenue),2) AS revenue, ROUND(SUM(profit),2) AS profit, ROUND(100*SUM(profit)/SUM(revenue),2) AS margin_pct FROM sales;

-- monthly
SELECT substr(order_date,1,7) AS month, ROUND(SUM(revenue),2) AS revenue, ROUND(SUM(profit),2) AS profit FROM sales GROUP BY month ORDER BY month;

-- regions
SELECT region, ROUND(SUM(revenue),2) AS revenue, ROUND(SUM(profit),2) AS profit FROM sales GROUP BY region ORDER BY revenue DESC;

-- products
SELECT name, ROUND(SUM(revenue),2) AS revenue, ROUND(SUM(profit),2) AS profit FROM sales GROUP BY name ORDER BY profit DESC;

-- customers
WITH totals AS (SELECT customer_id, COUNT(*) AS orders, ROUND(SUM(revenue),2) AS revenue FROM sales GROUP BY customer_id) SELECT *, DENSE_RANK() OVER (ORDER BY revenue DESC) AS spending_rank FROM totals ORDER BY spending_rank, customer_id LIMIT 10;

-- discounts
SELECT discount_pct, COUNT(*) AS orders, ROUND(100*SUM(profit)/SUM(revenue),2) AS margin_pct FROM sales GROUP BY discount_pct ORDER BY discount_pct;

-- quality
SELECT (SELECT COUNT(*) FROM orders) AS source_rows, COUNT(*) AS joined_rows, SUM(CASE WHEN revenue<0 THEN 1 ELSE 0 END) AS negative_revenue_rows FROM sales;