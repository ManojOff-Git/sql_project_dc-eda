--Data Cleaning

-- What i have done here

--Remove Duplicates
--Standardize the data
--Null Handling and Blank Values
--Remove unwanted rows and columns

USE world_layoffs;

SELECT *
FROM layoffs_staging;


-- First we are removing the duplicates 

DROP TABLE IF EXISTS layoffs_staging;
CREATE TABLE layoffs_staging
LIKE layoffs;

INSERT INTO layoffs_staging
SELECT * FROM layoffs;  

SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as Row_num
FROM layoffs_staging;


WITH dup_cte as
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as Row_num
FROM layoffs_staging
)
SELECT *
FROM dup_cte
WHERE Row_num > 1;

SELECT *
FROM layoffs_staging;

DROP TABLE IF EXISTS layoffs_staging2;
CREATE TABLE layoffs_staging2
LIKE layoffs_staging;

ALTER TABLE layoffs_staging2
ADD COLUMN Row_num INT;

INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as Row_num
FROM layoffs_staging;

SELECT *
FROM layoffs_staging2
WHERE Row_num > 1;


DELETE FROM layoffs_staging2
WHERE Row_num > 1;

SELECT *
FROM layoffs_staging2;


--Standardizing the data

USE world_layoffs;
SELECT company
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET company = TRIM(company);


SELECT DISTINCT industry
FROM layoffs_staging2
ORDER BY industry ASC;

UPDATE layoffs_staging2
SET industry = "Crypto"
WHERE industry LIKE "Crypto%";

SELECT DISTINCT country
FROM layoffs_staging2
ORDER BY country;

UPDATE layoffs_staging2
SET country = "United States"
WHERE country LIKE "United S%";

-- OR
UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE "United Sta%";

SELECT *
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`,'%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

-- Handling Null and empty values

USE world_layoffs;
SELECT *
FROM layoffs_staging2
WHERE industry IS NULL 
OR industry = '';

SELECT *
FROM layoffs_staging2
WHERE company = "Airbnb" AND location = "SF Bay Area";
-- since there is an another data of airbnb available with the industry data we can update the other

UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

SELECT t1.industry , t2.industry
FROM layoffs_staging2 as t1
JOIN layoffs_staging2 as t2
    ON t1.company = t2.company

WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

UPDATE layoffs_staging2 as t1
JOIN layoffs_staging2 as t2
    ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

SELECT *
FROM layoffs_staging2;


-- Getting rid of the unneccessary rows
USE world_layoffs;
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off IS NULL
AND total_laid_off IS NULL;

DELETE FROM
layoffs_staging2
WHERE percentage_laid_off IS NULL
AND total_laid_off IS NULL;


ALTER TABLE layoffs_staging2
DROP COLUMN Row_num;

--This is the end of the Data Cleaning Process in this dataset