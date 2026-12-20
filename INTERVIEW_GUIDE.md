# SQL interview preparation

This project is AI-assisted. Run the queries yourself and complete the exercises before describing your individual contributions. Do not describe this as professional retail experience.

## Explain five concepts

1. **JOIN** — Combine orders with product and customer attributes using their keys.
2. **GROUP BY** — Summarize individual transactions into business metrics by month, product or region.
3. **CTE** — Name an intermediate query so multi-stage analysis is easier to read.
4. **Window function** — Compute rankings, previous-month values or cumulative totals without collapsing result rows.
5. **RFM** — Group customers according to recency, frequency and monetary value; scores are relative to the sample.

## Practice in DB Browser for SQLite

Open `advanced/retail_analysis.db`, then select Execute SQL.

- Run query 01. Explain why January's month-over-month growth is NULL. Modify the query to show only July through December while retaining comparisons to earlier months.
- Run query 04. Change the ranking from gross profit to margin. Explain why the highest-revenue product does not have the highest margin.
- Run query 03. Modify the segmentation threshold, run it again and count customers in each segment. Explain why the resulting labels do not predict churn.
- Write your own query for average order value by region. Compare your results with this starter:
  ```sql
  SELECT region, COUNT(*) AS orders,
         ROUND(SUM(revenue) / COUNT(*), 2) AS average_order_value
  FROM sales
  GROUP BY region
  ORDER BY average_order_value DESC;
  ```
- Add a new original analysis (for example, monthly gross margin by region) and commit it with a clear explanation of your approach.

## Interview prompts

- Why do you calculate aggregate margin as SUM(profit) / SUM(revenue) rather than averaging percentages?
- How do you ensure joins do not silently remove records?
- How do discounts affect gross profit? What limitations prevent a causal conclusion?
- What would you change if a single order could have several product lines?
- How would you build a similar report from a real company's data?

## Resume wording after completing the practice

**Retail Sales & Profitability Analysis — SQL portfolio project (AI-assisted)**

- Practiced relational SQL analysis of 1,000 synthetic transactions using joins, CTEs and window functions to evaluate monthly revenue, product margins and customer segments.
- Reviewed reproducible query outputs, data-quality checks and a Python-generated dashboard summarizing gross profit and customer revenue concentration.

Only use wording that reflects work you have personally reviewed and can explain.
