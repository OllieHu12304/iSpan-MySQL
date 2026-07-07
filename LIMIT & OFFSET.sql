-- LIMIT & OFFSET
SELECT * FROM passengers;

SELECT * FROM passengers LIMIT 10; # 1-10
SELECT * FROM passengers LIMIT 100; # 1-100
SELECT * FROM passengers LIMIT 892; # 1-891

-- LIMIT with index and count
SELECT * FROM passengers LIMIT 5, 20; # 6-25
SELECT * FROM passengers LIMIT 50, 200; # 51-250
SELECT * FROM passengers LIMIT 800, 200; # 800-891

-- OFFSET
SELECT * FROM passengers LIMIT 20 OFFSET 5; # 6-25

-- practice (p.126)
SELECT * FROM passengers ORDER BY portid LIMIT 2, 820;