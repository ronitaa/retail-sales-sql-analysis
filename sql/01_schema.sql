PRAGMA foreign_keys=ON;
CREATE TABLE products(product_id INTEGER PRIMARY KEY, name TEXT NOT NULL, category TEXT NOT NULL, price INTEGER NOT NULL, cost INTEGER NOT NULL);
CREATE TABLE customers(customer_id INTEGER PRIMARY KEY, region TEXT NOT NULL);
CREATE TABLE orders(order_id INTEGER PRIMARY KEY, order_date TEXT NOT NULL, customer_id INTEGER REFERENCES customers, product_id INTEGER REFERENCES products, quantity INTEGER CHECK(quantity>0), discount_pct INTEGER CHECK(discount_pct BETWEEN 0 AND 100));
CREATE VIEW sales AS SELECT o.*,p.name,p.category,c.region, quantity*price*(100-discount_pct)/100.0 AS revenue, quantity*(price*(100-discount_pct)/100.0-cost) AS profit FROM orders o JOIN products p USING(product_id) JOIN customers c USING(customer_id);
