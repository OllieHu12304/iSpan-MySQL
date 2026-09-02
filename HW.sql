USE my_titanic;
SELECT * FROM full_passengers;

-- 1.    查詢各性別乘客的總人數，請顯示在sex與gender_counts這兩個欄位
SELECT
    sex,
    COUNT(*) gender_counts
FROM full_passengers
GROUP BY sex;

-- 2.	查詢第591至第883名乘客的id與姓名資料
SELECT id, pname FROM full_passengers
WHERE id BETWEEN 591 AND 883;

-- 3.	請找出所有的Anders & Alfrida Andersson家成員以及存活狀態
-- <<提示一>>共7人
-- <<提示二>>同一家人會一起上下船
SELECT pname, survived
FROM full_passengers
WHERE pname LIKE 'Andersson, %' AND homedest = 'Sweden Winnipeg, MN';

-- 4.	承上題，已知Alfrida還有一個已婚的妹妹叫做Anna，請找出Anna與其丈夫小孩一家三口的全部資料
-- <<提示一>>已結婚的女性姓名欄中仍會註記娘家姓氏
-- <<提示二>>觀察一家人可能會有的資料特徵
SELECT * FROM full_passengers WHERE pname LIKE '%Brogren%'; -- 得知其妹妹的船票347080
SELECT * FROM full_passengers WHERE ticket = 347080;

-- 5.	找出所有名字是Leonard的男性乘客，顯示id, pclass, pname
-- <<提示>>共7位，不是8位
SELECT id, pclass, pname
FROM full_passengers
WHERE pname LIKE '% Leonard%' AND sex = 'male';

-- 6.	查詢所有乘客持有的票券中，最多人持有的那一種ticket，回傳票券名稱(ticket)與持有人數(ticket_count)兩個欄位
-- <<提示>>共11人持有
SELECT ticket, COUNT(*) count_ticket
FROM full_passengers
GROUP BY ticket
ORDER BY count_ticket DESC
LIMIT 1;

-- 7.	分開列出二等客艙以及三等客艙中所有男性乘客的平均年齡
-- <<提示>>小心邏輯運算子的使用
SELECT pclass, AVG(age) avg_age
FROM full_passengers
WHERE pclass IN (2, 3) AND sex = 'male'
GROUP BY pclass;

-- 8.	列出所有登船點的登船人數與百分比，僅列出有明確登船地點的資料即可
-- <<提示一>>3列3欄，3欄位名稱分別為登船點、登船人數、登船點佔百分比
-- <<提示二>>select round(3.14159, 2);
SELECT 
    homedest,
    COUNT(*) count_people,
    ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM full_passengers
WHERE homedest != ''
GROUP BY homedest
ORDER BY percentage DESC;

-- HW EXTRA

-- QUESTION 1
-- Table: Person
-- +-------------+---------+
-- | Column Name | Type    |
-- +-------------+---------+
-- | personId    | int     |
-- | lastName    | varchar |
-- | firstName   | varchar |
-- +-------------+---------+
-- personId is the primary key column for this table.
-- This table contains information about the ID of some persons and their first and last names.
-- Table: Address
-- +-------------+---------+
-- | Column Name | Type    |
-- +-------------+---------+
-- | addressId   | int     |
-- | personId    | int     |
-- | city        | varchar |
-- | state       | varchar |
-- +-------------+---------+
-- addressId is the primary key column for this table.
-- Each row of this table contains information about the city and state of one person with ID = PersonId.
-- Write an SQL query to report the first name, last name, city, and state of each person in the Person table. If the address of a personId is not present in the Address table, report null instead.
-- Return the result table in any order.
-- The query result format is in the following example.
-- ANS:
USE my_database;
CREATE TABLE Person(
    personId INT PRIMARY KEY,
    lastName VARCHAR(100),
    firstName VARCHAR(100)
);
CREATE TABLE Address(
    addressId INT PRIMARY KEY,
    personId INT,
    city VARCHAR(100),
    state VARCHAR(100)
);
SELECT 
    p.firstName, 
    p.lastName, 
    a.city, 
    a.state
FROM 
    Person p
LEFT JOIN 
    Address a ON p.personId = a.personId;

--  QUESTION2
-- Table: Courses
-- +-------------+---------+
-- | Column Name | Type    |
-- +-------------+---------+
-- | student     | varchar |
-- | class       | varchar |
-- +-------------+---------+
-- In SQL, (student, class) is the primary key column for this table.
-- Each row of this table indicates the name of a student and the class in which they are enrolled.
-- Find all the classes that have at least five students.
-- Return the result table in any order.
-- The result format is in the following example
-- Example 1:
-- Input: 
-- Courses table:
-- +---------+----------+
-- | student | class    |
-- +---------+----------+
-- | A       | Math     |
-- | B       | English  |
-- | C       | Math     |
-- | D       | Biology  |
-- | E       | Math     |
-- | F       | Computer |
-- | G       | Math     |
-- | H       | Math     |
-- | I       | Math     |
-- +---------+----------+
-- Output: 
-- +---------+
-- | class   |
-- +---------+
-- | Math    |
-- +---------+
-- Explanation: 
-- - Math has 6 students, so we include it.
-- - English has 1 student, so we do not include it.
-- - Biology has 1 student, so we do not include it.
-- - Computer has 1 student, so we do not include it.
-- ANS:
CREATE TABLE Courses(
    student VARCHAR(100),
    class VARCHAR(100),
    PRIMARY KEY (student, class)
);
-- DROP TABLE Courses;
INSERT INTO Courses(student, class)
VALUES
("A", "Math"),
("B", "English"),
("C", "Math"),
("D", "Biology"),
("E", "Math"),
("F", "Computer"),
("G", "Math"),
("H", "Math"),
("I", "Math");
SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(*) >= 5;

