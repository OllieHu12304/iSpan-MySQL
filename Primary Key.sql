create table cars_04(
car_id int primary key, 
car_brand varchar(50), 
car_color varchar(50), 
car_sale_price int
);

desc cars_04;

insert into cars_04(car_id, car_brand, car_color, car_sale_price)
values(1, 'Luxgen', 'pink', 320000);

select * from cars_04;

insert into cars_04(car_id, car_brand, car_color, car_sale_price)
values(1, 'Luxgen', 'pink', 320000);

show warnings;
-- Error	1062	Duplicate entry '1' for key 'cars_04.PRIMARY'

insert into cars_04(car_id, car_brand, car_color, car_sale_price)
values(2, 'Luxgen', 'green', 300000);

select * from cars_04;

-- insert data without primary key
insert into cars_04(car_brand, car_color, car_sale_price)
values('Luxgen', 'pink', 320000);

show warnings;
-- Error	1364	Field 'car_id' doesn't have a default value

-- auto increment
create table cars_05(
car_id int primary key auto_increment, 
car_brand varchar(50), 
car_color varchar(50), 
car_sale_price int
);

desc cars_05;

select * from cars_05;

-- 因有設置auto increment，因此可以重複執行並套用新id
insert into cars_05(car_brand, car_color, car_sale_price)
values("Luxgen", "blue", 280000);

drop table cars_05;

-- auto increment customize
create table cars_06(
car_id int primary key auto_increment, 
car_brand varchar(50), 
car_color varchar(50), 
car_sale_price int
);

alter table cars_06 auto_increment = 101;

insert into cars_06(car_brand, car_color, car_sale_price)
values ("Mazda", "white", 300000);

select * from cars_06;

-- unique
create table user_account(
user_id int primary key auto_increment,
user_name varchar(80) not null unique,
user_password varchar(80) not null
);

desc user_account;

insert into user_account(user_name, user_password)
values("ollie12304", 5566);

select * from user_account;

-- insert data with same user_name
insert into user_account(user_name, user_password)
values("ollie12304", 5566);

show warnings;
-- Error	1062	Duplicate entry 'ollie12304' for key 'user_account.user_name'

-- insert data with different user_name
insert into user_account(user_name, user_password)
values("ollie12305", 5566);

-- practice
create table my_product(
product_id int primary key auto_increment,
product_name varchar(50),
product_price int
);

ALTER TABLE my_product 
MODIFY COLUMN product_price INT NOT NULL;

alter table my_product auto_increment = 21;

insert into my_product(product_name, product_price)
values
("冰紅茶", 20),
("濃豆漿", 35),
("柚香綠茶", 50),
("蜜茶", 25),
("蔬果汁", 40);

select * from my_product;