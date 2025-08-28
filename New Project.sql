USE [road];
SELECT * FROM road_accident;
-- queries

--1. CY_Casualties (Current Year Casualties)

SELECT SUM(number_of_casualties) Total_casualites
FROM road_accident
WHERE YEAR(accident_date) = 2022;

WITH CY_accident AS (
SELECT SUM(number_of_casualties) CY_Total_casualites
FROM road_accident
WHERE YEAR(accident_date) = 2022
),
PY_accident AS (
SELECT SUM(number_of_casualties) PY_Total_casualites
FROM road_accident
WHERE YEAR(accident_date) = 2021
)
SELECT * FROM CY_accident,PY_accident;

--2. CY – Fatal,Serious,Slight Casualties - 2022

WITH fatal_cas AS (
SELECT SUM(number_of_casualties) Total_casualties_fatel
FROM road_accident
WHERE (accident_severity = 'Fatal' AND YEAR(accident_date) = 2022)
),
Serious_cas AS (
SELECT SUM(number_of_casualties) Total_casualties_serious
FROM road_accident
WHERE (accident_severity = 'Serious' AND YEAR(accident_date) = 2022)
),
Slight_cas AS (
SELECT SUM(number_of_casualties) Total_casualties_slight
FROM road_accident
WHERE (accident_severity = 'Slight' AND YEAR(accident_date) = 2022)
)
SELECT * FROM fatal_cas, Serious_cas, Slight_cas;



--5. Total Number of [Slight, Fatal, Serious] Casualties

WITH fatal_cas AS (
SELECT SUM(number_of_casualties) Total_casualties_fatel
FROM road_accident
WHERE (accident_severity = 'Fatal')
),
Serious_cas AS (
SELECT SUM(number_of_casualties) Total_casualties_serious
FROM road_accident
WHERE (accident_severity = 'Serious')
),
Slight_cas AS (
SELECT SUM(number_of_casualties) Total_casualties_slight
FROM road_accident
WHERE (accident_severity = 'Slight')
)
SELECT * FROM fatal_cas, Serious_cas, Slight_cas;

--6. Percentage(%) of Accidents that got Severity – Slight

WITH slight_per AS (
SELECT CAST(SUM(number_of_casualties) AS DECIMAL(10,2)) * 100 /
(SELECT(CAST(SUM(number_of_casualties) AS DECIMAL(10,2)))
FROM road_accident) AS 'Slight Percentage - %'
FROM road_accident
WHERE (accident_severity = 'Slight')
)
SELECT * FROM slight_per;

WITH Slight_per AS (
SELECT CAST(SUM(CASE
WHEN accident_severity = 'Slight' THEN number_of_casualties ELSE 0 END) * 100.0
/ NULLIF (SUM(number_of_casualties),0) AS DECIMAL(10,2)) 'Slight %'
FROM road_accident
),
Serious_per AS (
SELECT CAST(SUM(CASE
WHEN accident_severity = 'Serious' THEN number_of_casualties ELSE 0 END) * 100.0
/ NULLIF (SUM(number_of_casualties),0) AS DECIMAL(10,2)) 'Serious %'
FROM road_accident
),
Fatal_per AS (
SELECT CAST(SUM(CASE
WHEN accident_severity = 'Fatal' THEN number_of_casualties ELSE 0 END) * 100.0 
/ NULLIF(SUM(number_of_casualties),0) AS DECIMAL(10,2)) 'Fatal %'
FROM road_accident
)
SELECT * FROM Slight_per,Serious_per,Fatal_per;

--9. Vehicle Group – Total Number of Casualties
SELECT 
CASE
WHEN vehicle_type IN ('Agricultural Vehicle') THEN 'Agricultural'
WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') THEN 'Cars'
WHEN vehicle_type IN ('Motorcycle over 500cc',
                      'Motorcycle 125cc and under',
                      'Motorcycle 50cc and under',
                      'Motorcycle over 125cc and up to 500cc') THEN 'Bikes'
WHEN vehicle_type IN ('Bus or coach (17 or more pass seats)',
                       'Minibus (8 - 16 passenger seats)') THEN 'Buses'
WHEN vehicle_type IN ('Van / Goods 3.5 tonnes mgw or under',
                       'Goods over 3.5t. and under 7.5t',
                       'Goods 7.5 tonnes mgw and over') THEN 'Van'
