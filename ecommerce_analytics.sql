create database ecommerce_project;
use ecommerce_project;
drop table orders_full;
CREATE TABLE orders_full (
    order_id INT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(50),
    product_id int,
    quantity float,
    sales FLOAT,
    profit FLOAT,
    category varchar (50),
    sub_category varchar(50),
    price float,
    cost FLOAT,
    customer_name varchar (50),
    segement varchar(50),
    city varchar(50),
    country varchar(50),
    ship_date date,
    delivery_date date,
    delivery_days int,
    ship_model varchar (50),
    profit_margin FLOAT,
    delivery_category varchar(50),
    order_value_segment VARCHAR(50)
);

select * from orders_full limit 10;
select count(*) from orders_full;

select count(distinct order_id) as total_orders,
sum(sales) as total_revenue,
sum(profit) as total_profit,
avg(profit_margin) as avg_profit_margin 
from orders_full;

select customer_id, sum(sales) as total_revenue
from orders_full
group by customer_id
order by total_revenue desc limit 10;

select category, sum(sales) as total_revenue,
sum(profit) as total_profit
from orders_full
group by category
order by sum(sales), sum(profit) desc ;

select delivery_category,
count(*) as total_orders,
avg(profit) as avg_profit
from orders_full
group by delivery_category
order by avg(profit) desc;

select date_format(order_date, '%Y-%m') as month,
sum(sales) as total_revenue
from orders_full
group by month
order by month;
