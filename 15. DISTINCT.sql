-- DISTINCT
 USE my_train_titanic;
 
 SELECT * FROM passengers;
 SELECT * FROM ports;
 SELECT * FROM tickets;
 
 -- practice(p.130)
 SELECT COUNT(DISTINCT pclass) class_count FROM passengers;
 
 -- 
 SELECT DISTINCT pclass, sex FROM passengers;
 SELECT COUNT(DISTINCT pclass, sex, portid) FROM passengers;