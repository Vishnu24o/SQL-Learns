create database sub1;
use sub1;
create table employees(emp_id int, emp_name varchar(50), dept varchar(50), salary int);
select * from employees;

insert into employees values(101, "Aditya", "IT", 40000),
(102, "Abhishek", "HR", 50000),
(103, "Vishnu", "IT", 35000),
(104, "Kiran", "HR", 55000),
(105, "Shivam", "IT", 42000);

##find second highest salary employee
select emp_name, salary from employees 
where salary=(select max(salary) from employees
where salary<(select max(salary) from employees));

##find avg salary of each department / having avg more than 400000
select dept, avg(salary) from employees
group by dept;

select dept, avg(salary) from employees
group by dept
having avg(salary) > 40000;

##find all employees who are getting less than average salary
select emp_name, salary from employees where salary<(select avg(salary) from employees);

##find all employees who are working in same dept where kiran is woring using subquery
select * from employees where dept=(select dept from employees where emp_name="kiran");

##find employees with the lowest salary by using subquery
select * from employees where salary=(select min(salary) from employees);

##find employee name who is getting 3rd highest salary by using subquery
select emp_name, salary from employees 
where salary=(select max(salary) from employees
where salary<(select max(salary) from employees
where salary<(select max(salary) from employees)));
