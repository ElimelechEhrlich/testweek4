-- Student Name: Elimelech Ehrlich
-- Class: Galil
-- ID: 315592527


-- Question 1
-- SQL:
SELECT count(*) FROM imdb WHERE imdb.IMDB_Rating > 8;
-- Answer: 322


-- Question 2
-- SQL:
SELECT max(IMDB_Rating) FROM imdb;
-- Answer: 9.3


-- Question 3
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Genre = 'Drama';
-- Answer: 298


-- Question 4
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Genre = 'Action';
-- Answer: 172


-- Question 5
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Released_Year = '2010';
-- Answer: 23


-- Question 6
-- SQL:
SELECT MIN(Runtime) FROM `imdb`;
-- Answer: 45


-- Question 7
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Meta_score > 85;
-- Answer: 249


-- Question 8
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Gross > 100000000;
-- Answer: 186


-- Question 9
-- SQL:
SELECT AVG(IMDB_Rating) FROM `imdb`;
-- Answer: 7.94930



-- Question 10
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Certificate = 'R';
-- Answer: 146


-- Question 11
-- SQL:
SELECT Genre FROM `imdb` GROUP BY Genre ORDER BY COUNT(Genre) DESC limit 1
-- Answer: Drama


-- Question 12
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Genre = 'Adventure' AND Released_Year > 2010 AND Certificate NOT LIKE '%PG%';
-- Answer: 13


-- Question 13
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Runtime BETWEEN 95 AND 140;
-- Answer: 669


-- Question 14
-- SQL:
SELECT Released_Year FROM `imdb` WHERE Released_Year > 1940 GROUP BY Released_Year ORDER BY COUNT(Released_Year) LIMIT 1;
-- Answer: 1943


-- Question 15
-- SQL:
SELECT MAX(CAST(Gross AS INT)) FROM `imdb` WHERE Genre like 'comedy';
-- Answer: 285761243


-- Question 16
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE IMDB_Rating BETWEEN 7.3 AND 8.1;
-- Answer: 805


-- Question 17
-- SQL:
SELECT AVG(CAST(Meta_score AS INT)) FROM `imdb` WHERE Genre LIKE 'Thriller';
-- Answer: 81.0000


-- Question 18
-- SQL:
SELECT COUNT(*) FROM `imdb` WHERE Released_Year < 1980;
-- Answer: 276


-- Question 19
-- SQL:
SELECT Genre FROM `imdb` GROUP BY Genre ORDER BY AVG(IMDB_Rating) LIMIT 1;
-- Answer: Family


-- Question 20
-- SQL:
SELECT MAX(Runtime) FROM `imdb` WHERE Genre LIKE 'Horror';
-- Answer: 122


-- Question 21
-- SQL:
SELECT COUNT(*) FROM `disasters` WHERE YEAR(date) = 2020
-- Answer: 1464


-- Question 22
-- SQL:
SELECT MAX(casualties) FROM `disasters`;
-- Answer: 445


-- Question 23
-- SQL:
SELECT COUNT(*) FROM `disasters` WHERE disaster_type LIKE 'Flood'
-- Answer: 996


-- Question 24
-- SQL:
SELECT COUNT(*) FROM `disasters` WHERE (disaster_type LIKE 'Earthquake') AND (country LIKE 'brazil' OR country like 'india');
-- Answer: 99


-- Question 25
-- SQL:
SELECT AVG(casualties) FROM `disasters` WHERE (disaster_type LIKE 'Wildfire' or disaster_type LIKE 'Hurricane') AND (response_time_hours < 10); 
-- Answer: 123.9360


-- Question 26
-- SQL:
SELECT COUNT(*) FROM `disasters` WHERE casualties = 0; 
-- Answer: 27


-- Question 27
-- SQL:
SELECT MIN(economic_loss_usd) FROM `disasters`; 
-- Answer: 876.16



-- Question 28
-- SQL:
SELECT COUNT(*) FROM `disasters` WHERE economic_loss_usd > 1000000000; 
-- Answer: 0


-- Question 29
-- SQL:
SELECT year(date) FROM `disasters` GROUP BY date ORDER BY  COUNT(*) DESC LIMIT 1; 
-- Answer: 2022


-- Question 30
-- SQL:
SELECT MIN(year(date)) FROM `disasters` WHERE severity_index > 4 AND aid_amount_usd > 50000; 
-- Answer: 2018


-- Question 31
-- SQL:
SELECT disaster_type FROM `disasters` GROUP BY disaster_type ORDER BY COUNT(*) DESC LIMIT 1;
-- Answer: Landslide


-- Question 32
-- SQL:
SELECT COUNT(*) FROM `disasters`  WHERE disaster_type LIKE '%Storm%'; 
-- Answer: 1005


-- Question 33
-- SQL:
SELECT COUNT(*) FROM `disasters` WHERE casualties BETWEEN 50 and 500; 
-- Answer: 7701 


-- Question 34
-- SQL:
SELECT year(date) FROM `disasters` GROUP BY year(date) ORDER BY COUNT(*) LIMIT 1;
-- Answer: 2019


-- Question 35
-- SQL:
SELECT MAX(economic_loss_usd) FROM `disasters` WHERE disaster_type LIKE 'Flood';
-- Answer: 21803567.75


-- Question 36
-- SQL:
SELECT COUNT(*) FROM `disasters` WHERE year(date) BETWEEN 2010 AND 2024 AND severity_index > 5;
-- Answer: 5110


-- Question 37
-- SQL:
SELECT AVG(casualties) FROM `disasters` WHERE disaster_type LIKE 'Earthquake' AND (response_time_hours BETWEEN 5 AND 15 OR recovery_days > 40);
-- Answer: 111.5781


-- Question 38
-- SQL:
SELECT MAX(economic_loss_usd) FROM disasters WHERE severity_index in (SELECT MAX(severity_index) FROM `disasters`);
-- Answer: 24442640.70



-- Question 39
-- SQL:
SELECT * , ((response_time_hours/24)+recovery_days) as time FROM `disasters` order by time LIMIT 1;
-- Answer:  - האסון של התאריך 2024-03-20 שבו החישוב יוצא 3.029583


-- Question 40
-- SQL:
 SELECT year(date) , (aid_amount_usd+economic_loss_usd) as time FROM `disasters` order by time DESC LIMIT 1;
-- Answer: 2021


-- Research Section
-- SQL:
CREATE TABLE imdb_yearly AS SELECT Released_Year AS year_value, SUM( CASE WHEN Genre LIKE '%Action%' AND Genre NOT LIKE '%Comedy%' THEN 1 ELSE 0 END ) AS action_count, SUM( CASE WHEN Genre LIKE '%Comedy%' AND Genre NOT LIKE '%Action%' THEN 1 ELSE 0 END ) AS comedy_count FROM imdb GROUP BY Released_Year;
ALTER TABLE disasters ADD year_value YEAR;
update disasters set year_value = YEAR(date);
CREATE TABLE disasters_yearly AS SELECT year_value AS year_value, COUNT(*) AS count_disaster FROM disasters GROUP BY year_value;
SELECT * FROM `disasters_yearly` INNER JOIN imdb_yearly ON disasters_yearly.year_value = imdb_yearly.year_value
-- תמיכה חלקית בתיאוריה
-- Answer: 
