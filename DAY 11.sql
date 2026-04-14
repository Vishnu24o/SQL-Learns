## Window Function 
-- A window Fuction performs a calculation across a group of rows related to current row withour reducing the no. of rows 
-- Key Words in Windows function
-- 1.Partition by - It divides data into groups(like group by but does not collapes rows)
-- 2.over
-- 3.order by

## Types of Window Functions 
-- 1. Aggregate Function - AVG(), COUNT(), SUM(), MIN(), MAX()
-- 2. Ranking Functions - row_number(), rank(), dense_rank()
-- 3. lead(), lag()

create database windowfunction;
use windowfunction;

create table employee (emp_id int, name varchar(30), dept varchar(30), salary int);

insert into employee values(101,"Bhakti","IT",40000),
(102,"Monali","HR",42000),
(103,"Sneha","IT",50000),
(104,"Sakshi","HR",45000),
(105,"Abhilasha","IT",47000),
(106,"Manasvi","HR",48000),
(107,"Satyam","IT",52000);

select * from employee;

UPDATE employee
SET salary = 52000
WHERE name="Sakshi";

set sql_safe_updates=0;

UPDATE employee
SET salary = 47000
WHERE name="Manasvi";

## use rank and dense_rank function

select name, salary, 
rank() over(order by salary desc) as rnk
from employee;

select name, salary, 
dense_rank() over(order by salary desc) as rnk
from employee;

## row_number

select name, salary, 
row_number() over(order by salary desc) as row_no
from employee;

## Partition by 

select dept, avg(salary) from employee           ## Normal way
group by dept;

select name,dept,salary,avg(salary)             ## by using partition by
over(partition by dept) as dept_average
from employee;

## Find how many employees are working in each dept using window aggregate function

select name, dept,count(name)                                      ## partition by
over(partition by dept) as dept_employee_count from employee;

select dept, count(name) from employee                             ## normal way
group by dept;

## lead ani lag 

select name,salary,
lead(salary) over(order by salary desc) as Leadrank
from employee;

select name,salary,
lag(salary) over(order by salary desc) as Lagrank
from employee;

## Dept wise rank of employees on the bases of there salary 

select name, dept, salary, 
dense_rank() over(partition by dept order by salary desc) as rnk
from employee;