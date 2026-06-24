
-- View all data
SELECT * FROM sales;

-- Total revenue
SELECT SUM(quantity * price) AS total_revenue
FROM sales;

-- Revenue by product
SELECT product, SUM(quantity * price) AS revenue
FROM sales
GROUP BY product;

-- Revenue by category
SELECT category, SUM(quantity * price) AS revenue
FROM sales
GROUP BY category;

-- Revenue by region
SELECT region, SUM(quantity * price) AS revenue
FROM sales
GROUP BY region;

-- HAVING example (filter groups)
SELECT product, SUM(quantity * price) AS revenue
FROM sales
GROUP BY product
HAVING SUM(quantity * price) > 2000;

-- ORDER BY example (top products)
SELECT product, SUM(quantity * price) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC;

-- Best region
SELECT region, SUM(quantity * price) AS revenue
FROM sales
GROUP BY region
ORDER BY revenue DESC;

-- Average order value
SELECT AVG(quantity * price) AS avg_order_value
FROM sales;

-- Count orders per category
SELECT category, COUNT(*) AS total_orders
FROM sales
GROUP BY category;