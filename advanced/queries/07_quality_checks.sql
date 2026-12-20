-- Expected result: zero failures for each check.
SELECT 'Duplicate order IDs' check_name, COUNT(*)-COUNT(DISTINCT order_id) failures FROM orders
UNION ALL SELECT 'Unmatched order dimensions', (SELECT COUNT(*) FROM orders)-(SELECT COUNT(*) FROM sales)
UNION ALL SELECT 'Invalid quantity or discount',COUNT(*) FROM orders WHERE quantity IS NULL OR quantity<=0 OR discount_pct IS NULL OR discount_pct NOT BETWEEN 0 AND 100
UNION ALL SELECT 'Invalid date',COUNT(*) FROM orders WHERE date(order_date) IS NULL OR order_date NOT BETWEEN '2025-01-01' AND '2025-12-31'
UNION ALL SELECT 'Negative sales revenue',COUNT(*) FROM sales WHERE revenue<0
UNION ALL SELECT 'Invalid product prices or costs',COUNT(*) FROM products WHERE price<0 OR cost<0
UNION ALL SELECT 'Foreign key violations',COUNT(*) FROM pragma_foreign_key_check;
