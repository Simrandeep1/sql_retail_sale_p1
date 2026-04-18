Retail Sales SQL Project-1
TOOL:(SQL SERVER MANAGEMENT STUDIO)
Project Overview
Project Title: Retail Sales SQL Project

Database Name: sql_project_p1
This project demonstrates basic SQL skills that are commonly used by data analysts to explore, clean, and analyze retail sales data. The project includes creating a retail sales database, performing data cleaning, conducting exploratory data analysis (EDA), and answering business-related questions using SQL queries.
This project is suitable for beginners who want to strengthen their SQL knowledge and gain practical experience working with real-world sales data.

Project Objectives (Explained Step by Step):
Step 1: Set Up the Retail Sales Database

First, create a database named:

CREATE DATABASE p1_retail_db;

Then:

Create a table (example: retail_sales)
Import the dataset into the table
Verify the data is loaded correctly

Example:

SELECT * FROM retail_sales;

This step ensures your dataset is ready for analysis.

Step 2: Perform Data Cleaning

Data cleaning improves accuracy before analysis.

Check for missing (NULL) values:

SELECT *
FROM retail_sales
WHERE transaction_id IS NULL
OR sale_date IS NULL
OR total_sale IS NULL;

If missing records exist, remove them:

DELETE FROM retail_sales
WHERE transaction_id IS NULL;

You can repeat this process for other columns if needed.
This step ensures your dataset is reliable.


Step 3: Perform Exploratory Data Analysis (EDA)

EDA helps you understand the structure and patterns in the dataset.

Examples:

View total number of records
SELECT COUNT(*) FROM retail_sales;
View different product categories
SELECT DISTINCT category
FROM retail_sales;
Find minimum and maximum sales
SELECT
MIN(total_sale),
MAX(total_sale)
FROM retail_sales;

This step helps you understand trends and data distribution.
Step 4: Perform Business Analysis Using SQL Queries

Now answer business-related questions.

Example 1: Total sales per category

SELECT category, SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY category;

Example 2: Best selling month

SELECT
MONTH(sale_date) AS month,
SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY MONTH(sale_date)
ORDER BY total_sales DESC;
Example 3: Top customers based on spending

SELECT customer_id,
SUM(total_sale) AS total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC;

This step helps generate business insights from the dataset.


Project Structure
1. Database Setup

Database Creation:
The first step in this project is to create a database named sql_project_p1. This database is used to store all the retail sales data required for analysis during the project.

Table Creation:
After creating the database, a table called retail_sales is created to store the sales records. This table includes important columns such as transaction ID, sale date, sale time, customer ID, gender, age, product category, quantity sold, price per unit, cost of goods sold (COGS), and total sale amount. These columns help organize the dataset properly and support accurate analysis using SQL queries.

RETAIL SALES SQL PROJECT-1

DROP TABLE IF EXISTS retail_sales;
--CREATE DATABASE sql_project_p1
CREATE TABLE retail_sales
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,	
    sale_time TIME,
    customer_id INT,	
    gender VARCHAR(10),
    age INT,
    category VARCHAR(35),
    quantity INT,
    price_per_unit FLOAT,	
    cogs FLOAT,
    total_sale FLOAT
);

2. Steps to Import an Excel / Flat File into a SQL Database (SQL Server)
Open SQL Server Management Studio (SSMS) and connect to your server.
Go to the database you have already created.
Right-click the database, then select
Tasks → Import Flat File.
Browse and select the file from its saved location on your computer.
Click Next to continue.
In the next step, review and modify the table structure if needed, such as:
Data types
Allow NULL values
Constraints (if required)
After making the necessary changes, click Finish to complete the import process.
Refresh the database to confirm that the new table has been created successfully.
If required, insert values into the destination table from the source table using an SQL query like:

INSERT INTO destination_table
SELECT * 
FROM source_table;

4. Data Exploration & Cleaning
5. Data Cleaning
First, check whether the dataset contains any missing (NULL) values in important columns. Missing values can affect the accuracy of the analysis, so they must be identified and removed.
Check for NULL values
SELECT * FROM retail_sales 
WHERE  
transactions_id IS NULL
OR 
sale_date IS NULL
OR
sale_time IS NULL
OR
customer_id IS NULL
OR
gender IS NULL
OR
age IS NULL
OR
category IS NULL
OR
quantiy IS NULL
OR
price_per_unit IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL;

Remove records with NULL values
DELETE FROM retail_sales
WHERE 
transactions_id IS NULL
OR 
sale_date IS NULL
OR
sale_time IS NULL
OR
customer_id IS NULL
OR
gender IS NULL
OR
age IS NULL
OR
category IS NULL
OR
quantiy IS NULL
OR
price_per_unit IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL;
Verify the total number of remaining records
SELECT COUNT(*) FROM retail_sales;

This confirms the dataset is clean and ready for analysis.


Data Exploration
After cleaning the dataset, the next step is to explore the data to understand its structure and contents.

1. Total number of sales records
SELECT COUNT(*) AS total_sale FROM retail_sales;

This query shows the total number of transactions in the dataset.

2. Total number of unique customers
SELECT COUNT(DISTINCT customer_id) AS total_sale FROM retail_sales;

This query counts how many different customers made purchases.
There are duplicate customer IDs in the dataset, but using DISTINCT returns only unique customers.
3. Total number of product categories
SELECT COUNT(DISTINCT category) AS total_sale FROM retail_sales;

This query shows how many different product categories exist in the dataset.
Result: 3 categories

4. List of product categories
SELECT DISTINCT category FROM retail_sales;

The dataset contains the following categories:

3. Data Analysis & Business Key Questions and Answers

Beauty
Electronics
Clothing

3. Data Analysis & Business Key Questions and Answers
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
