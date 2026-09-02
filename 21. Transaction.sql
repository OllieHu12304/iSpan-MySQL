-- Transaction
CREATE database transaction_test;
use transaction_test;

CREATE TABLE transaction_test(
id int not null primary key auto_increment,
user_name varchar(50),
user_deposit bigint
);

insert into transaction_test(user_name, user_deposit)
values
('Sam', 200000),
('Evelyn', 80000);

SELECT * FROM transaction_test;

-- normal transaction
UPDATE transaction_test set user_deposit = user_deposit - 20000 where id = 1;
UPDATE transaction_test set user_deposit = user_deposit + 20000 where id = 2;

SELECT * FROM transaction_test;
#180000 100000

-- auto commit off
set @@autocommit = off;

-- transaction with auto commit off
UPDATE transaction_test set user_deposit = user_deposit - 20000 where id = 1;
UPDATE transaction_test set user_deposit = user_deposit + 20000 where id = 2;

SELECT * FROM transaction_test;
#160000 120000

-- reboot
SELECT * FROM transaction_test;
#180000 100000

-- transaction with commit manually
UPDATE transaction_test set user_deposit = user_deposit - 20000 where id = 1;
UPDATE transaction_test set user_deposit = user_deposit + 20000 where id = 2;

commit;

SELECT * FROM transaction_test;
#160000 120000

-- reboot
SELECT * FROM transaction_test;
#160000 120000

-- rollback
-- auto commit off
set @@autocommit = off;

-- transaction interrupted
UPDATE transaction_test set user_deposit = user_deposit - 20000 where id = 1;

SELECT * FROM transaction_test;
#140000 120000

rollback;

SELECT * FROM transaction_test;
#160000 120000

-- auto commit on
set @@autocommit = on;

DROP database transaction_test;

SHOW VARIABLES LIKE 'datadir';