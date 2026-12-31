use tata1mg_db;

-- Q1. Total orders, delivered orders, revenue and average order value of oct 2026
select * from orders;

select Count(*) as Total_orders, 
sum(case when order_status = 'delivered' then 1 else 0 end) as Delivered_orders, 
sum(case when order_status = 'delivered' then order_value else 0 end) as Total_Revenue,
round(avg(case when order_status = 'delivered' then order_value end),2) as Average_order_value
from orders
WHERE order_datetime >= '2026-10-01' AND order_datetime < '2026-11-01';



-- Q2 Top 10 cities by total orders, % of shares of these cities to total orders
select * from cities;
select * from orders;
select * from customers;

select cities.city_name, count(orders.order_id) as Total_orders,
concat(round(count(orders.order_id)/ (select count(order_id) from orders), 2) * 100, '%') as Percentage
from cities
join customers on cities.city_id = customers.city_id
join orders on customers.customer_id = orders.customer_id
group by cities.city_name
order by Total_orders desc limit 10; 



-- Q3 For each express cities find the percent of express orders delivered after 60 mins 
select * from cities;
select * from orders;
select * from customers;

with order_time as 
(select cities.city_name, timestampdiff(minute, orders.order_datetime, orders.delivered_datetime) as Minutes_Taken
from cities join customers
using(city_id)
join orders 
using(customer_id)
where orders.delivery_type = 'Express')

select city_name, (round(sum(minutes_taken > 60)/count(minutes_taken) * 100, 2) ) late_delivery_time_pct
from order_time
group by city_name
order by late_delivery_time_pct desc;



-- Q4 Compare fever and cold sales in sept-oct 2026 with sept-oct 2025, Year to year growth
select * from orders;
select * from products;
select * from order_items;

with sales_25 as 
(select products.category, sum(order_items.quantity * order_items.unit_price) as Revenue_25
from products 
join order_items on products.product_id = order_items.product_id
join orders on order_items.order_id = orders.order_id
where orders.order_datetime >= '2025-09-01' and orders.order_datetime < '2025-11-01'
and order_items.item_status = 'Fulfilled'
and orders.order_status = 'Delivered'
and products.category = 'Fever & Cold'
group by products.category),

sales_26 as 
(select products.category, sum(order_items.quantity * order_items.unit_price) as Revenue_26
from products 
join order_items on products.product_id = order_items.product_id
join orders on order_items.order_id = orders.order_id
where orders.order_datetime >= '2026-09-01' and orders.order_datetime < '2026-11-01'
and order_items.item_status = 'Fulfilled'
and orders.order_status = 'Delivered'
and products.category = 'Fever & Cold'
group by products.category)

select sales_25.category, Revenue_25, Revenue_26,
 round(((sales_26.revenue_26 - sales_25.revenue_25) / sales_25.revenue_25) * 100 , 2) as yoy_growth
from sales_25 
join sales_26 on sales_25.category = sales_26.category;


