-- CASE
SELECT * FROM passengers;
SELECT * FROM ports;

SELECT id, name,
CASE
	WHEN portid = 1 THEN 'Southampton'
    WHEN portid = 2 THEN 'Cherbourg'
    WHEN portid = 3 THEN 'Queenstown'
    ELSE 'unknown'
    END boarding_place # 重新命名 portid
FROM passengers
ORDER BY boarding_place;