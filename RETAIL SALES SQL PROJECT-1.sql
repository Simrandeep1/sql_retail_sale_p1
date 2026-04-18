
--RETAIL SALES SQL PROJECT-1

DROP TABLE IF EXISTS retail_sales;
--CREATE DATABASE sql_project_p1
CREATE TABLE retail_sales(
              transactions_id INT  PRIMARY KEY,
               sale_date  DATE,
                sale_time  TIME,
               customer_id	INT,
                 gender	VARCHAR(15),
                   age	INT,
                 category	VARCHAR(15),
                 quantiy	INT,
            price_per_unit	FLOAT,
                 cogs	FLOAT,
              total_sale  FLOAT
);

INSERT INTO dbo.retail_sales SELECT * FROM [dbo].[SQL - Retail Sales Analysis_utf (in)];
DROP TABLE [dbo].[SQL - Retail Sales Analysis_utf (in)]


SELECT COUNT(*) FROM retail_sales;
SELECT * FROM retail_sales WHERE transactions_id is NULL;

SELECT * FROM retail_sales WHERE sale_date is NULL;

SELECT * FROM retail_sales WHERE sale_time is NULL;

--DATA CLEANING --

SELECT * FROM retail_sales 
WHERE  
transactions_id is NULL
OR 
sale_date is NULL
OR
sale_time is NULL
OR
customer_id is NULL
OR
gender is NULL
OR
age is NULL
OR
category is NULL
OR
quantiy is NULL
OR
price_per_unit is NULL
OR
cogs is NULL
OR
total_sale is NULL;

DELETE FROM retail_sales
WHERE 
transactions_id is NULL
OR 
sale_date is NULL
OR
sale_time is NULL
OR
customer_id is NULL
OR
gender is NULL
OR
age is NULL
OR
category is NULL
OR
quantiy is NULL
OR
price_per_unit is NULL
OR
cogs is NULL
OR
total_sale is NULL;
SELECT COUNT(*) FROM retail_sales;

--DATA EXPLORATION
How many sales we have?
SELECT COUNT(*) as total_sale FROM retail_sales;

HOW many unique customer we have?
SELECT COUNT( DISTINCT customer_id) as total_sale FROM retail_sales;  --1987(duplicate) and 155 when we used DISTINCT

How many categories we ahave?   
SELECT COUNT(DISTINCT category) as total_sale FROM retail_sales; --total 3--

SELECT DISTINCT category FROM retail_sales; --beauty,electronics,clothing

--DATA ANALYSIS & BUSINESS KEY PROBLEMS& ANSWERS
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

--Q1 Write a SQL query to retrieve all colums from sales made on '2022-11-05'
SELECT * FROM retail_sales WHERE sale_date='2022-11-05'  --11 sales

--Q2 Write a SQL query to retrieve all transactions where the cateogory is 'clothing' and the quantity is sold more than 4 in the month of NOV 2022
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
AND LEFT(sale_date, 7) = '2022-11'
AND quantiy>=4;

/*CONVERT(data_type, column_name, style_code)
LEFT(column_name, 7)
RIGHT(column_name, 7)*/
SELECT sale_date ,CONVERT(VARCHAR, sale_date, 23),LEFT(CONVERT(VARCHAR, sale_date, 23), 7), LEFT(sale_date, 7) FROM retail_sales;
--Q3  Write a SQL query to calculate the total_sales for each category
SELECT 
category,
SUM(total_sale) as net_sale, --use group by clause
COUNT( * ) as total_orders FROM retail_sales GROUP BY category

--Q4 Write a SQL query to find the average age of customers who purchased the items from the beauty'' category
SELECT AVG(age) as avg_age
FROM retail_sales WHERE category='Beauty';

--Q5 Write SQL query to find all transactions where the total_sale is more than 1000.
SELECT * FROM retail_sales WHERE total_sale>=1000

