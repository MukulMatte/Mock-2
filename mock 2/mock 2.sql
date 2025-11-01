-- create table customers(customer_id int primary key, customer_name varchar, city varchar)

-- create table orders(order_id int primary key, customer_id int references customers(customer_id), order_date date, total_amount int, status varchar)

-- create table payments(payment_id varchar, order_id int references orders(order_id), payment_date date, payment_amount int)

--1. Find orders where payment was done before the order date.
-- select o.order_id from orders o join payments p 
-- on o.order_id = p.order_id where order_date< payment_date

-- 2: Same total_amount across customers
-- select o1.order_id, o1.customer_id, o2.order_id AS other_order, o2.customer_id AS other_customer, o1.total_amount
-- from orders o1 join orders o2 on o1.total_amount = o2.total_amount and o1.customer_id <> o2.customer_id

-- 3: Customer name, order, and payment info (include NULL)
-- select customer_name, order_date, total_amount, payment_amount from customers c join orders o 
-- on c.customer_id = o.customer_id join payments p on o.order_id = p.order_id 


-- Q4: Customers with payments but cancelled orders
-- select c.customer_name, o.order_id, o.status, p.payment_amount from orders o
-- join payments p on o.order_id = p.order_id
-- join customers c on o.customer_id = c.customer_id
-- where o.status = 'Cancelled'

-- Q5: Customers who spent more than average
-- select c.customer_name, SUM(o.total_amount) AS total_spent
-- from customers c join orders o on c.customer_id = o.customer_id
-- where o.status = 'Delivered' group by c.customer_name having sum(o.total_amount) > (select avg(total_amount) from orders where status = 'Delivered')

-- Q6: Customers who spent more than Riya Sharma
-- select c.customer_name, SUM(o.total_amount) AS total_spent
-- from customers c join orders o on c.customer_id = o.customer_id where o.status = 'Delivered'
-- group by c.customer_name having sum(o.total_amount) > (select sum(o2.total_amount)from customers c2 join orders o2 on c2.customer_id = o2.customer_id where c2.customer_name = 'Riya Sharma'
-- )

-- Q7: Difference between current and previous order
-- select customer_id, order_id, order_date, total_amount,
--     total_amount - lag(total_amount) over (partition by customer_id order by order_date) as diff_from_previous
-- from orders

-- Q8: Next order date for each customer
-- select customer_id, order_id, order_date,lead(order_date) over (partition by customer_id order by order_date) AS next_order_date
-- from orders

-- Q9: Rank customers within city by total amount
-- select c.city, c.customer_name, sum(o.total_amount) as total_spent,rank()
-- over (partition by c.city order by sum(o.total_amount) desc) as city_rank
-- from customers c join orders o on c.customer_id = o.customer_id 
-- where o.status = 'Delivered'group by c.city, c.customer_name

-- Q10: Biggest drop between consecutive orders per customer
-- select customer_id, min(total_amount - lag(total_amount) over (partition by customer_id order by order_date)) as biggest_drop
-- from orders group by customer_id















