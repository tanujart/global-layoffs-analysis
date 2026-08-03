USE LayoffDB;

-- 1. Rank Companies by Total Layoffs

SELECT
    company,
    SUM(total_laid_off) AS Total_Laid_Off,
    RANK() OVER(ORDER BY SUM(total_laid_off) DESC) AS Company_Rank
FROM LAYOFFS
GROUP BY company;

-- 2. Dense Rank Countries by Total Layoffs

SELECT
    country,
    SUM(total_laid_off) AS Total_Laid_Off,
    DENSE_RANK() OVER(ORDER BY SUM(total_laid_off) DESC) AS Country_Rank
FROM LAYOFFS
GROUP BY country;

-- 3. Row Number for Each Layoff Event

SELECT
    company,
    country,
    [date],
    total_laid_off,
    ROW_NUMBER() OVER(ORDER BY [date], company) AS Row_Number
FROM LAYOFFS;


-- 4. Running Total of Layoffs

SELECT
    [date],
    SUM(total_laid_off) AS Daily_Layoffs,
    SUM(SUM(total_laid_off))
    OVER(ORDER BY [date]) AS Running_Total
FROM LAYOFFS
GROUP BY [date]
ORDER BY [date];


-- 5. Rolling 3 Month Average

WITH MonthlyLayoffs AS
(
SELECT
    YEAR([date]) AS Year,
    MONTH([date]) AS Month,
    SUM(total_laid_off) AS Monthly_Layoffs
FROM LAYOFFS
GROUP BY
    YEAR([date]),
    MONTH([date])
)

SELECT
    Year,
    Month,
    Monthly_Layoffs,
    AVG(Monthly_Layoffs)
    OVER
    (
        ORDER BY Year,Month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Rolling_3_Month_Average
FROM MonthlyLayoffs;


-- 6. Previous Month Layoffs

WITH MonthlyLayoffs AS
(
SELECT
    YEAR([date]) AS Year,
    MONTH([date]) AS Month,
    SUM(total_laid_off) AS Monthly_Layoffs
FROM LAYOFFS
GROUP BY
    YEAR([date]),
    MONTH([date])
)

SELECT
    *,
    LAG(Monthly_Layoffs)
    OVER(ORDER BY Year,Month) AS Previous_Month
FROM MonthlyLayoffs;


-- 7. Next Month Layoffs

WITH MonthlyLayoffs AS
(
SELECT
    YEAR([date]) AS Year,
    MONTH([date]) AS Month,
    SUM(total_laid_off) AS Monthly_Layoffs
FROM LAYOFFS
GROUP BY
    YEAR([date]),
    MONTH([date])
)

SELECT
    *,
    LEAD(Monthly_Layoffs)
    OVER(ORDER BY Year,Month) AS Next_Month
FROM MonthlyLayoffs;


-- 8. Top 5 Companies in Each Country

WITH CompanyRank AS
(
SELECT
    company,
    country,
    SUM(total_laid_off) AS Total_Laid_Off,
    ROW_NUMBER()
    OVER
    (
        PARTITION BY country
        ORDER BY SUM(total_laid_off) DESC
    ) AS RN
FROM LAYOFFS
GROUP BY
    company,
    country
)

SELECT *
FROM CompanyRank
WHERE RN<=5;


-- 9. Company Contribution Percentage

SELECT
    company,
    SUM(total_laid_off) AS Total_Laid_Off,
    ROUND
    (
        100.0*SUM(total_laid_off)/
        SUM(SUM(total_laid_off)) OVER(),
        2
    ) AS Contribution_Percentage
FROM LAYOFFS
GROUP BY company
ORDER BY Contribution_Percentage DESC;


-- 10. Companies Above Average Layoffs

WITH CompanyTotals AS
(
SELECT
    company,
    SUM(total_laid_off) AS Total_Laid_Off
FROM LAYOFFS
GROUP BY company
)

SELECT *
FROM CompanyTotals
WHERE Total_Laid_Off >
(
SELECT AVG(Total_Laid_Off)
FROM CompanyTotals
)
ORDER BY Total_Laid_Off DESC;

-- 11. Country Contribution Percentage

SELECT
    country,
    SUM(total_laid_off) AS Total_Laid_Off,
    ROUND(
        100.0 * SUM(total_laid_off) /
        SUM(SUM(total_laid_off)) OVER(),
        2
    ) AS Contribution_Percentage
FROM LAYOFFS
GROUP BY country
ORDER BY Contribution_Percentage DESC;


-- 12. Industry Rank by Layoffs

SELECT
    industry,
    SUM(total_laid_off) AS Total_Laid_Off,
    RANK() OVER(ORDER BY SUM(total_laid_off) DESC) AS Industry_Rank
FROM LAYOFFS
GROUP BY industry;


-- 13. Monthly Growth Rate

WITH MonthlyLayoffs AS
(
SELECT
    YEAR([date]) AS Year,
    MONTH([date]) AS Month,
    SUM(total_laid_off) AS Monthly_Layoffs
FROM LAYOFFS
GROUP BY YEAR([date]), MONTH([date])
)

SELECT
    *,
    LAG(Monthly_Layoffs) OVER(ORDER BY Year, Month) AS Previous_Month,
    Monthly_Layoffs -
    LAG(Monthly_Layoffs) OVER(ORDER BY Year, Month) AS Growth
FROM MonthlyLayoffs;


-- 14. Create Company Summary View

GO
CREATE VIEW vw_CompanySummary
AS
SELECT
    company,
    SUM(total_laid_off) AS Total_Laid_Off,
    AVG(total_laid_off) AS Average_Layoffs
FROM LAYOFFS
GROUP BY company;
GO


-- 15. Create Country Summary View

GO
CREATE VIEW vw_CountrySummary
AS
SELECT
    country,
    SUM(total_laid_off) AS Total_Laid_Off,
    COUNT(DISTINCT company) AS Companies
FROM LAYOFFS
GROUP BY country;
GO


-- 16. Create Industry Summary View

GO
CREATE VIEW vw_IndustrySummary
AS
SELECT
    industry,
    SUM(total_laid_off) AS Total_Laid_Off,
    AVG(total_laid_off) AS Average_Layoffs
FROM LAYOFFS
GROUP BY industry;
GO


-- 17. View Company Summary

SELECT *
FROM vw_CompanySummary
ORDER BY Total_Laid_Off DESC;


-- 18. Create Procedure - Top Companies
GO
CREATE PROCEDURE sp_TopCompanies
AS
BEGIN
    SELECT TOP 10
        company,
        SUM(total_laid_off) AS Total_Laid_Off
    FROM LAYOFFS
    GROUP BY company
    ORDER BY Total_Laid_Off DESC;
END;
GO


-- 19. Create Procedure - Company by Country

GO
CREATE PROCEDURE sp_CompanyByCountry
    @CountryName VARCHAR(100)
AS
BEGIN
    SELECT
        company,
        SUM(total_laid_off) AS Total_Laid_Off
    FROM LAYOFFS
    WHERE country = @CountryName
    GROUP BY company
    ORDER BY Total_Laid_Off DESC;
END;
GO


-- 20. Execute Stored Procedures

EXEC sp_TopCompanies;

EXEC sp_CompanyByCountry
    @CountryName = 'United States';