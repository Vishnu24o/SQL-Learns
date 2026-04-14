create database constraints;
use constraints;
create table customer(customer_id int primary key, name varchar(50) not null, email varchar(100) unique, age int check(age>=18), city varchar(50) default "mumbai");
select * from customer;
insert into customer(customer_id, name, email, age) values (3, "aditya", "add@gmail.com", 22);
insert into customer(customer_id, name, email, age) values (4, "vishnu", "adc@gmail.com", 23);
insert into customer(customer_id, name, email, age) values (5, "sopan", "ade@gmail.com", 20);

create table orders(order_id int primary key, customer_id int, order_name varchar(50) not null, foreign key(customer_id) references customer(customer_id));
show tables;
insert into orders values(101, 3, "stationary"), (102, 4, "grocery"), (103, 5, "books");
select * from orders;
alter table orders
add column amount float;
update orders 
set amount=5000 where customer_id=3;
update orders 
set amount=7000 where customer_id=4;
update orders 
set amount=9000 where customer_id=5;

select customer.name, orders.order_name, orders.amount from customer
right join orders
on customer.customer_id=orders.customer_id;

select customer.customer_id, orders.order_name, customer.name, customer.city, orders.amount from customer
left join orders
on customer.customer_id=orders.customer_id
where customer.city="mumbai";

##show all customer name ordername and their amount
select customer.name, orders.order_name, orders.amount from customer
left join orders
on customer.customer_id=orders.customer_id;

##show customers who have placed order of greater than 5000
select customer.name, orders.order_name, orders.amount from customer
inner join orders
on customer.customer_id=orders.customer_id
where orders.amount>5000;

##find the customer who placed highest order amount
SELECT customer.name, MAX(orders.amount) AS max_amount FROM customer
INNER JOIN orders
ON customer.customer_id = orders.customer_id
GROUP BY customer.name;

##find customer and order name using cross join
select customer.name, orders.order_name from customer
cross join orders;

##display customer name, city and order name using cross join
select customer.name, customer.city, orders.order_name from customer
cross join orders;

##find customers who do not have any orders
select customer.name, orders.order_name from customer
left join orders
on customer.customer_id=orders.customer_id
where orders.order_name is null;

##union
select customer.name, orders.order_name from customer
left join orders
on customer.customer_id=orders.customer_id
union
select customer.name, orders.order_name from customer
right join orders
on customer.customer_id=orders.customer_id

where orders.order_name is null;

