-- VARIABLES
-- SELECT 
SELECT @myname := 'Masataka Oniwa'; 
# 指定@myname叫做'Masataka Oniwa'，並印出 **注意SELECT的指定是使用":="**
SELECT @myname;
SELECT @myname := 'Sekiro', @myhome := 'Ashina';

SET @myname := 'Tim', @myhome = 'Taipei';
# 指定@myname叫做'Tim'，@myhome叫做'Taipei' **SET中的"="與":="是完全一樣的**
SELECT @myname, @myhome;

SELECT @myname := 'John', @myhome = 'Tainan';
SELECT @myname, @myhome;

-- SELECT @variables = --> 判斷式
SELECT @myhome = 'Taipei';

-- now()
SET @mytimestamp = now();
SELECT @mytimestamp;
# 使用current_timestamp效果一樣
SET @mytimestamp = current_timestamp;
SELECT @mytimestamp;