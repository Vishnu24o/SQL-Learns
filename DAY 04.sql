create database Flipkart;
use Flipkart;
create table customer(Customer_id varchar(50), Customer_name varchar(50), city varchar(50), Customer_age int(30));
alter table customer
add column Joining_date date;
select * from customer;
insert into customer values ("A", "AMIT", "MUMBAI", 25, "2023-01-10");
insert into customer values 
("B", "SARA", "DELHI", 30, "2023-02-15"),
("C", "RAHUL", "MUMBAI", 28, "2023-03-12"),
("D", "JOHN", "BANGLORE", 35, "2022-12-01"),
("E", "PRIYA", "DELHI", 22, "2023-05-20"),
("F", "DAVID", "MUMBAI", 40, "2022-10-05"),
("G", "NEHA", "CHENNAI", 27, "2023-06-18"),
("H", "ARJUN", "DELHI", 32, "2023-04-25");
select * from customer;

# distinct
select distinct city from customer;

## find all customers from mumbai
select * from customer
where city="MUMBAI";

## find all customers having age more than 30 years
select * from customer
where Customer_age>30;

## find all customers from mumbai city and having age >30
select * from customer
where city="MUMBAI" or Customer_age>30; 

select * from customer
where city="MUMBAI" and Customer_age>30;

## find specific customer is in name
select * from customer
where city in ("DELHI", "MUMBAI");

## find customer between age 25 to 32
select * from customer
where Customer_age between 25 and 32;

## LIKE OPERATIOR: FIND CUSTOMERS WHOSE NAME START WITH A.
select * from customer
where Customer_name like "A%";

select * from customer
where Customer_name like "__H%";

