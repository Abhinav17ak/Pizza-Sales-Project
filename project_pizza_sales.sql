-- Retrieve the total number of orders placed.
select count(*)  as total_orders from orders;

-- Calculate the total revenue generated from pizza sales.
select
round(sum( orders_details.quantity * pizzas.price ),2) as total_revenue
from orders_details join pizzas
on pizzas.pizza_id = orders_details.pizza_id;


-- Identify the highest-priced pizza.
select pizza_types.name , pizzas.price
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
where pizzas.price = (select max(pizzas.price) from pizzas);

-- Identify the most common pizza size ordered.
select  pizzas.size , count(*) as Pizza_count
from  orders_details join pizzas
on orders_details.pizza_id = pizzas.pizza_id
group by pizzas.size
order by Pizza_count desc
limit 1;


-- List the top 5 most ordered pizza types along with their quantities.

select pizza_types.name , count(*) as count
from pizza_types join pizzas
on pizzas.pizza_type_id =  pizza_types.pizza_type_id
group by pizza_types.name ;




