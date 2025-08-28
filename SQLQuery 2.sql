create database UTE;
use UTE;

select * from loki;

-- List all Unique Product Categories

select distinct category 
from loki;

with distinct_func as(
    select distinct category 
    from loki
)
select * from distinct_func ;

-- Find the Number of Unique Customers

with count_fnc as(
select distinct customer_id
from loki
)
select count(*) as "total count"
from count_fnc;

-- Get Total Sales (before discount) per product

with sales_loki as(
select top 20 product_name,
      round(sum(price_per_unit*quantity),2) as "total sales"
      from loki
      group by product_name 
)
select * from sales_loki;

-- Find all Orders made in January

select year(order_date) from loki;

with month_ds as(
select * from loki
where month(order_date) = 1
)
select * from month_ds

-- Get the first 5 Orders by Order date



-- Calculate total discount value per order

-- with dis_dd as(
   -- select order_id,
   --round(sum(quantity*price_per_unit*discount/100),2) as "total discount"
   -- rom loki
   --group by order_id
--)
--select * from dis_dd 
--order by order_id;

-- Find the number of Orders per region

with region_dd as(
    select region,
    count(order_id) as 'total count'
    from loki
    group by region
)
select * from region_dd;

-- List all orders with more than 5 items

with large_orders as(
    select count(order_id) as 'order count'
    from loki
    where quantity>5
)
select * from large_orders;

-- Get total revenue after discount

with net_rev as(
    select round(sum(quantity*price_per_unit*(1 - discount/100)),2) as 'net revenue'
    from loki
)
select * from net_rev;

-- Count number of Orders by each payment method

with pay_ord as(
    select payment_method, count(order_id) as 'total '
    from loki
    group by payment_method
)
select * from pay_ord
order by payment_method;

-- Show orders where delivery took more than 7 days

with del_na as (
    select order_id,product_id,product_name
    from loki
    where (delivery_days > 7)
)
select * from del_na;

-- Find the average delivery time per region

with avg_na as (
    select region,
    avg(delivery_days) as 'average'
    from loki
    group by region
)
select * from avg_na;

-- List all products Ordered more than 100 times in total

with pro_ord as (
   select product_name,sum(quantity) as 'total 100'
   from loki
   group by product_name
   having sum(quantity)> 100
)
select * from pro_ord
order by product_name ;

-- List the Top 3 most expensive products (per unit)

with most_exp as (
    select top 3 product_name, price_per_unit as 'top 3'
    from loki
    order by price_per_unit desc
)
select * from most_exp;

-- Calculate total sales for each category