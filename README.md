#  Sales Data Analysis Project (CSV + SQL)

##  Project Overview
This project demonstrates a complete sales data analysis workflow using CSV data, SQL database design, and advanced SQL queries.  
It focuses on extracting business insights using real-world data analysis techniques.

---

## Dataset Description
The dataset simulates a sales system containing:
- Order information
- Product details
- Customer regions
- Quantity and pricing data
- Transaction dates

### Columns:
- order_id
- product
- category
- region
- quantity
- price
- date

---

## Tools Used
- SQLite
- SQL
- CSV
- DB Browser for SQLite

---

##  SQL Skills Demonstrated

### Basic SQL
✔ SELECT  
✔ SUM, AVG, COUNT  
✔ GROUP BY  
✔ ORDER BY  
✔ HAVING  

### Advanced SQL
✔ JOIN  
✔ Subqueries  
✔ CASE statements  

---

## Example Queries

### JOIN
```sql
SELECT s.order_id, s.product, c.name, s.region
FROM sales s
JOIN customers c
ON s.region = c.region;

SELECT product,
SUM(quantity * price) AS revenue,
CASE
    WHEN SUM(quantity * price) >= 2000 THEN 'High'
    WHEN SUM(quantity * price) >= 1000 THEN 'Medium'
    ELSE 'Low'
END AS performance
FROM sales
GROUP BY product;


Author : Benjamin