ELSE 'Other Vehicles'
END AS Vehicle_type,
SUM(number_of_casualties) Total_number_of_casualties
FROM road_accident
GROUP BY CASE
WHEN vehicle_type IN ('Agricultural Vehicle') THEN 'Agricultural'
WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') THEN 'Cars'
WHEN vehicle_type IN ('Motorcycle over 500cc',
                      'Motorcycle 125cc and under',
                      'Motorcycle 50cc and under',
                      'Motorcycle over 125cc and up to 500cc') THEN 'Bikes'
WHEN vehicle_type IN ('Bus or coach (17 or more pass seats)',
                       'Minibus (8 - 16 passenger seats)') THEN 'Buses'
WHEN vehicle_type IN ('Van / Goods 3.5 tonnes mgw or under',
                       'Goods over 3.5t. and under 7.5t',
                       'Goods 7.5 tonnes mgw and over') THEN 'Van'
ELSE 'Other Vehicles'
END 
ORDER BY Total_number_of_casualties DESC;

--  or other type----------------------------------------------------------------
SELECT 
CASE
WHEN vehicle_type IN ('Agricultural Vehicle') THEN 'Agricultural'
WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') THEN 'Cars'
WHEN vehicle_type IN ('Motorcycle over 500cc',
                      'Motorcycle 125cc and under',
                      'Motorcycle 50cc and under',
                      'Motorcycle over 125cc and up to 500cc') THEN 'Bikes'
WHEN vehicle_type IN ('Bus or coach (17 or more pass seats)',
                       'Minibus (8 - 16 passenger seats)') THEN 'Buses'
WHEN vehicle_type IN ('Van / Goods 3.5 tonnes mgw or under',
                       'Goods over 3.5t. and under 7.5t',
                       'Goods 7.5 tonnes mgw and over') THEN 'Van'
ELSE 'Other Vehicles'
END AS Vehicle_type,
SUM(number_of_casualties) Total_number_of_casualties
FROM road_accident
GROUP BY Vehicle_type 
ORDER BY Total_number_of_casualties DESC;

--10. CY – Casualties Monthly Trend
SELECT DATENAME(MONTH, accident_date) Month_Name,
       SUM(number_of_casualties) Total_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2022       
GROUP BY DATENAME(MONTH, accident_date)
ORDER BY Total_Casualties DESC

WITH current_year AS (
SELECT DATENAME(MONTH, accident_date) Current_Month_Name,
       SUM(number_of_casualties) Total_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2021       
GROUP BY DATENAME(MONTH, accident_date)
),
present_year AS (
SELECT DATENAME(MONTH, accident_date) Previous_Month_Name,
       SUM(number_of_casualties) Total_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2022       
GROUP BY DATENAME(MONTH, accident_date)
)
SELECT * FROM current_year, present_year;


--11. Types of Road – Total Number of Casualties:
WITH type_of_road AS(
SELECT road_type,SUM(number_of_casualties) Casualties_by_road_type
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY road_type
)
SELECT * FROM type_of_road
ORDER BY Casualties_by_road_type DESC;


SELECT * FROM road_accident;
--12. Area – wise Percentage(%) and Total Number of Casualties
SELECT 
  urban_or_rural_area,
  SUM(number_of_casualties) AS total_casualties,
  ROUND(SUM(number_of_casualties) * 100.0 / 
        (SELECT SUM(number_of_casualties) FROM road_accident), 2) AS percentage
FROM road_accident
GROUP BY urban_or_rural_area;

--13. Count of Casualties By Light Conditions

SELECT 
  light_conditions,
  SUM(number_of_casualties) AS total_casualties
FROM road_accident
GROUP BY light_conditions
ORDER BY total_casualties DESC;

--14. Percentage (%) and Segregation of Casualties by Different Light Conditions

SELECT 
  light_conditions,
  SUM(number_of_casualties) AS total_casualties,
  ROUND(SUM(number_of_casualties) * 100.0 / 
        (SELECT SUM(number_of_casualties) FROM road_accident), 2) AS percentage
FROM road_accident
GROUP BY light_conditions;

--15. Top 10 Local Authority with Highest Total Number of Casualties

SELECT TOP 10
  local_authority,
  SUM(number_of_casualties) AS total_casualties
FROM road_accident
GROUP BY local_authority
ORDER BY total_casualties DESC;