use my_database;

-- create table
create table members(
member_id int,
member_name varchar(100),
member_gender varchar(20),
member_age int
);

-- read the table
select * from members;

-- check table setting
#1
show columns from members;
#2
describe members;
#3 
desc members;

-- drop table
drop table members;

-- p.51 practice
#1
create table player_02(
player_id int,
player_name varchar(100),
player_age int,
player_salary int,
player_team varchar(100)
);
#2
desc player_02;
#3
drop table player_02;

-- insert data
insert into members(member_id, member_name, member_gender, member_age)
values(1, 'Abigail', 'Female', 15);

-- read the table
select * from members;

-- insert data without proper order
insert into members(member_id, member_name, member_gender, member_age)
values(1, 'Abigail', 15, 'Female');

show warnings;
-- Error	1366	Incorrect integer value: 'Female' for column 'member_age' at row 1

insert into members(member_id, member_name, member_gender, member_age)
values(1, 'Abigail', 15, 15);

select * from members;

-- insert without different count of columns and values
insert into members(member_id, member_name, member_gender)
values(1, 'Abigail', 'Female', 15);

show warnings;
-- Error	1136	Column count doesn't match value count at row 1

-- insert data with incorrect columns and value count
insert into members(member_id, member_name, member_gender)
values(1, 'Abigail', 'Female');

select * from members;

-- multi insertion
insert into members(member_id, member_name, member_gender, member_age)
values
(2, 'Maria', 'Female', 21),
(3, 'Gregory', 'Male', 35),
(4, 'Scott', 'Male', 39);

select * from members;

-- p.54 practice
create table employee(
employee_id int,
employee_name varchar(50),
employee_age int,
employee_salary int,
employee_department varchar(30)
);

insert into employee(employee_id, employee_name, employee_age, employee_salary, employee_department)
values
(1, 'Tim', 39, 100000, 'Sales'),
(2, 'Danny', 27, 33000, 'Accounting'),
(3, 'Wilson', 33, 42000, 'Administration'),
(4, 'Elizabeth', 22, 29000, 'Accounting');

-- Can we name out table or column in Chinese?
create table 員工(
employee_id int,
employee_name varchar(50),
員工年齡 int,
employee_salary int,
employee_department varchar(30)
);

select * from 員工;