--  QUESTION3
-- Table: Logs
-- +-------------+---------+
-- | Column Name | Type    |
-- +-------------+---------+
-- | id          | int     |
-- | num         | varchar |
-- +-------------+---------+
-- id is the primary key for this table.
-- id is an autoincrement column.
 
-- Write an SQL query to find all numbers that appear at least three times consecutively.
-- Return the result table in any order.
-- The query result format is in the following example.
 
-- Example 1:
-- Input: 
-- Logs table:
-- +----+-----+
-- | id | num |
-- +----+-----+
-- | 1  | 1   |
-- | 2  | 1   |
-- | 3  | 1   |
-- | 4  | 2   |
-- | 5  | 1   |
-- | 6  | 2   |
-- | 7  | 2   |
-- +----+-----+
-- Output: 
-- +-----------------+
-- | ConsecutiveNums |
-- +-----------------+
-- | 1               |
-- +-----------------+
-- Explanation: 1 is the only number that appears consecutively for at least three times.
-- ANS:
CREATE TABLE logs(
    id INT PRIMARY KEY AUTO_INCREMENT,
    num VARCHAR(100)
);
INSERT INTO Logs (num) 
VALUES ('1'), ('1'), ('1'), ('2'), ('1'), ('2'), ('2');
SELECT DISTINCT l1.num AS ConsecutiveNums
FROM Logs l1
JOIN Logs l2 ON l1.id + 1 = l2.id
JOIN Logs l3 ON l1.id + 2 = l3.id
WHERE l1.num = l2.num AND l2.num = l3.num;

--  QUESTION 4
-- Table: Sales
-- +-------------+-------+
-- | Column Name | Type  |
-- +-------------+-------+
-- | sale_id     | int   |
-- | product_id  | int   |
-- | year        | int   |
-- | quantity    | int   |
-- | price       | int   |
-- +-------------+-------+
-- (sale_id, year) is the primary key of this table.
-- product_id is a foreign key to Product table.
-- Each row of this table shows a sale on the product product_id in a certain year.
-- Note that the price is per unit.
 
-- Table: Product
-- +--------------+---------+
-- | Column Name  | Type    |
-- +--------------+---------+
-- | product_id   | int     |
-- | product_name | varchar |
-- +--------------+---------+
-- product_id is the primary key of this table.
-- Each row of this table indicates the product name of each product.
 
-- Write an SQL query that selects the product id, year, quantity, and price for the first year of every product sold.
-- Return the resulting table in any order.
-- The query result format is in the following example.
 
-- Example 1:
-- Input: 
-- Sales table:
-- +---------+------------+------+----------+-------+
-- | sale_id | product_id | year | quantity | price |
-- +---------+------------+------+----------+-------+ 
-- | 1       | 100        | 2008 | 10       | 5000  |
-- | 2       | 100        | 2009 | 12       | 5000  |
-- | 7       | 200        | 2011 | 15       | 9000  |
-- +---------+------------+------+----------+-------+
-- Product table:
-- +------------+--------------+
-- | product_id | product_name |
-- +------------+--------------+
-- | 100        | Nokia        |
-- | 200        | Apple        |
-- | 300        | Samsung      |
-- +------------+--------------+
-- Output: 
-- +------------+------------+----------+-------+
-- | product_id | first_year | quantity | price |
-- +------------+------------+----------+-------+ 
-- | 100        | 2008       | 10       | 5000  |
-- | 200        | 2011       | 15       | 9000  |
-- +------------+------------+----------+-------+
--  ANS:
CREATE TABLE Product(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100)
);
INSERT INTO Product(product_id, product_name)
VALUES
(100, 'Nokia'),
(200, 'Apple'),
(300, 'SamSung');
CREATE TABLE Sales(
    sale_id INT,
    product_id INT,
    year INT,
    quantity INT,
    price INT,
    PRIMARY KEY (sale_id, year),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);
INSERT INTO Sales(sale_id, product_id, year, quantity, price)
VALUES
(1, 100, 2008, 10, 5000),
(2, 100, 2009, 12, 5000),
(7, 200, 2011, 15, 9000);
SELECT product_id, year first_year, quantity, price
FROM Sales
WHERE (product_id, year) IN (
    SELECT product_id, MIN(year)
    FROM Sales
    GROUP BY product_id
);