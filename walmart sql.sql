use walmart_db;
select * from walmart;

select count(*) from walmart; 

select distinct(payment_method) 
from walmart;

select payment_method, count(*) as total
from walmart
group by payment_method;

select count(distinct branch)
from walmart;

#BUSSINESS PROBLEMS
# 01. Find different payment methods and number of transaction, number of quantity sold.
select * from walmart;
select payment_method, count(*) as total_transaction,
sum(quantity) as total_qty_sold 
from walmart 
group by payment_method;

# 02. Identify the highest-rated category in each branch, displaying the branch, category avg rating
select branch, category, avg(rating) as avg_rating,
rank() over(partition by branch order by avg(rating) desc) as rk
from walmart
group by branch, category;

# 03. Identify the busiest day for each branch based on the number of transictions.
WITH day_transactions AS (
    SELECT
        branch,
        DAYNAME(STR_TO_DATE(date,'%d/%m/%Y')) AS day_name,
        COUNT(*) AS no_transactions,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY COUNT(*) DESC
        ) AS rnk
    FROM walmart
    GROUP BY branch, DAYNAME(STR_TO_DATE(date,'%d/%m/%Y'))
)

SELECT
    branch,
    day_name,
    no_transactions
FROM day_transactions
WHERE rnk = 1;

# 04. Find the top 5 branches by sales.
select Branch,
       SUM(unit_price*quantity) AS total_sales
from walmart
group by Branch
order by total_sales DESC
LIMIT 5;

# 05. Find customers who gave ratings above the overall average.
select *
from walmart
where rating >
(
select avg(rating)
from walmart
);

# 06. Rank branches based on total sales.
select Branch,
       sum(unit_price*quantity) total_sales,
       rank() over(order by sum(unit_price*quantity) desc) sales_rank
from walmart
group by Branch;

# 07. Find the top-selling category in every branch.
WITH cte AS
(
select Branch,
       category,
       sum(quantity) qty,
       rank() over(partition by Branch order by sum(quantity) DESC) rnk
FROM walmart
group by Branch,category
)

select *
from cte
where rnk=1;

# 08. Find branches where average rating is above the company average.
select Branch,
       AVG(rating) avg_rating
from  walmart
group by Branch
having avg(rating)>
(
select avg(rating)
from walmart
);

# 09. Find the top 3 cities based on revenue.
select City,
       SUM(unit_price*quantity) revenue
from walmart
group by City
order by revenue desc
limit 3;