--Q6  Write SQL query to find total number of transactions (transaction_id) made by each gender in each category
SELECT category,gender,
COUNT(*) as total_trans FROM retail_sales
GROUP BY category, gender


--Q7 Write a SQL query to calculate the avaerage sale for each month. find out best selling  month in each year.

 SELECT --Step 7️ Final SELECT shows result
       year,
       month,
       avg_sale
FROM 
(    
    SELECT 
        YEAR(sale_date) AS year,
        MONTH(sale_date) AS month,
        AVG(total_sale) AS avg_sale, --Step 3️ Calculate average sale per group     
        RANK() OVER(
            PARTITION BY YEAR(sale_date) 
            ORDER BY AVG(total_sale) DESC
        ) AS rank  --Step 4️ Apply RANK() window function
    FROM retail_sales --Step 1️ Read data from table
    GROUP BY YEAR(sale_date), MONTH(sale_date)  --Step 2️ Group data by year and month
) AS t1  --Step 5️ Store result temporarily as table t1
WHERE rank = 1; --Step 6️ Filter only top-ranked months
/*Interview Tip (important difference)
Function	Works in
EXTRACT()	PostgreSQL / Oracle
YEAR()	SQL Server
MONTH()	SQL Server
TO_CHAR()	PostgreSQL / Oracle
FORMAT()	SQL Server

Meaning:

Divide data year-wise
Inside each year
Rank months based on highest average sales*/



--Q8  Write a SQL query to find top 5 customers based on the highest total sales
/*SELECT customer_id,
SUM(total_sale) as total sales
FROM retail_sales
 group BY customer_id 
 ORDER BY total_sale DESC
 LIMIT 5   ( Your query shows an error because LIMIT is not supported in SQL Server Management Studio (SSMS).
LIMIT works in MySQL / PostgreSQL, but in SQL Server you must use TOP instead).*/


 SELECT TOP 5
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC;

--Q9  Write a SQL query to find the number of unique customers who purchased items for each category
SELECT category, COUNT(DISTINCT customer_id) as cnt_unique_cs
FROM retail_sales GROUP BY category;


--Q10  Write a SQL query to craete each shift and number of orders(Example morning <=12, Afternoon between 12 & 17, evening>17)
/*SELECT *,
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END as shift
FROM retail_sales    -— SQL Server does NOT support EXTRACT().
Instead, use DATEPART() to extract the hour from a time column.*/

/*A Common Table Expression (CTE) is a temporary, named result set in SQL that you can reference within a single SELECT, INSERT, UPDATE, or DELETE statement.
It acts as a "virtual table" that exists only during the execution of that specific query.*/ 

WITH hourly_sale   --Step 1: What WITH hourly_sale AS (...) means
AS
(
SELECT *, --Step 2: Inside the CTE
    CASE
        WHEN DATEPART(HOUR, sale_time) < 12 THEN 'Morning'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift
FROM retail_sales
)
SELECT   --Step 3: Second query uses the CTE
    shift,
    COUNT(*) as total_orders    --Step 4: Count number of orders per shift
FROM hourly_sale
GROUP BY shift

/*Step 1: What WITH hourly_sale AS (...) means

This creates a temporary result table (called a CTE) named:
hourly_sale
Think of it like:
Create a temporary table with an extra column called shift
It exists only during execution of this query.
Why use a CTE here?
Instead of writing everything in one query like:
SELECT
CASE ...
COUNT(*)

CTE makes the query:

✅ cleaner
✅ easier to read
✅ reusable in larger queries
✅ interview-friendly SQL style
/*Where:
part = what you want to extract (YEAR, MONTH, DAY, HOUR, etc.)
column_name = date/time column (like sale_date, sale_time) 
We use DATEPART() in SQL Server to extract a specific part of a date or time value — like year, month, day, hour, minute, or second from a datetime column.

Since you’re working in SQL Server Management Studio (SSMS) with the retail_sales dataset, this function is very useful when analyzing sales by time periods*/
--END OF PROJECT--