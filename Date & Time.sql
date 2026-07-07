-- date & time
USE my_database;

CREATE TABLE phone(
phone_name varchar(100),
phone_price int,
stocking_time TIMESTAMP NOT NULL
);

SHOW WARNINGS;

INSERT INTO phone(phone_name, phone_price, stocking_time)
VALUES('iPhone Pro Max 2TB', 72900, '2026-07-07 09:23:00');

SELECT * FROM phone_02;

-- now()
CREATE TABLE phone_02(
phone_name varchar(100),
phone_price int,
stocking_time TIMESTAMP NOT NULL DEFAULT NOW()
);

INSERT INTO phone_02(phone_name, phone_price)
VALUES('iPhone 17 pro Max 2T', 73000);