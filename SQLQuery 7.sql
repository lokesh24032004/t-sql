use road;
select * from acc;

-- cy_casualties (current year casualties)

select sum(number_of_casualties) total_casual
from acc
where year(accident_date) = 2022;

-- 2

with cy_accident as(
    select sum (number_of_casualties) 'current year - casulaties - 2022'
    from acc
    where year (accident_date) = 2022
),
py_accidents as (
    select sum(number_of_casualties) 'previous year - casualties - 2021'
    from acc
    where year (accident_date) = 2021
)
select * from cy_accident,py_accidents;

-- fatal,serious,slight - 2022;

with fat_al as(
select sum(number_of_casualties) total_fatal
from acc
where (accident_severity)= 'fatal' and YEAR(accident_date) = 2022
),
seri_ous as(
select sum(number_of_casualties) total_serious
from acc
where (accident_severity)= 'serious' and YEAR(accident_date) = 2022
),
sli_ght as(
select sum(number_of_casualties) total_slight
from acc
where (accident_severity)= 'slight' and YEAR(accident_date) = 2022
)
select * from fat_al,seri_ous,sli_ght
  
  -- total number (fatal,serious,slight) casualties

with fatal_1 as(
select sum(number_of_casualties) total_fatal
from acc
where (accident_severity)= 'fatal'
),
serious_1 as(
select sum(number_of_casualties) total_serious
from acc
where (accident_severity)= 'serious'
),
slight_1 as(
select sum(number_of_casualties) total_slight
from acc
where (accident_severity)= 'slight'
)
select * from fatal_1,serious_1,slight_1

-- percentage(%) of accidents

select CAST(sum (number_of_casualties) as decimal(10,2)) * 100/
(select (CAST(sum (number_of_casualties) as decimal(10,2)))
from acc) slight_percent
from acc
where accident_severity = 'slight';

select
CAST(sum(case 
        when accident_severity = 'slight' then  number_of_casualties else 0 end) * 100.0
        / nullif(sum(number_of_casualties),0) as decimal(10,2))
        as serious
        from acc;

with fat_per as(
select
CAST(sum(case 
        when accident_severity = 'fatal' then  number_of_casualties else 0 end) * 100.0
        / nullif(sum(number_of_casualties),0) as decimal(10,2))
        as serious
        from acc
),
ser_per as(
select
CAST(sum(case 
        when accident_severity = 'serious' then  number_of_casualties else 0 end) * 100.0
        / nullif(sum(number_of_casualties),0) as decimal(10,2))
        as serious
        from acc
),
sli_per as(
select
CAST(sum(case 
        when accident_severity = 'slight' then  number_of_casualties else 0 end) * 100.0
        / nullif(sum(number_of_casualties),0) as decimal(10,2))
        as serious
        from acc
)
select * from fat_per,ser_per,sli_per;

-- vehcle group

select 
    case
      when vehicle_type IN ('agricultural vehicle') then 'agricultural'
      when vehicle_type in ('car','taxi/private hire car') then 'cars'
      when vehicle_type in ('motorcycle 125cc and under ', ' motorcycle 50cc and under ','motorcycle over 500cc','motorcycle over 125cc and upto 500cc') then 'bikes'
      when vehicle_type in ('busor coach (17 or more pass seats )','minibus (8 - 16 passemger seats)') then 'buses'
      when vehicle_type in ('van / goods 3.5 tonnes mgw or under','goods over 3.5t. and under  7.5t','goods 7.5 tonnes mgw and over') then 'van'
      else 'other vehicles'
      end as ['vehicle group],
      sum (number_of_casualties) total_number
from acc
group by 
case
      when vehicle_type IN ('agricultural vehicle') then 'agricultural'
      when vehicle_type in ('car','taxi/private hire car') then 'cars'
      when vehicle_type in ('motorcycle 125cc and under ', ' motorcycle 50cc and under ','motorcycle over 500cc','motorcycle over 125cc and upto 500cc') then 'bikes'
      when vehicle_type in ('busor coach (17 or more pass seats )','minibus (8 - 16 passemger seats)') then 'buses'
      when vehicle_type in ('van / goods 3.5 tonnes mgw or under','goods over 3.5t. and under  7.5t','goods 7.5 tonnes mgw and over') then 'van'
      else 'other vehicles'
      end
order by sum (number_of_casualties) desc;

-- area - wise percentage (%) and total number of casualties 
