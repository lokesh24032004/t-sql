-- find total revenue per month

use UTE;
select * from loki;

with add_lk as(
select month(order_date) as 'month',
   sum (quantity * price_per_unit * ( 1 - discount / 100))
   from loki
   group by month(order_date)
)
select * from add_lk;

-- 2

with recent_order as (
    select order_date from loki
    where order_date >= DATEADD(month,-3, cast(getdate() as date))
),
region_sale as (
      select region,
      sum(quantity*price_per_unit) as 'total sales'
      from loki
      group by region
)
select * from region_sale,recent_order;

-- 3

with add_lp as(
    select customer_id,
    sum(quantity*price_per_unit*(1-discount /100)) as total_spending
    from loki
    group by customer_id
)
select top 5 * from add_lp
order by total_spending desc;

-- 4

with avg_dis as (
    select category,
    round(avg(discount),2) as avg_discount
    from loki
    group by category
)
select * from avg_dis;

-- 5

with cus_ord as(
   select customer_id,
   count(*) as cus_order
   from loki
   group by  customer_id
)
select * from cus_ord
where cus_order > 5
order by cus_order desc;

-- 6

with pro_id as (
    select product_name,
    sum(quantity * price_per_unit *(1 - discount /100)) as rev,
    sum(quantity * price_per_unit * discount /100 ) total_disc
    from loki
    group by product_name
)
select product_name,
       ROUND((rev-total_disc),2) as profit from pro_id;

-- 8

with top_product as (
    select top 1 product_id,product_name
    from loki
    group by product_id,product_name
),
revenue_month as (
    select product_name,format(order_date, 'yyyy-MM-01') as dates,
    sum(quantity*price_per_unit) total_revenue
    from loki
    group by product_name,format(order_date, 'yyyy-MM-01')
    -- where product_id=(select product_id from top_product)
)
select * from revenue_month,top_product;

-- 9

with del_dur as(
    select delivery_days, count(*) as duration
    from loki
    group by delivery_days
)
select top 1 * from del_dur
order by duration desc;

-- 10 

with avg_roud as (
     select customer_id,
     sum (quantity * price_per_unit * (1 - discount /100)) tot_val,
     count(distinct order_id) tot_cou
     from loki
     group by customer_id
)
 select customer_id,
    ROUND((tot_val /tot_cou),2) as total_count
from avg_roud;

-- 12

with pro_cus as (
    select product_name,
    count(distinct customer_id) as unique_order
    from loki
    group by product_name
    having count(distinct customer_id) > 50
)
select * from pro_cus
order by unique_order desc;

-- 13

with dal_ord as (
    select order_date, count(*) as tot_ord
    from loki
    group by order_date
)
select * from dal_ord
order by tot_ord desc;

-- 15

with cat_rev as(
    select category,
    sum(quantity*price_per_unit * (1 - discount / 100)) as revenu_total
    from loki
    group by category
)
select top 3 * from cat_rev
order by revenu_total desc;

-- 16

with chu_cus as (
    select customer_id,
    max(order_date) as last_order
    from loki
    group by customer_id
)
select * from  chu_cus
where last_order < CURRENT_DATE - '6 months';

-- 18

with chu_cus as (
    select customer_id,
    max(order_date) as last_order
    from loki
    group by customer_id
    having max(order_date) < current_date - '6 month'
)
select * from  chu_cus;