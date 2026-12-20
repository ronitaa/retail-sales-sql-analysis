-- RFM: Recency, Frequency, Monetary. Scores are relative to this sample.
-- Fixed observation date makes results reproducible. Equal values break by customer ID.
WITH rfm AS (
 SELECT customer_id, region,
 CAST(julianday('2026-01-01')-julianday(MAX(order_date)) AS INTEGER) recency_days,
 COUNT(*) frequency, SUM(revenue) monetary, SUM(profit) profit
 FROM sales GROUP BY customer_id,region
), scored AS (
 SELECT *, NTILE(4) OVER(ORDER BY recency_days DESC,customer_id) r_score,
 NTILE(4) OVER(ORDER BY frequency,customer_id) f_score,
 NTILE(4) OVER(ORDER BY monetary,customer_id) m_score
 FROM rfm
)
SELECT customer_id,region,recency_days,frequency,ROUND(monetary,2) monetary,
 ROUND(profit,2) profit,r_score,f_score,m_score,
 CASE WHEN r_score>=3 AND f_score>=3 AND m_score>=3 THEN 'High engagement'
 WHEN r_score<=2 AND m_score>=3 THEN 'Reactivation candidate'
 WHEN f_score<=2 AND m_score<=2 THEN 'Low frequency and spend'
 ELSE 'Other' END segment
FROM scored ORDER BY monetary DESC,customer_id;
