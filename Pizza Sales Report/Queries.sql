select * from pizza_sales;

-- req 1
select sum(total_price) as 'Total revenue'
from pizza_sales;

-- Req 2
select sum(total_price)/count(distinct order_id) as 'Average Order Values'
from pizza_sales;

-- Req 3
select sum(quantity) as 'Total Quantity'
from pizza_sales;

-- Req 4
select count(distinct order_id) as 'Total Orders'
from pizza_sales;

-- Req 5
select cast(cast(sum(quantity) as decimal(10,2)) / 
			cast(count( distinct order_id) as decimal(10,2)) 
			as decimal(10,2))
from pizza_sales;

-- Chart Requirements
select datename(dw, order_date) as order_day, count(distinct order_id) as Total_Orders
from pizza_sales
group by datename(dw,order_date);

-- Req 2
select datename(month, order_date) as Month_Name, count(distinct order_id) as Total_Orders
from pizza_sales
group by datename(month, order_date);

-- Req 3
select pizza_category, sum(total_price)*100/
				(select sum(total_price) from pizza_sales where month(order_date)=1) 
				 as 'Total Sales'
from pizza_sales
where month(order_date)=1  -- To get monthly report
group by pizza_category;


-- Req 4
select pizza_size, sum(total_price)*100/
				(select sum(total_price) from pizza_sales ) 
				 as 'Total Sales %'
from pizza_sales
group by pizza_size
order by [Total Sales %] desc;
 
 -- Req 6
 select top 5 pizza_name, sum(quantity) as 'Total Quantity'
 from pizza_sales
 group by pizza_name
 order by [Total Quantity] asc;
