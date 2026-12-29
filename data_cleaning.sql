-- Global Tech Layoffs: Data Cleaning (MySQL)
-- Author: Salah Hamed

-- 0. Look at the raw data
select*
from layoffss;

-- 1. Create a staging copy so the raw table stays unchanged
create table salah_b
like layoffss;

insert salah_b
select *
from layoffss;

select*
from salah_b;

-- 2. Find and remove duplicates
select*,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions)as row_num
from salah_b;

CREATE TABLE `salah_b2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into salah_b2
select*,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions)as row_num
from salah_b;

delete
from salah_b2
where row_num>1;

select*
from salah_b2;

-- 3. Standardize the data
-- 3.1 Trim extra spaces from company names
select distinct company
from salah_b2;

select company ,trim(company)
from salah_b2;

update salah_b2
set company =trim(company);

-- 3.2 Merge the different Crypto labels into one
select distinct industry
from salah_b2
order by industry;

select industry
from salah_b2
where industry like 'Crypto%';

update salah_b2
set industry = 'Crypto'
where industry like 'Crypto%';

-- 3.3 Check locations, and remove the trailing dot from country names
select distinct location
from salah_b2
order by location;

select distinct country
from salah_b2
order by country;

select country
from salah_b2
where country like 'United States%';

select distinct  country ,trim(trailing '.' from country)
from salah_b2
order by country;

update salah_b2
set country = trim(trailing '.' from country)
where country like 'United States%';

-- 3.4 Convert the date column from text to DATE
select `date`
from salah_b2;

update salah_b2
set `date` =str_to_date(`date`,'%m/%d/%Y');

alter table salah_b2
modify column `date` date;

-- 4. Null and blank values
-- 4.1 Check rows with no layoff figures
select*
from salah_b2
where total_laid_off is null
and percentage_laid_off is null;

-- 4.2 Fill missing industries from other rows of the same company
select *
from salah_b2
where industry is null
or industry= '';

update salah_b2
set industry = null
where industry='' ;

select *
from salah_b2
where company = 'airbnb';
    
select s1.industry ,s2.industry
from salah_b2 s1
join salah_b2 s2
	on s1.company=s2.company
and s1.location = s2.location
where (s1.industry is null or s1.industry ='')
and s2.industry is not null;

update salah_b2 s1
join salah_b2 s2
	on s1.company=s2.company
and s1.location = s2.location
set s1.industry=s2.industry
where s1.industry is null 
and s2.industry is not null;

-- 5. Delete rows with no layoff figures, then drop the helper column
delete 
from salah_b2
where total_laid_off is null
and percentage_laid_off is null;

select * 
from salah_b2;

alter table salah_b2
drop column row_num;
