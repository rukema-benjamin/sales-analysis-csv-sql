#  Sales Data Analysis Project (CSV + SQL)

## Project Overview
This project analyzes sales data using **CSV, Excel concepts, and SQL queries**.  
It focuses on understanding business performance through data aggregation and analysis.

---

## Dataset
- Source: CSV file (sales.csv)
- Columns:
  - order_id
  - product
  - category
  - region
  - quantity
  - price
  - date

---

## Tools Used
- SQLite (Database)
- SQL (Data Analysis)
- CSV (Data source)

---

##  Key SQL Skills Demonstrated

✔ SELECT queries  
✔ SUM (Revenue calculation)  
✔ AVG (Average order value)  
✔ COUNT (Order frequency)  
✔ GROUP BY (Category & region analysis)  
✔ HAVING (Filtering grouped data)  
✔ ORDER BY (Ranking results)

---

## Key Insights

- Total revenue was calculated using quantity × price  
- Electronics category generates high revenue  
- Some products perform better in specific regions  
- Top-selling products were identified using ranking queries  

---

##  Example Queries

```sql
SELECT product, SUM(quantity * price) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC;

Author : Benjamin 