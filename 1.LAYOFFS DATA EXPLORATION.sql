CREATE DATABASE LayoffDB;
USE LayoffDB;



-- 1. Total Records

SELECT COUNT(*) AS Total_Records
FROM LAYOFFS;

-- 2. Total Companies

SELECT COUNT(DISTINCT company) AS Total_Companies
FROM LAYOFFS;

-- 3. Total Countries

SELECT COUNT(DISTINCT country) AS Total_Countries
FROM LAYOFFS;

-- 4. Total Industries

SELECT COUNT(DISTINCT industry) AS Total_Industries
FROM LAYOFFS;

-- 5. Total Employees Laid Off

SELECT SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS;

-- 6. Average Layoffs

SELECT AVG(total_laid_off) AS Average_Layoffs
FROM LAYOFFS;

-- 7. Maximum Layoffs

SELECT MAX(total_laid_off) AS Maximum_Layoffs
FROM LAYOFFS;

-- 8. Earliest Layoff Date

SELECT MIN(date) AS Earliest_Date
FROM LAYOFFS;

-- 9. Latest Layoff Date

SELECT MAX(date) AS Latest_Date
FROM LAYOFFS;

-- 10. Top 10 Companies by Number of Records

SELECT TOP 10
    company,
    COUNT(*) AS Records
FROM LAYOFFS
GROUP BY company
ORDER BY Records DESC;