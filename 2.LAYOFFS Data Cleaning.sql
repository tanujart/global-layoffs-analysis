USE LayoffDB;

-- 1. View Complete Dataset

SELECT *
FROM LAYOFFS;


-- 2. Check for Duplicate Records

SELECT  company,
		location,
		industry,
		total_laid_off,
		percentage_laid_off,
		[date],
		country,
		stage,
		funds_raised,
COUNT(*) AS Duplicate_Count
FROM LAYOFFS
GROUP BY company,location,industry,total_laid_off,percentage_laid_off,[date],country,stage,funds_raised
HAVING COUNT(*) > 1;


-- 3. Check NULL Values

SELECT *
FROM LAYOFFS
WHERE company IS NULL
   OR location IS NULL
   OR industry IS NULL
   OR total_laid_off IS NULL
   OR percentage_laid_off IS NULL
   OR country IS NULL
   OR stage IS NULL
   OR funds_raised IS NULL;


-- 4. Check Blank Company Names

SELECT *
FROM LAYOFFS
WHERE company='';


-- 5. Check Blank Industries

SELECT *
FROM LAYOFFS
WHERE industry='';


-- 6. Check Blank Countries

SELECT *
FROM LAYOFFS
WHERE country='';


-- 7. Remove Leading & Trailing Spaces

UPDATE LAYOFFS
SET
company = LTRIM(RTRIM(company)),
location = LTRIM(RTRIM(location)),
industry = LTRIM(RTRIM(industry)),
country = LTRIM(RTRIM(country)),
stage = LTRIM(RTRIM(stage));


-- 8. Standardize Country Names

UPDATE LAYOFFS
SET country='United States'
WHERE country IN ('United States.','USA','US','U.S.');

UPDATE LAYOFFS
SET country='United Kingdom'
WHERE country IN ('UK','U.K.');


-- 9. Standardize Industry Names

UPDATE LAYOFFS
SET industry='Crypto'
WHERE industry LIKE 'Crypto%';

UPDATE LAYOFFS
SET industry='Finance'
WHERE industry LIKE 'Fintech%';


-- 10. Find Missing total_laid_off

SELECT *
FROM LAYOFFS
WHERE total_laid_off IS NULL;


-- 11. Find Missing percentage_laid_off

SELECT *
FROM LAYOFFS
WHERE percentage_laid_off IS NULL;


-- 12. Find Missing Funds Raised

SELECT *
FROM LAYOFFS
WHERE funds_raised IS NULL;


-- 13. Check Date Format

SELECT
[date],
TRY_CONVERT(date,[date]) AS Converted_Date
FROM LAYOFFS;


-- 14. Update Date Column
-- Run ONLY if [date] is stored as VARCHAR

UPDATE LAYOFFS
SET [date]=TRY_CONVERT(date,[date]);


-- 15. Verify Date Conversion

SELECT TOP 20
[date]
FROM LAYOFFS
ORDER BY [date];


-- 16. Remove Fully Blank Records

DELETE FROM LAYOFFS
WHERE company IS NULL
AND location IS NULL
AND industry IS NULL
AND total_laid_off IS NULL
AND percentage_laid_off IS NULL
AND country IS NULL
AND stage IS NULL
AND funds_raised IS NULL;


-- 17. Verify Clean Dataset

SELECT *
FROM LAYOFFS;


-- 18. Total Records After Cleaning

SELECT COUNT(*) AS Total_Records
FROM LAYOFFS;


-- 19. Total Distinct Companies

SELECT COUNT(DISTINCT company) AS Companies
FROM LAYOFFS;


-- 20. Total Distinct Countries

SELECT COUNT(DISTINCT country) AS Countries
FROM LAYOFFS;