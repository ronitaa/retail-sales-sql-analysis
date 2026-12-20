# Retail Sales & Profitability | SQL Analytics

An end-to-end, reproducible analytics portfolio project: relational data modeling, SQL business metrics, window functions, customer segmentation, data validation and visualization. Built as an AI-assisted learning project using synthetic retail data.

![Retail analytics dashboard](advanced/charts/dashboard.png)

## Business questions

- How do monthly sales and profit change over time?
- Which products and regional categories contribute most to gross profit?
- How does observed margin differ across discount levels?
- Which customer segments merit further investigation, and how concentrated is revenue?
- Are the underlying records valid and consistent?

## Executive summary

| KPI (2025) | Value |
|---|---:|
| Single-product orders | 1,000 |
| Net revenue | $129,046.10 |
| Gross profit | $45,775.10 |
| Gross margin | 35.47% |
| Average order value | $129.05 |
| Customers | 100 |

### Findings from the sample

- **Volatility:** October led revenue at $13,818.60; November fell 34.99% month over month. Investigate order volume, product mix and discount changes before drawing conclusions.
- **Profitability:** Keyboard generated the most gross profit ($12,571), narrowly ahead of Chair ($12,561). Chair contributed 39.18% of revenue but had a 24.85% margin.
- **Regional differences:** East led both revenue ($37,498.90) and gross profit ($12,790.90). Compare product mix and order counts before attributing this to region alone.
- **Discounts:** Home category gross margin was 33.49% for undiscounted orders versus 17.19% at 20% discounts. This descriptive comparison does not establish the causal impact of promotions.
- **Customers:** The top 20 customers represented 34.99% of revenue. Relative RFM scoring produced 23 high-engagement customers and 21 reactivation candidates; these are exploratory labels, not validated predictions.

## Data model

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    PRODUCTS ||--o{ ORDERS : contains
    CUSTOMERS {
        int customer_id PK
        text region
    }
    PRODUCTS {
        int product_id PK
        text name
        text category
        int price
        int cost
    }
    ORDERS {
        int order_id PK
        text order_date
        int customer_id FK
        int product_id FK
        int quantity
        int discount_pct
    }
```

Three CSVs contain 100 fictional customers, six products and 1,000 orders from 2025. Each order has one product; price and cost are fixed at the product level, in USD. The `sales` view joins the tables and calculates net revenue and gross profit.

- Net revenue = quantity × price × (1 − discount / 100)
- Gross profit = net revenue − quantity × unit cost
- Gross margin = total gross profit / total net revenue × 100
- Average order value = total net revenue / order count

## Advanced SQL analysis

| Analysis | SQL technique | Query | Output |
|---|---|---|---|
| Monthly trends | CTE, LAG, rolling AVG | [SQL](advanced/queries/01_monthly_trends.sql) | [CSV](advanced/results/01_monthly_trends.csv) |
| Region/category | RANK, partitioned SUM | [SQL](advanced/queries/02_region_category.sql) | [CSV](advanced/results/02_region_category.csv) |
| Customer RFM | NTILE, date math, CASE | [SQL](advanced/queries/03_customer_rfm.sql) | [CSV](advanced/results/03_customer_rfm.csv) |
| Product economics | Ranking, contribution share | [SQL](advanced/queries/04_product_profitability.sql) | [CSV](advanced/results/04_product_profitability.csv) |
| Discount diagnostics | Conditional aggregation | [SQL](advanced/queries/05_discount_margin.sql) | [CSV](advanced/results/05_discount_margin.csv) |
| Revenue concentration | ROW_NUMBER, cumulative SUM | [SQL](advanced/queries/06_customer_concentration.sql) | [CSV](advanced/results/06_customer_concentration.csv) |
| Data quality | UNION ALL, referential checks | [SQL](advanced/queries/07_quality_checks.sql) | [CSV](advanced/results/07_quality_checks.csv) |

RFM = recency (days since last order at 2026-01-01), frequency (order count), monetary (net revenue). Each score is a relative quartile from 1 to 4. Ties are broken by customer ID for reproducibility; segment rules are illustrative.

## Reproduce the project

**Tools:** SQLite 3.25+ (window functions), Python 3.10+, Matplotlib. DB Browser for SQLite is optional.

From the repository folder:

```bash
python scripts/build_analysis.py
python -m pip install -r requirements.txt
python scripts/build_dashboard.py
```

The database build creates `advanced/retail_analysis.db`, checks that SQL-loaded records match the three source CSVs, exports the seven query results, verifies the seven quality checks and checks SQLite database integrity. The dashboard script reads those CSV outputs.

**Without Python:** open [the included SQLite database](advanced/retail_analysis.db) in DB Browser for SQLite. Open any query from `advanced/queries/` in the Execute SQL tab and run it. The original introductory queries are in `sql/03_analysis.sql`.

## Data validation

All seven checks returned zero failures: duplicate order IDs, unmatched dimensions, invalid quantities/discounts, invalid dates, negative sales revenue, invalid prices/costs, and foreign-key violations. The data-loading script also compares all CSV records with loaded database records. The generated query results and the dashboard are included for inspection.

## Limitations

- The dataset simulates retail transactions for business performance analysis and reporting.
- Gross profit excludes operating costs, taxes and shipping; it is not net income.
- Discount analysis is observational, with no experimental control for product mix.
- RFM is a relative heuristic, not a churn prediction model.
- Monthly trends span one calendar year; seasonality cannot be established from one year.

## Project Summary

This project explores practical applications of SQL, relational
database design, business intelligence, and data visualization.

The analysis covers revenue trends, product profitability,
customer segmentation, and data quality validation to demonstrate
how retail transactions can be transformed into meaningful
business insights.
