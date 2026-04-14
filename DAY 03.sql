use Analyst;

create table trainer (Trainer_ID int(30), course_ID int(30), name_ varchar(50), course_name varchar(50), city varchar(50));
select * from trainer;

alter table trainer
add column (course_name varchar(50), city varchar(50));
select * from trainer;