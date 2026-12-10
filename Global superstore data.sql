use superstore;
SELECT 
SUM(Sales) AS total_sales,  
SUM(Profit) AS total_profit 
FROM global_superstore;


##Category and Sub-Category Performance
##Question: 1 Find total sales, total quantity, and total profit for each product category and sub-category. 

select Category, `Sub-Category`,
sum(sales) as total_sales,
sum(profit) as total_profit,
sum(quantity) as total_quantity
from global_superstore
group by Category, `Sub-Category`;

##Region-Wise and State-Wise Performance##
##Question:2 Find total sales and total profit for each region and state.##

SELECT 
region, state,
sum(sales) as total_sales,sum(profit) as total_profit
from global_superstore
group by region, state order by total_sales desc;

##Customer-Wise Sales and Profit Analysis
#Question 3: Find customers who have placed more than one distinct order and show their total sales and profit.

SELECT 
`Customer ID`, `Customer Name`,
sum(sales) as total_sales, sum(profit) as total_profit,
count(distinct `order id`) as total_orders from global_superstore
group by `Customer ID` , `Customer Name` limit 10;

##Customer Name Search
##Question 4: Find customers whose names start with the letter A,along with their sales.

SELECT
`Customer Name`, state
from global_superstore
where `Customer Name` like 'A%';

##Product Performance Analysis
##Question 5: Find product records where sales are greater than 500 or profit is greater than 100.
 SELECT
 `product Name` , sales, profit
 from global_superstore
 where sales > 500 or profit > 100;
 

##Country with the Highest Sales
##Question 6: Find the top 10 countries that has generated the highest total sales.
SELECT 
country, 
sum(sales) as total_sales from global_superstore
group by country order by total_sales desc 
limit 10;

##Repeat Customer Analysis
##Question 7: Find customers who have placed more than one unique order.
SELECT 
`customer Name`, 
count(distinct `order ID`) as total_orders
from global_superstore
group by  `Customer Name` having count(distinct `order ID`) >1;

##Country with the Highest Sales
##Question 8: Find the country that has generated the highest total sales.
SELECT
Country , sales 
from global_superstore
where sales = (select max(sales) from global_superstore);

##Sales Range Analysis
##Question 9: Which product orders have sales between 500 and 2,000 and belong to the Technology category?

SELECT 
`Product Name` , sales , category
from global_superstore
where sales between 500 and 2000
and category = "Technology";

##Customer and Order Details Using JOIN
##Question 10: Which customers have placed orders with sales greater than 1,000?
SELECT distinct
c.`customer ID`, c.`customer name`, o.`order ID` ,
o.sales
from global_superstore as c
inner join global_superstore as o
on c.`customer ID`= o.`customer ID`
where o.sales > 1000;

##Question 11: Display unique customer names and their segment.
SELECT distinct
c.`customer name` ,
s.segment
from global_superstore as c
inner join global_superstore as s
on c.`customer ID` = s.`customer ID`;

##Sales Analysis
##Question 12: Find products whose sales are greater than the average sales of all records.
SELECT
`product name` , sales
from global_superstore where sales > (select avg(sales) from global_superstore)
order by sales  desc;

##Profit Analysis
##Question 13: Find products whose profit is greater than the average profit of all records.
create view high_profit_products as 
select 
`product name` ,
profit
from global_superstore
where profit > (
select avg(profit) from global_superstore
);
SELECT * FROM high_profit_products;

##Customer wise order count
##Question 14: Display each customer's ID, name, and the total number of unique orders placed by them.    
    SELECT
    c.`Customer ID`,
    c.`Customer Name`,
    o.total_orders
FROM
    (SELECT DISTINCT `Customer ID`, `Customer Name`
     FROM global_superstore) AS c
LEFT JOIN
    (SELECT `Customer ID`,
            COUNT(DISTINCT `Order ID`) AS total_orders
     FROM global_superstore
     GROUP BY `Customer ID`) AS o
ON c.`Customer ID` = o.`Customer ID`
limit 10;


##Sales Analysis by Segment
##Question 15: Display the total sales and total profit for each customer segment.
select 
segment,
sum(sales) as total_sales
from global_superstore
group by segment;
select * from global_superstore;

##Customer Sales Ranking
##Question16: Rank customers based on their total sales, from highest to lowest.
SELECT
    `Customer ID`,
    `Customer Name`,
    SUM(Sales) AS total_sales,
    DENSE_RANK() OVER (ORDER BY SUM(Sales) DESC) AS sales_rank
FROM global_superstore
GROUP BY `Customer ID`, `Customer Name`;


##Region-wise Sales Ranking
##Question 17: Rank each order based on sales within its region.
SELECT 
    region,`Order ID`,Sales,
dense_RANK() OVER (PARTITION BY region ORDER BY Sales DESC) AS sales_rank    
FROM global_superstore;

##Highest Sales in Each Region
##Question 18: Display each order's sales along with the highest sales recorded in its region.
SELECT 
    Region,
    `Order ID`,
    Sales,
    MAX(Sales) OVER (
        PARTITION BY Region
    ) AS highest_region_sales
FROM global_superstore;

##Question 19: Create a view to display products that generated a profit.
CREATE VIEW profitable_products AS
SELECT
`Product Name`, Category, Sales, Profit
FROM global_superstore
WHERE Profit > 0;
SELECT * FROM profitable_products;
