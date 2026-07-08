-- like 
# % 表示「可能有也能沒有」
SELECT * FROM passengers WHERE name LIKE '%William%'; # 結果會包含如 Williams 的結果
SELECT * FROM passengers WHERE name LIKE '% William %'; # 僅查找 William
SELECT * FROM passengers WHERE name LIKE '% William'; # 也可以單邊模糊搜尋
SELECT * FROM passengers WHERE name LIKE '% William%'; 
SELECT * FROM passengers WHERE name LIKE '%William %'; 
SELECT * FROM passengers WHERE name LIKE '%William'; 
SELECT * FROM passengers WHERE name LIKE 'William%';
SELECT * FROM passengers WHERE name LIKE 'William %'; 
SELECT * FROM passengers WHERE name LIKE 'William'; # 比較排列組合結果

-- pratice(p.133)
SELECT * FROM passengers WHERE name LIKE 'Williams, %'; 

# 尋找姓名欄位中有註解的乘客名單
SELECT * FROM passengers WHERE name LIKE '%)'; 
# 補充，跳脫字元

# 可同時模糊搜尋兩種條件
SELECT * FROM passengers WHERE name LIKE '%Williams%' AND name LIKE '%Charles%';

# 搜尋資料位數
SELECT * FROM passengers WHERE ticketid LIKE '__'; # 對 INT 模糊搜尋所有十位數
SELECT * FROM passengers WHERE sex LIKE '____'; # 對 VARCHAR 也可以做字元數模糊查詢

-- practice (p.135)  
SELECT * FROM passengers WHERE ticketid LIKE '__' AND name LIKE '% William %' AND name NOT LIKE '%)%';