desc employee;

insert into employee(employee_id, employee_name)
values(66, '阿明');

select * from employee;

-- not null
create table cars(
car_brand varchar(100) not null,
car_color varchar(100) not null,
car_sale_price int
);

desc cars;

insert into cars(car_brand, car_sale_price)
values('Luxgen', 400000);

show warnings;
-- Error	1364	Field 'car_color' doesn't have a default value

select * from cars;

-- insert data with incorrect column or value count
insert into cars(car_brand, car_color, car_sale_price)
values
('Luxgen', 'Red', 380000),
('Luxgen', 'Black');

show warnings;
-- Error	1136	Column count doesn't match value count at row 2

insert into cars(car_brand, car_color, car_sale_price)
values
('Luxgen', 'Red', 380000),
('Luxgen', 'Black', null);

select * from cars;

-- default
create table cars_02(
car_brand varchar(100) not null default '窩不知道',
car_color varchar(100) not null default 'unknown',
car_sale_price int default 50000
);

desc cars_02;

-- insert without columns and values
insert into cars_02()
values();

select * from cars_02;

-- insert partial column and value
insert into cars_02(car_color)
values('black');

select * from cars_02;

-- null with default
create table cars_03(
car_brand varchar(100) default '窩不知道',
car_color varchar(100) default 'unknown',
car_sale_price int default 50000
);

desc cars_03;

#1
insert into cars_03(car_brand, car_color, car_sale_price)
values(null, 'black', null);

#2
insert into cars_03(car_color)
values('black');

select * from cars_03;

-- p.63 practice
insert into cars_03(car_brand, car_color)
values
('Toyota', null), ('Honda', null);

select * from cars_03;

insert into cars_03(car_brand, car_color, car_sale_price)
values
(null, 'black', null), (default, 'black', default), ('Toyota', null, default), ('Honda', null, default);

select * from cars_03;

