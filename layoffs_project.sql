select*
from world_layoffs.layoffs;

create table world_layoffs.layoffs_staging
like world_layoffs.layoffs;

insert into world_layoffs.layoffs_staging
select *
from world_layoffs.layoffs;

truncate table world_layoffs.layoffs_staging;

insert into world_layoffs.layoffs_staging
select *
from world_layoffs.layoffs;

select count(*)
from world_layoffs.layoffs_staging;

select *,
row_number() over(
partition by company, location, stage, country, industry, total_laid_off, percentage_laid_off, date, funds_raised_millions) AS row_num
from world_layoffs.layoffs_staging;

with duplicate_cte as
(
select *,
row_number() over (
partition by company, location, stage, country, industry, total_laid_off, percentage_laid_off, date, funds_raised_millions) as row_num
from world_layoffs.layoffs_staging)
delete
from duplicate_cte
where row_num >1;

alter table world_layoffs.layoffs_staging2


select *
from world_layoffs.layoffs_staging
where company = 'casper';

create table world_layoffs.layoffs_staging2
like world_layoffs.layoffs_staging;

alter table world_layoffs.layoffs_staging2
add column row_num int; 

insert into world_layoffs.layoffs_staging2
select*,
row_number() over(
partition by company, location, stage, country, industry, total_laid_off, percentage_laid_off, date, funds_raised_millions) AS row_num
from world_layoffs.layoffs_staging;

select *
from world_layoffs.layoffs_staging2;

select * 
from world_layoffs.layoffs_staging2
where row_num > 1;

delete
from world_layoffs.layoffs_staging2
where row_num > 1;

set sql_safe_updates = 1;

select count(*)
from world_layoffs.layoffs_staging2;

select stage, trim(stage)
from world_layoffs.layoffs_staging2
where length(stage) != length(trim(stage));

update world_layoffs.layoffs_staging2
set location= trim(location);

select distinct industry
from world_layoffs.layoffs_staging2
order by 1;

select industry, count(*)
from world_layoffs.layoffs_staging2
where industry like 'crypto%'
group by industry;

update world_layoffs.layoffs_staging2
set industry = 'Crypto'
where industry like 'crypto%';

select industry
from world_layoffs.layoffs_staging2;

select industry, count(*)
from world_layoffs.layoffs_staging2
where industry like 'Crypto%'
group by industry;

select distinct industry
from world_layoffs.layoffs_staging2
order by 1;

select distinct country
from world_layoffs.layoffs_staging2
order by 1;

select distinct country
from world_layoffs.layoffs_staging2
where country like 'united%'
order by 1; 

set sql_safe_updates = 1;

update world_layoffs.layoffs_staging2
set country = 'United States'
where country like 'United States%';

select date
from world_layoffs.layoffs_staging2
limit 10;

select 'date',
str_to_date(date, '%m/%d/%Y')
from world_layoffs.layoffs_staging2
limit 10;

select date,
str_to_date(date, '%m/%d/%Y') as real_date,
date_format(str_to_date(date, '%m/%d/%Y'), '%d/%m/%Y') as day_first
from world_layoffs.layoffs_staging2
limit 10;

set sql_safe_updates = 1;
update world_layoffs.layoffs_staging2
set date = str_to_date(date, '%m/%d/%Y');

select *
from world_layoffs.layoffs_staging2
where date is null;

alter table
world_layoffs.layoffs_staging2
modify column date date;

describe world_layoffs.layoffs_staging2;

select *
from world_layoffs.layoffs_staging2
where industry is null
or industry = '';

select *
from world_layoffs.layoffs_staging2
where industry is null
or industry = '';

set sql_safe_updates = 1;

update world_layoffs.layoffs_staging2
set industry = null
where industry = '';

select t1.company, t1.industry, t2.industry
from world_layoffs.layoffs_staging2 t1
join world_layoffs.layoffs_staging2 t2
on t1.company = t2.company
where t1.industry is null
and t2.industry is not null;

update world_layoffs.layoffs_staging2 t1
join world_layoffs.layoffs_staging2 t2
on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null
and t2.industry is not null;

select *
from world_layoffs.layoffs_staging2
where industry is null
or industry = '';

select count(*)
from world_layoffs.layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

select *
from world_layoffs.layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null
limit 10
;

set sql_safe_updates = 1;

delete from world_layoffs.layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

select count(*)
from world_layoffs.layoffs_staging2;

alter table world_layoffs.layoffs_staging2
drop column row_num;

select *
from world_layoffs.layoffs_staging2;

SELECT max(total_laid_off), max(percentage_laid_off)
from world_layoffs.layoffs_staging2;

select count(*)
from world_layoffs.layoffs_staging2
where total_laid_off is null and percentage_laid_off is null;

describe world_layoffs.layoffs_staging2;

select * 
from world_layoffs.layoffs_staging2
where total_laid_off = 12000;

select *
from world_layoffs.layoffs_staging2
where percentage_laid_off =1
order by funds_raised_millions desc;

select company, sum(total_laid_off)
from world_layoffs.layoffs_staging2
group by company
order by 2 desc;

select year(date), sum(total_laid_off)
from world_layoffs.layoffs_staging2
group by year(date)
order by 1;

select min(date), max(date)
from world_layoffs.layoffs_staging2;

select industry, sum(total_laid_off)
from world_layoffs.layoffs_staging2
group by industry
order by 2 desc;

select country, sum(total_laid_off)
from world_layoffs.layoffs_staging2
group by country
order by 2 desc;

with rolling_total as (
select substring(date,1,7) as month, sum(total_laid_off) as total_off
from world_layoffs.layoffs_staging2
where substring(date,1,7) is not null
group by month
order by 1
)
select month, total_off, sum(total_off) over (order by month) as rolling_total
from rolling_total;

select substring(date,1,7) as month, sum(total_laid_off) as total_off
from world_layoffs.layoffs_staging2
where substring(date,1,7) is not null
group by month
order by 2 desc
limit 5;

with company_year (company, years, total_laid_off) as (
select company, year(date), sum(total_laid_off)
from world_layoffs.layoffs_staging2
group by company, year(date)
),
company_year_rank as(
select*, dense_rank() over (partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null
)
select* from company_year_rank
where ranking <= 5; 

with company_year (company, years, total_laid_off) as (
select company, year(date), sum(total_laid_off)
from world_layoffs.layoffs_staging2
group by company, year(date)
),
company_year_rank as (
select *, dense_rank() over (partition by years order by total_laid_off desc)as ranking
from company_year
where years is not null
)
select * from company_year_rank
where years = 2022 and ranking <=5; 