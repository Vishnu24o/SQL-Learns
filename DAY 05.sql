use analyst;
create table students (student_id int(30) primary key, name varchar(30), age int(30), gender varchar(30), city varchar(30), marks int(30), course varchar(30));6
select * from students;
insert into students (student_id, name, age, gender, city, marks, course) values (1, "sambata", 32, "male", "mumbai", 32, "music");
select * from students;
insert into students (student_id, name, age, gender, city, marks, course) values 
(2, "mc stan", 28, "male", "mumbai", 32, "drill music"),
(3, "king", 30, "male", "ncr", 50, "soft music"),
(4, "rocksun", 27, "male", "pune", 45, "rap music"),
(5, "seedhe maut", 29, "male", "mumbai", 70, "super drill music"),
(6, "ap dillion", 32, "male", "punjab", 32, "loving music");
select * from students;