SELECT * FROM layoffs;

select *,
ROW_NUMBER() over(
partition by company, location, industry,total_laid_off,`date`) row_num
from layoffs;

with duplicate_cte AS
(select *,
ROW_NUMBER() over(
partition by company, location, industry,total_laid_off,`date`) row_num
from layoffs
)
select *
from duplicate_cte
where row_num>1;

create table layoff_staging
like layoffs;

select *
from layoff_staging;

insert layoff_staging
select *
from layoffs;

select *
from layoff_staging;

select *,
ROW_NUMBER() over(
partition by company, location, industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) row_num
from layoff_staging;

with duplicate_cte AS
(select *,
ROW_NUMBER() over(
partition by company, location, industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) row_num
from layoff_staging
)
select *
from duplicate_cte
where row_num>1;




 CREATE TABLE `layoff_staging2` (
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
) ;

insert into layoff_staging2
select *,
ROW_NUMBER() over(
partition by company, location, industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) row_num
from layoff_staging;

select *
from layoff_staging2;

select *
from layoff_staging2
where row_num>1;


delete
from layoff_staging2
where row_num>1;






