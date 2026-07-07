-- GROUP BY & AGGREGATION
-- siblings/spouse、parent/children
SELECT * FROM passengers;
SELECT * FROM tickets;
SELECT * FROM ports;

-- GROUP BY pclass
SELECT COUNT(pclass) FROM passengers GROUP BY pclass;
SELECT pclass, count(pclass) FROM passengers GROUP BY pclass ORDER BY pclass;

SELECT COUNT(portid) FROM passengers GROUP BY portid;

-- 分組呈現各性別的平均年齡
SELECT sex, AVG(age) FROM passengers GROUP BY sex;

-- 分組呈現各船艙等級的最大年齡歲數
SELECT pclass, MAX(age) FROM passengers GROUP BY pclass;

-- 分組呈現各船艙等級的最小年齡歲數
SELECT sex, min(age) FROM passengers GROUP BY sex;

-- group by with join
USE my_database;
create table artists(
id int primary key auto_increment,
artist_name varchar(50) not null unique
);

create table songs(
id int not null primary key auto_increment,
song_name varchar(50) not null,
artist_id int,
foreign key(artist_id) references artists(id) on delete cascade
);

insert into artists(artist_name)
values('Bruno Mars'), ('Jay Sean'), ('Usher'), ('Sean Kingston');

insert into songs(song_name, artist_id)
values('Just the way you are', 1), ('Treasure', 1), ('Down', 2), ('Yeah', 3), ('DJ got us fall in love again', 3), ('Beautiful girls', 4);

select * from artists;
select * from songs;

-- practice (p.119)

SELECT artists.artist_name, songs.song_name
FROM artists
JOIN songs
ON artists.id = songs.artist_id;

SELECT artist_name, COUNT(artist_id) 'numbers of songs'
FROM artists
JOIN songs
ON artists.id = songs.artist_id
GROUP BY artist_id;

-- HAVING
SELECT artist_name, COUNT(artist_id) 'numbers of songs'
FROM artists
JOIN songs
ON artists.id = songs.artist_id
GROUP BY artist_id
HAVING COUNT(artist_id) > 1;

-- practice (p.120)
USE my_train_titanic;

SELECT * FROM passengers;
SELECT * FROM tickets;
SELECT * FROM ports;

SELECT ports.city 'city', COUNT(passengers.portid) 'boarding counts'
FROM passengers
JOIN ports
ON portid = ports.id
GROUP BY portid
HAVING count(portid) >= 100;

--
SELECT ports.city 'city', COUNT(passengers.portid) 'boarding counts'
FROM passengers
JOIN ports
ON portid = ports.id
GROUP BY sex;
-- HAVING count(portid) >= 100;

SHOW WARNINGS;

-- COUNT(portid) vs COUNT(*) 後者的運算包含空值
select portid, count(portid) from passengers group by portid;
SELECT portid, COUNT(*) FROM passengers GROUP BY portid;
