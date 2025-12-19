--------------------------------------
--2.1
--------------------------------------
select *
from production.products
where list_price >= 1000;

--------------------------------------
--2.2
--------------------------------------
select *
from sales.customers
where state in ('NY','CA');

--------------------------------------
--2.3
--------------------------------------
select *
from sales.orders
where order_date between '2022-1-1' and '2022-12-31';

--------------------------------------
--2.4
--------------------------------------
select * 
from sales.customers
where email like '%@gmail.com';

--------------------------------------
--2.5
--------------------------------------
select *
from sales.staffs
where active = 0;
-------------------------------------
--2.6
--------------------------------------
select top 5 product_name, list_price
from production.products
order by 1/list_price ;


--------------------------------------
--2.7
--------------------------------------
select top 10 *
from sales.orders
order by order_date

--------------------------------------
--2.8
--------------------------------------

--------------------------------------
--2.9
--------------------------------------
select * 
from sales.customers
where phone is null;
--------------------------------------
--2.10
--------------------------------------
select *
from sales.staffs
where manager_id is not null;
--------------------------------------
--2.11
--------------------------------------
select category_id, count(*) as no_of_products
from production.products
group by category_id
order by category_id
--------------------------------------
--2.12
--------------------------------------
select state, count(*) as no_of_customers
from sales.customers
group by state;
--------------------------------------
--2.13
--------------------------------------
select avg(list_price)
from production.products
group by brand_id;

--------------------------------------
--2.14
--------------------------------------	
select count(order_id) as no_of_orders
from sales.orders
group by staff_id
--------------------------------------
--2.15
--------------------------------------
select category_id, count(*) as total_products
from production.products
group by category_id
having count(*) > 2
order by category_id;
--------------------------------------
--2.16
--------------------------------------
select *
from production.products
where list_price between 500 and 1500;
--------------------------------------
--2.17
--------------------------------------
select *
from sales.customers
where city LIKE 'S%';
--------------------------------------
--2.18
--------------------------------------
select order_id 
from sales.orders
where order_status in (2 , 4);
--------------------------------------
--2.19
--------------------------------------
select product_name
from production.products
where category_id in (1 , 2 , 3);
--------------------------------------
--2.20

--------------------------------------
select *
from sales.staff
where staff_id = 1
or phone is null;
