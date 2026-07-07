create table player(
player_id int not null primary key auto_increment,
player_name varchar(50),
player_position varchar(50),
player_age int
);

insert into player(player_name, player_position, player_age)
values
('Bobby', 'INF', 23),
('Luis', 'P', 30),
('Jonah', 'C', 28),
('Framber', 'P', 30),
('Pete', 'P', 27),
('Matt', 'INF', 29),
('Corbin', 'OF', 23),
('Juan', 'OF', 28);

-- select
select * from player;

-- single select
select player_name from player;
select player_age from player;

-- partial select
select player_name, player_age from player;
select player_age, player_name from player;

-- compare these two
#1
select player_position, player_age, player_name from player;
#2
select player_id, player_name, player_age from player;

-- where
select * from player where player_age = 23;

select player_name, player_age from player where player_age = 23;

-- >, < =
select * from player where player_age > 28;
select * from player where player_age >= 28;

select * from player where player_age < 28;
select * from player where player_age <= 28;

-- find Corbin
select * from player where player_name = "CorBiN";
# case insensitive

-- multi where clause
select * from player where player_position = "P" and player_age < 28;
select * from player where player_age between 27 and 29 and player_position = "P";

-- practice
create table grocery(
grocery_id int primary key auto_increment, 
grocery_name varchar(50),
grocery_category varchar(50),
grocery_reserves int
);

insert into grocery(grocery_name, grocery_category, grocery_reserves)
values
('Beef', 'Meat', 13),
('Milk', 'Dairy', 15),
('Spanish', 'Vegatables', 20),
('Cheese', 'Dairy', 5),
('Pork', 'Meat', 8),
('Beer', 'Beverage', 60),
('Cabbage', 'Vegatables', 21),
('Lamb', 'Meat', 16);

drop table grocery;

show warnings;

select * from grocery;

select grocery_name, grocery_category, grocery_reserves from grocery;

select grocery_id, grocery_name from grocery where grocery_id between 3 and 7;

select grocery_id, grocery_name, grocery_category from grocery
where grocery_category = 'Meat';

-- AS
SELECT player_name AS 球員姓名, player_position AS 守備位置, player_age AS 球員年齡 from player;
-- AS也能省略
SELECT player_name 球員姓名, player_position 守備位置, player_age 球員年齡 from player;

-- Update
select * from player where player_position = 'P';
UPDATE player SET player_position = 'Pitcher' where player_position = 'P';
SELECT * FROM player;

-- 
UPDATE player SET player_position = 'OF' WHERE player_id = 5;

-- practice
UPDATE player SET player_age = 26 WHERE player_name = 'Bobby';
SELECT player_name, player_age FROM player;

UPDATE player SET player_name = 'Jonathan' WHERE player_name = 'Jonah';
SELECT player_name, player_age FROM player WHERE 
player_name = 'Jonathan' OR player_name = 'Bobby';
-- 多種條件的寫法 IN
SELECT player_name, player_age FROM player WHERE player_name IN('Jonathan', 'Bobby');

-- DELETE
SELECT * FROM player WHERE player_name= 'Jonathan';

DELETE FROM player WHERE player_name = 'Jonathan';

SELECT * FROM player;

-- alter table setting
#rename table name
select * from employee;

alter table employee rename 員工啦;
select * from 員工啦;

#rename column name
select * from members;
alter table members change column member_age 員工年齡 int;
ALTER TABLE members RENAME COLUMN `員工年齡` TO member_age;
-- 兩者用途一樣，後者不用宣告資料型態
select * from members;
#modify

