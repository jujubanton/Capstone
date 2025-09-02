CREATE DATABASE Retail_Sales;

USE Retail_Sales;

CREATE TABLE sales(
transactions_id INT,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR(255),
age INT,
category VARCHAR(255),
quantity INT,
price_per_unit INT,
cogs DECIMAL(10,2),
total_sale INT
);

# (3i) Write a SQL query to retrieve all columns for sales made on '2022-11-05'
SELECT *
FROM sales
WHERE sale_date = '2022-11-05';

# ii. Write a SQL query to retrieve all transactions where the categoryis 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
SELECT *
FROM sales 
WHERE category = 'clothing'
AND quantity > 4
AND sale_date >= '2022-11-01'
AND sale_date < '2022-12-01';

# iii. Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT
gender,
category,
COUNT(total_sale) AS total_sales
FROM sales
GROUP BY gender,category
ORDER BY gender,category;

# iv Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT 
AVG(age)
FROM Sales
WHERE category = 'Beauty';

# v Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT *
FROM sales
WHERE total_sale > 1000;

# vi Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT 
gender,
category,
COUNT(transactions_id) AS total_number_of_transactions
FROM sales 
GROUP BY gender,category
ORDER BY gender,category;

# vii Write a SQL query to calculate the average sale for each month. Find out best-selling month in each year
SELECT 
    YEAR(sale_date) AS sale_year,
    MONTH(sale_date) AS sale_month,
    AVG(total_sale) AS avg_monthly_sale
FROM sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sale_year, sale_month;


# viii Write a SQL query to find the top 5 customers based on the highest total sales.
SELECT 
customer_id,
SUM(total_sale) AS total_sales
FROM sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

# ix Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT
category,
COUNT(DISTINCT customer_id) AS unique_customers
FROM sales
GROUP BY category
ORDER BY category;

# x Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
SELECT
    CASE
        WHEN HOUR(sale_time) < 12 THEN 'Morning'
        WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(transactions_id) AS number_of_orders
FROM sales
GROUP BY shift
ORDER BY shift;
