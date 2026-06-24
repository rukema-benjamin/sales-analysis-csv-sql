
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

-- JOIN: Sales with Customers
SELECT 
    s.order_id,
    s.product,
    s.quantity,
    s.price,
    c.name AS customer_name,
    c.region
FROM sales s
JOIN customers c
ON s.region = c.region;

-- Subquery: Products above average revenue
SELECT product, revenue
FROM (
    SELECT product, SUM(quantity * price) AS revenue
    FROM sales
    GROUP BY product
)
WHERE revenue > (
    SELECT AVG(quantity * price) FROM sales
);

-- CASE: Product performance classification
SELECT 
    product,
    SUM(quantity * price) AS revenue,
    CASE
        WHEN SUM(quantity * price) >= 2000 THEN 'High Performer'
        WHEN SUM(quantity * price) >= 1000 THEN 'Medium Performer'
        ELSE 'Low Performer'
    END AS performance_level
FROM sales
GROUP BY product;

-- CASE: Region performance
SELECT 
    region,
    SUM(quantity * price) AS revenue,
    CASE
        WHEN SUM(quantity * price) > 3000 THEN 'Excellent'
        WHEN SUM(quantity * price) > 1500 THEN 'Good'
        ELSE 'Weak'
    END AS region_status
FROM sales
GROUP BY region;

