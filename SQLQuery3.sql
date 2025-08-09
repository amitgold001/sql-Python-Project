select * from orders_data;

-- Write a Sql queary to list all the distinct cities where orders have been shipped 
select distinct city from orders_data;

-- Calculate the total selling price and Profilt for all the orders 
select [Order Id], sum(quantity*Unit_Selling_Price) as 'Total Selling Price',
cast(sum(quantity*unit_profit) as decimal(10,2)) as 'Total Profit';

From order_data
group by [order ID]
order by [Total Profit] desc;

SELECT
    SUM(Quantity * [List Price]) AS Total_Selling_Price,
    SUM(( [List Price] - [cost price] ) * Quantity) AS Total_Profit
FROM
    orders_data;

-- Write a queary to find all orders from the Technology category
-- That were shipped using 'Secound class' ship model, order by order date.
select [Order Id], [Order Date]
from orders_data
where category = 'Technology' and [Ship Mode] = 'Second Class'
order by [order date]

--- write a queary to find the avarage order value 
select CAST(avg(quantity * unit_selling_price) as decimal(10,2)) as AOV
from orders_data;

-- Find the city with the highest Total quantity of Product orders.
select [order id], region, quantity as 'Total_Quantity',
DENSE_RANK() over (partition by region order by Quantity desc) as rnk
from orders_data
order by Region, rnk;

-- find the city with the highest total quantity of products ordered.
select top 1 city, sum(quantity) as 'Total Quantity'
from orders_data
group by city order by [Total Quantity] desc;

-- Write a SQL qunatity to List all the orders places in First quater of any years( January to March ) , Include the Total cost for theses orders.
select [order id], [order date], month([order date]) as month from orders_data;
--

select [Order Id], sum(Quantity*unit_selling_price) as 'Total Value'
from orders_data
where MONTH([order date]) in (1,2,3)
group by [Order Id]
order by [Total Value] desc;

select * from orders_data;

--Q1 Find top 10 highest profile generating produts 


select top 10 [product id], sum([Total_Profit]) as profit
from [orders_data]
group by [product id]
order by profit desc 

;
-- > Using Window Function .
with cte as (
select [product id], sum([Total_Profit]) as profit
, dense_rank() over (order by sum([Total_Profit]) desc) as rn
from orders_data
group by [Product Id]
)
select [Product Id], Profit
from cte where rn<=10


-- Now Top 3 Highest Product  Selling Products in each region/sales.
-- Find the top 3 highest selling products in each reasion 

;
with cte as(
select region, [product id], sum(quantity*Unit_selling_Price) as sales,
ROW_NUMBER() over(partition by region order by sum(quantity*Unit_selling_Price) desc) as rn
from [orders_data]
group by Region, [Product Id])
select * from cte where rn<=3;

-- Find month over group camparision for 2022 and 2013 sales eg : jan 2022 vs jan 2023
;
with cte as(
select YEAR([order date]) as order_year,month([order date]) as order_month,
sum(quantity*Unit_selling_price) as sales
from orders_data
group by year([order date]),month([Order Date])
)
select order_month,
ROUND(sum(case when order_year=2022 then sales else 0 end),2) as sales_2022,
ROUND(sum(case when order_year=2023 then sales else 0 end),2) as salas_2023
from cte
group by order_month
order by order_month


-- now we can also calculate % of growth

-- For each category which month had highest salaes 


with cte as (
select category, format([order date],'yyyy-MM') as order_year_month
, sum(quantity*Unit_selling_price) as sales,
row_number() over(partition by category order by sum(quantity*Unit_selling_price) desc) as rn
from orders_data
group by category,format([order date],'yyyy-MM')
--order by category,format(order_date,'yyyyMM')
)
select category as Category, order_year_month as 'Order Year-Month', sales as [Total Sales]
from cte
where rn=1

select * from orders_data;

-- which 