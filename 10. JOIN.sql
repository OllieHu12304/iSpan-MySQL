use my_database;

create table ports(
id int(10),
embarked varchar(5),
city varchar(20),
primary key(id)
);

create table class(
id int(10),
class_number int(5),
class_level varchar(20),
primary key(id)
);

create table passengers(
id int(10), 
pclass int(10), 
pname varchar(100), 
sex varchar(6), 
age int(10), 
portId int(10),
foreign key(portId) references ports(id),
foreign key(pclass) references class(id)
);

INSERT INTO ports(id, embarked, city) VALUES (1, 'S', 'Southampton');
INSERT INTO ports(id, embarked, city) VALUES (2, 'C', 'Cherbourg');
INSERT INTO ports(id, embarked, city) VALUES (3, 'Q', 'Queenstown');

INSERT INTO class(id, class_number, class_level) VALUES (1, 1, 'First Class');
INSERT INTO class(id, class_number, class_level) VALUES (2, 2, 'Second Class');
INSERT INTO class(id, class_number, class_level) VALUES (3, 3, 'Third Class');

INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (1, 3, 'Braund, Mr. Owen Harris', 'male', 22, 1);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (2, 1, 'Cumings, Mrs. John Bradley (Florence Briggs Thayer)', 'female', 38, 2);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (3, 3, 'Heikkinen, Miss. Laina', 'female', 26, 1);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (4, 1, 'Futrelle, Mrs. Jacques Heath (Lily May Peel)', 'female', 35, 1);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (5, 3, 'Allen, Mr. William Henry', 'male', 35, 1);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (6, 3, 'Moran, Mr. James', 'male', NULL, 3);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (7, 1, 'McCarthy, Mr. Timothy J', 'male', 54, 1);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (8, 3, 'Palsson, Master. Gosta Leonard', 'male', 2, 1);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (9, 3, 'Johnson, Mrs. Oscar W (Elisabeth Vilhelmina Berg)', 'female', 27, 1);
INSERT INTO passengers(id, pclass, pname, sex, age, portId) VALUES (10, 2, 'Nasser, Mrs. Nicholas (Adele Achem)', 'female', 14, 2);

select * from passengers;
select * from ports;
select * from class;

-- try INNER JOIN
# 將乘客姓名(pname)與登船碼頭的城市名(city)做對照
SELECT passengers.id 乘客ID, pname, ports.id 碼頭ID, city
FROM passengers
JOIN ports
ON portid = ports.id;

-- practice
SELECT pname 乘客姓名, class_level 船艙等級
FROM passengers
JOIN class
ON pclass = class.class_number;

-- join with null
-- LEFT JOIN
insert into passengers(id, pclass, pname, sex, age, portid)
values(11, 2, 'Nancy Alomar', 'female', 54, null);

SELECT * FROM passengers;

-- 因有 NULL 值，使用 LEFT JOIN (JOIN 完保留左邊表格的所有資料)
SELECT * 
FROM passengers
LEFT JOIN ports
ON portid = ports.id;

-- RIGHT JOIN
insert into ports(id, embarked, city)
values(4, null, 'Liverpool');

-- 列出 (右側的)ports 表格所有資料
SELECT * 
FROM passengers
RIGHT JOIN ports
ON portid = ports.id;

-- FULL JOIN (沒有 FULL JOIN 的語法，需使用 UNION)
SELECT * 
FROM passengers
LEFT JOIN ports
ON portid = ports.id
UNION
SELECT * 
FROM passengers
RIGHT JOIN ports
ON portid = ports.id;

-- practice 找出所有「女性」的乘客名稱，以及他們登船的城市
SELECT pname, sex, city
FROM passengers
JOIN ports
ON portid = ports.id
WHERE sex = 'Female';

-- practice 找出所有乘坐Second Class 與 Third Class 客艙乘客的姓名，以及該客艙的 class_level
SELECT pname, class_level
FROM passengers
JOIN class
ON pclass = class.id
WHERE class_level = 'Second Class' OR class_level = 'Third Class';

-- three table join
create table teams(
id int not null primary key auto_increment,
team_name varchar(50),
team_nickname varchar(50)
);

create table result(
id int not null primary key auto_increment,
result_name varchar(50),
result_description varchar(100)
);

create table matches(
fk_result_id int,
fk_team_id int,
foreign key (fk_result_id) references result(id),
foreign key (fk_team_id) references teams(id)
);

insert into teams(team_name, team_nickname)
values
('Brother Elephants', '爪爪'),
('Rakuten Monkeys', '吱吱'),
('Uni Lions', '喵喵'),
('Fubon Guardians', '邦邦'),
('WeiChuan Dragons', '油龍');

insert into result(result_name, result_description)
values
('贏球', '得分比對方多'),
('輸球', '得分比對方少'),
('平手', '雙方得分一樣多');

insert into matches(fk_result_id, fk_team_id)
values
(1, 2),
(1, 3),
(1, 5),
(1, 4),
(2, 1),
(2, 2),
(2, 4),
(2, 5),
(3, 1),
(3, 3);

-- check table
select * from teams;
select * from result;
select * from matches;

-- practice ( 三表格JOIN p.115 )
SELECT team_nickname, fk_result_id
FROM teams
JOIN matches
ON id = matches.fk_team_id;

SELECT team_nickname, result_name
FROM teams
JOIN matches
ON id = matches.fk_team_id
LEFT JOIN result
ON result.id = matches.fk_result_id;

SHOW WARNINGS;

