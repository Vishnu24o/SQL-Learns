create database Analyst;
use Analyst;

create table LnD(std_id int , std_name varchar(20), course varchar(20),fees int );

insert into LnD (std_id, std_name, course, fees) values (1,"Aditya","DA",40000),(2,"Vishnu","DA",40000),(3,"Sameer","DS",45000);

select * from LnD;

alter table LnD
add column city varchar(30);
update LnD
set city ="Mumbai"
where std_id = 2;

set sql_safe_updates=0;

select * from LnD;

alter table Lnd
add column referal_name varchar(50);
update Lnd
set referal_name="sakshi"
where std_id = 3;

select * from LnD;

