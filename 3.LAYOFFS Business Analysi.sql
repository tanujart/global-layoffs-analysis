USE LayoffDB;

-- 21. Top 10 Companies by Total Layoffs

SELECT TOP 10
    company,
    SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS
GROUP BY company
ORDER BY Total_Laid_Off DESC;

-- 22. Top 10 Countries by Total Layoffs

SELECT TOP 10
    country,
    SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS
GROUP BY country
ORDER BY Total_Laid_Off DESC;

-- 23. Top Industries by Total Layoffs

SELECT
    industry,
    SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS
GROUP BY industry
ORDER BY Total_Laid_Off DESC;

-- 24. Layoffs by Year

SELECT
    YEAR([date]) AS Layoff_Year,
    SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS
GROUP BY YEAR([date])
ORDER BY Layoff_Year;

-- 25. Layoffs by Month

SELECT
    YEAR([date]) AS Year,
    MONTH([date]) AS Month,
    SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS
GROUP BY
YEAR([date]),
MONTH([date])
ORDER BY
Year,
Month;

-- 26. Average Layoffs by Industry

SELECT
    industry,
    AVG(total_laid_off) AS Average_Layoffs
FROM LAYOFFS
GROUP BY industry
ORDER BY Average_Layoffs DESC;

-- 27. Companies with 100% Layoffs

SELECT
company,
country,
industry,
total_laid_off,
percentage_laid_off
FROM LAYOFFS
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;

-- 28. Layoffs by Company Stage

SELECT
stage,
SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS
GROUP BY stage
ORDER BY Total_Laid_Off DESC;

-- 29. Funding Raised vs Layoffs

SELECT TOP 20
company,
funds_raised,
total_laid_off
FROM LAYOFFS
ORDER BY funds_raised DESC;

-- 30. Top 10 Locations by Layoffs-

SELECT TOP 10
location,
SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS
GROUP BY location
ORDER BY Total_Laid_Off DESC;