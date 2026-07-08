-- IN & NOT IN
SELECT * FROM passengers WHERE portid = 1 OR portid = 3;
SELECT * FROM passengers WHERE portid IN (1, 3);

-- find portid not 1, 3
SELECT * FROM passengers WHERE portid != 1 OR portid != 3; # (X)
SELECT * FROM passengers WHERE portid != 1 AND portid != 3;

-- practice (p.137)
SELECT * FROM passengers WHERE sex != 'Female' AND portid NOT IN (2, 3); 