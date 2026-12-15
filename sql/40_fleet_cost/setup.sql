CREATE TEMPORARY TABLE fleet (car_id INT PRIMARY KEY, market VARCHAR(10));
CREATE TEMPORARY TABLE trips (trip_id INT PRIMARY KEY, car_id INT, miles INT);
CREATE TEMPORARY TABLE repairs (repair_id INT PRIMARY KEY, car_id INT, cost_usd INT);
INSERT INTO fleet VALUES (1,'SF'),(2,'SF'),(3,'LA'),(4,'LA'),(5,'PHX'),(6,'SEA');
INSERT INTO trips VALUES (1,1,10),(2,1,10),(3,2,80),(4,3,50),(5,5,0);
INSERT INTO repairs VALUES (1,1,15),(2,1,15),(3,4,25),(4,5,10);
