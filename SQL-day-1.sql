show databases;

-- how to create the db
create database dm89;

-- create another database
-- and your databse name is sql
create database mysql1;
drop database mysql1;

-- create one database
-- give db name school
-- drop the particular db
create database school;
show databases;

-- use/utilize the db
use school;

-- how to create the table
-- stu_name
-- stu_id stu_dept stu_marks
create table clg(
stu_name varchar(30),
stu_id varchar(20),
stu_dept varchar(10),
stu_marks decimal (10,2));
insert into clg(stu_name,stu_id,stu_dept,stu_marks) values('mp',1,'ds',89.8),
('a','bscds3450','da',90.8),
('rishika','ai89','stat',98.8);
select*from clg;

-- create another table
-- give the table is emplo
-- emp_id
-- emp_name
-- emp_doj
create table emplo(
emp_id varchar(20),
emp_name varchar(20),
emp_doj year);
select*from emplo;
insert into emplo(emp_id,emp_name,emp_doj)
values(1,'a',2015),(2,'b',2016),(3,'c',2016);
select*from emplo;