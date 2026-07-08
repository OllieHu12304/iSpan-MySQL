-- Stored Procedure
SELECT * FROM ports;

delimiter //
CREATE PROCEDURE select_ports()
	BEGIN
		SELECT * FROM passengers;
        SELECT * FROM ports;
	END //
delimiter ;

CALL select_ports();
# SELECT * FROM passengers;SELECT * FROM ports;都執行了，但只會保留後者的結果。

DROP PROCEDURE select_ports;

-- stored procedure with parameter
SELECT city FROM ports WHERE portsid = id;

delimiter $$
CREATE PROCEDURE ports_city(IN portsid INT)
	BEGIN
		SELECT city FROM ports WHERE id = portsid;
	END $$
delimiter ;

CALL ports_city(1);
CALL ports_city(2);
CALL ports_city(3);
CALL ports_city(4);
CALL ports_city('阿明');

DROP PROCEDURE ports_city;

-- practice (p.146)
SELECT * FROM passengers;
SELECT * FROM ports;
SELECT * FROM passengers WHERE pname LIKE name;

delimiter $$
CREATE PROCEDURE ports_searching(IN pname VARCHAR(200)) # pname只是一個設定的變數，可以任意替換
	BEGIN
		SELECT * FROM passengers WHERE name LIKE pname;
	END $$
delimiter ;

CALL ports_searching('William'); #(X)
CALL ports_searching('%William%');

DROP PROCEDURE ports_searching;