-- ORDER BY
SELECT * FROM passengers;

-- practice (p.123)
SELECT * FROM passengers ORDER BY -portid DESC;

-- double order by
select * from passengers order by pclass, portid;
select * from passengers order by portid, pclass;
