create database carsmodel;
use carsmodel;

CREATE TABLE cars (
Make VARCHAR(100),
Model VARCHAR(100),
Year int,
Value DECIMAL(10,2)
);

exec sp_help cars;

INSERT INTO cars VALUES
('Porsche', '911 GT3', 2020, 169700),
('Porsche', 'Cayman GT4', 2018, 118000),
('Porsche', 'Panamera', 2022, 113200),
('Porsche', 'Macan', 2019, 27400),
('Porsche', '718 Boxster', 2017, 48880),
('Ferrari', '488 GTB', 2015, 254750),
('Ferrari', 'F8 Tributo', 2019, 375000),
('Ferrari', 'SF90 Stradale', 2020, 627000),
('Ferrari', '812 Superfast', 2017, 335300),
('Ferrari', 'GTC4Lusso', 2016, 268000);

SELECT * FROM cars;

create procedure get_all_cars
as 
begin
  select * from cars
  order by make,value desc;
end;

exec get_all_cars;

create procedure get_car_year(
         @year_filter int
)
as
begin 
    select * from cars
    where year=@year_filter
    order by make,value desc;
end;

exec get_car_year @year_filter = 2020;

CREATE TABLE #car_updates (
	model VARCHAR(100),
    fuel_type VARCHAR(100),
    mileage DECIMAL(10,2)
    );

INSERT INTO #car_updates values
('911 GT3', 'petrol', 18.5),
('Cayman GT4','petrol',22.4),
( 'Panamera', 'Diesel', 25.0),
( 'Macan', 'petrol', 20.0),
('718 Boxster', 'Diesel',16.0 ),
('488 GTB', 'petrol', 18.5),
( 'F8 Tributo', 'Diesel',17.9),
( 'SF90 Stradale','Diesel', 18.5 ),
( '812 Superfast', 'Diesel',17.4 ),
( 'GTC4Lusso', 'Diesel',16.89);

ALTER TABLE cars
ADD fuel_type VARCHAR(100);

ALTER TABLE cars
ADD mileage DECIMAL(10,2);

update c
set 
   fuel_type =U.fuel_type,
   mileage =U.mileage
from cars c
join #car_updates u
on c.model = u.model;

select * from cars;

create procedure get_car_stats
     @year_filter int,
     @cars_number int output,
     @min_value decimal(10,2) output,
     @max_value decimal(10,2) output,
     @avg_value decimal(10,2) output
as 
begin
select
    @cars_number = COUNT(*),
    @min_value= MIN(value),
    @max_value= Max(value),
    @avg_value= avg(value)

create procedure get_cars_fuel(
       @add_fuel_type varchar(100)
    )
as
begin
   select * from cars 
   where fuel_type = @add_fuel_type
end;

exec get_cars_fuel @add_fuel_type ='petrol';