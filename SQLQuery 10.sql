use marketing;

select * from market;

-- 1

create procedure get_market
as
begin
   select *
   from market
   order by ID desc;
end;

exec get_market;

-- 2

create procedure get_mark
as
begin
    select * from market
    where marital_status = 'single';
end;

exec get_mark;

-- 3

create procedure get_marketing
as
begin
    select COUNT(*)
    from market
    where marital_status = 'single';
end;

exec get_marketing;

-- 4

create procedure get_mkt
as
begin
     select SUM(income)
     from market
     where year_birth = 1985;
end;

exec get_mkt;

-- 5

create procedure mark_get
     @maried_sta varchar(100)
as
begin
     select *
     from market
     where education = 'graduation'
     and marital_status = @maried_sta;
end;

exec mark_get @maried_sta = 'single';

