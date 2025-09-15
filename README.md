# Task_9
# 📊 Sales Trend Analysis Using Aggregations
## 🎯 Objective
 Perform a detailed time-based analysis of sales data using SQL
 aggregation techniques. Identify trends in monthly revenue and order volume
 to uncover peak sales periods and understand customer buying patterns over
 time..

## 🛠️ Tool Used : 

- 🐬 MySQL (SQL Workbench)

##  📂 Data Set :

- Product_retail_sales : [Product_retail_sales.csv.xlsx](https://github.com/user-attachments/files/22328842/Product_retail_sales.csv.xlsx)


## 📝 Steps Performed

- ✔ Extracted Year and Month from order_date using YEAR() and MONTH()
- ✔ Aggregated total revenue → SUM(amount)
- ✔ Counted distinct orders → COUNT(DISTINCT order_id)
- ✔ Grouped results by Year & Month
- ✔ Sorted chronologically using ORDER BY
- ✔ Filtered specific year (e.g., WHERE YEAR(order_date) = 2023)
- ✔ Identified top-performing months with ORDER BY revenue DESC LIMIT 5
- ✔ Formatted output into YYYY-MM for better readability

## Result Table :
- Table : [task_9_result_table.xlsx](https://github.com/user-attachments/files/22328884/task_9_result_table.xlsx)
