#pizza-sales---SQL project


create database orders;
use orders;
create table orders1(
orders_id int not null primary key,
order_date date not null ,
order_time time not null
);

create table orde_deatails (
order_deatails_id int not null primary key,
order_id int not null,
pizza_id text not null,
quantity int not null
);

	
select * from pizzas;  
select * from pizza_types;
select * from orders1;
select * from orde_deatails;	

#QUESTIONS?
#Retrieve the total number of orders placed.
SELECT COUNT(orders_id) from orders1;

#Calculate the total revenue generated from pizza sales.
SELECT 
round(SUM(orde_deatails.quantity * pizzas.price),2)as total_sales
from orde_deatails join pizzas
on pizzas.pizza_id = orde_deatails.pizza_id;

#Identify the highest-priced pizza.
SELECT 
pizza_types.name,pizzas.price
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
order by pizzas.price desc limit 1;

#Identify the most common pizza size ordered
select pizzas.size, count(orde_deatails.order_deatails_id) as order_count
from pizzas join orde_deatails
on pizzas.pizza_id = orde_deatails.pizza_id
group by pizzas.size order by order_count desc
;

#List the top 5 most ordered pizza types along with their quantities.

select pizza_types.name,
sum(orde_deatails.quantity) as quantity
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join orde_deatails
on orde_deatails.pizza_id = pizzas.pizza_id
group by pizza_types.name order by quantity desc limit 5 ;

#Join the necessary tables to find the total quantity of each pizza category ordered.
select pizza_types.category,
sum(orde_deatails.quantity) as quantity
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join orde_deatails 
on orde_deatails.pizza_id = pizzas.pizza_id
group by category order by quantity desc;

#Determine the distribution of orders by hour of the day.
select hour(order_time), count(orders_id) from orders1
group by hour(order_time);

#	Join relevant tables to find the category-wise distribution of pizzas.
select category	, count(name) from pizza_types
group by category;

#Group the orders by date and calculate the average number of pizzas ordered per day.
select avg(quantity) from(select orders1.order_date, sum(orde_deatails.quantity) as quantity	
from orders1 join orde_deatails
on orders1.orders_id = orde_deatails.order_id
group by orders1.order_date) as order_quantity; 

#Determine the top 3 most ordered pizza types based on revenue.
SELECT pizza_types.name,
orde_deatails.quantity * pizzas.price as revenue
from pizza_types join pizzas
on pizzas.pizza_type_id = pizza_types.pizza_type_id
join orde_deatails
on orde_deatails.pizza_id = pizzas.pizza_id;

