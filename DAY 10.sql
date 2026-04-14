##views - Views are the virtual tables, it is created only once, it can't hold data permanantly
##Adv - data securtiy, data simplicity, reusability.

create database vi;
use vi;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100),
    signup_date DATE
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Rahul','Delhi','rahul@gmail.com','2023-01-10'),
(2,'Anjali','Mumbai','anjali@gmail.com','2023-02-15'),
(3,'Amit','Delhi','amit@gmail.com','2023-03-20');

INSERT INTO products VALUES
(101,'Laptop','Electronics',60000),
(102,'Mobile','Electronics',25000),
(103,'Chair','Furniture',5000);

INSERT INTO orders VALUES
(1001,1,'2024-01-05','Completed'),
(1002,2,'2024-01-06','Pending'),
(1003,1,'2024-01-07','Completed');

INSERT INTO order_items VALUES
(1,1001,101,1),
(2,1001,102,2),
(3,1002,103,1),
(4,1003,102,1);

show tables;
select * from customers;
select * from order_items;
select * from orders;
select * from products;

create view ALLDATA as
select c.customer_name,o.status,c.city from customers as c
join orders as o
on c.customer_id = o.customer_id;
select * from ALLDATA;

create view status3 as
select c.customer_name,o.status,c.city, oi.quantity, p.product_name, p.price from customers as c
join orders as o
on c.customer_id = o.customer_id

join order_items as oi
on o.order_id=oi.order_id

join products as p
on oi.product_id=p.product_id;

select * from status3;

##find the total qty of products ordred by customers who is from delhi
select sum(status3.quantity) from status3
where city="delhi";
