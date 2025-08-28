select ROUND(1590.8994,2);
select ABS(-15);
SELECT CEILING(45.3);  -- Largest 
SELECT FLOOR(45.3);  -- Smallest
select POWER(2,3) as 'power'
select SQRT(16) as 'square root'
select 10 % 3 as 'modulus'
select ROUND(rand(),2) as 'random numbers'
select ROUND(pi(),2) as 'value of pi'
select least(10,9);
select LEN('mysql');
select upper ('abcd');
select LOWER('ABCD');
select LTRIM('      hi');
select RTRIM('hi          ');
select TRIM('  hi   ');
select LEFT('mysql',2);
select RIGHT('mysql',2);
select CHARINDEX('y','mysql');
select SUBSTRING('mysql',2,4);
select REPLACE('musql','u','y');
select REVERSE('loki');
select LEFT(replicate('*',5)+'sql',8);
select RIGHT(replicate('*',3)+'sql',8);
select GETDATE();
select YEAR('2025-05-01');
select MONTH('2025-05-01');
select DAY('2025-05-01');
select DATEPART(hour,'12:11:19');
select DATEPART(MINUTE,'12:11:19');
select DATEPART(SECOND,'12:11:19');
select DATEPART(NANOSECOND,'12:11:19:77:');
select DATEPART(MILLISECOND,'12:11:19:77:');
select DATENAME(weekday,(2025-04-04));
select DATEADD(day,5,'2025-08-09');
select DATEDIFF(day,'2024-09-08' , '2025-01-01');
select DATEDIFF(MONTH,'2024-09-08' , '2025-01-01');
select convert(date,'09-09-2025');