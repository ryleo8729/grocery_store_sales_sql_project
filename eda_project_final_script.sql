/* ============================================================
   SQL EDA PORTFOLIO PROJECT — COMPLETE SCRIPT
   ============================================================


   ============================================================
   SECTION 1 — SALES & CUSTOMER INSIGHTS
   ============================================================ */

---------------------------------------------------------------
-- 1. Which product category appears in the highest number of orders?
--    (Note: An order with qty 5 counts as ONE order)
---------------------------------------------------------------
SELECT
    p.CategoryID,
    c.CategoryName,
    COUNT(*) AS CategoryCount
FROM sales AS s
JOIN products AS p ON s.ProductID = p.ProductID
JOIN categories AS c ON p.CategoryID = c.CategoryID
GROUP BY p.CategoryID, c.CategoryName
ORDER BY CategoryCount DESC;

---------------------------------------------------------------
-- 2. Which 3 customers have generated the most total revenue?
---------------------------------------------------------------
SELECT TOP 3
    CONCAT_WS(' ', c.FirstName, NULLIF(c.MiddleInitial, 'NULL'), c.LastName) AS FullName,
    c.CustomerID,
    CAST(ROUND(SUM(s.ActualTotalPrice), 2) AS DECIMAL(18,2)) AS TotalSales
FROM sales AS s
JOIN customers AS c ON s.CustomerID = c.CustomerID
GROUP BY c.FirstName, c.MiddleInitial, c.LastName, c.CustomerID
ORDER BY TotalSales DESC;

---------------------------------------------------------------
-- 3. Which 3 customers have placed the highest number of orders?
---------------------------------------------------------------
SELECT TOP 10
    CONCAT_WS(' ', c.FirstName, NULLIF(c.MiddleInitial, 'NULL'), c.LastName) AS FullName,
    c.CustomerID,
    COUNT(*) AS TotalOrders,
    CAST(SUM(s.ActualTotalPrice) AS DECIMAL(18, 2)) AS TotalSales,
    CAST(ROUND(SUM(s.ActualTotalPrice) * 1.0 / COUNT(*), 2) AS DECIMAL(18, 2)) AS AvgPerOrder,
    RANK() OVER (
        ORDER BY COUNT(*) DESC, SUM(s.ActualTotalPrice) DESC
    ) AS SalesRank
FROM sales AS s
JOIN customers AS c ON s.CustomerID = c.CustomerID
GROUP BY c.FirstName, c.MiddleInitial, c.LastName, c.CustomerID
ORDER BY TotalOrders DESC, TotalSales DESC;

---------------------------------------------------------------
-- 4. Which customers place orders most frequently per day?
---------------------------------------------------------------
SELECT TOP 3
    RANK() OVER (ORDER BY OrdersPerDay DESC) AS CustomerRank,
    CustomerID,
    FullName,
    TotalOrders,
    FirstOrderDate,
    LastOrderDate,
    ActiveDays,
    OrdersPerDay
FROM (
    SELECT
        c.CustomerID,
        CONCAT_WS(' ', c.FirstName, NULLIF(c.MiddleInitial, 'NULL'), c.LastName) AS FullName,
        COUNT(*) AS TotalOrders,
        MIN(s.SalesDate) AS FirstOrderDate,
        MAX(s.SalesDate) AS LastOrderDate,
        DATEDIFF(DAY, MIN(s.SalesDate), MAX(s.SalesDate)) AS ActiveDays,
        CASE 
            WHEN DATEDIFF(DAY, MIN(s.SalesDate), MAX(s.SalesDate)) = 0 
                THEN COUNT(*)
            ELSE CAST(COUNT(*) AS FLOAT) 
                 / DATEDIFF(DAY, MIN(s.SalesDate), MAX(s.SalesDate))
        END AS OrdersPerDay
    FROM sales AS s
    JOIN customers AS c ON s.CustomerID = c.CustomerID
    GROUP BY c.CustomerID, c.FirstName, c.MiddleInitial, c.LastName
) AS q
ORDER BY OrdersPerDay DESC;

---------------------------------------------------------------
-- 5. Which country generates the most revenue?
---------------------------------------------------------------
SELECT
    co.CountryName,
    CAST(SUM(sa.ActualTotalPrice) AS DECIMAL(18, 2)) AS TotalRevenue
FROM sales AS sa
JOIN customers AS cu ON sa.CustomerID = cu.CustomerID
JOIN cities AS ci ON cu.CityID = ci.CityID
JOIN countries AS co ON ci.CountryID = co.CountryID
GROUP BY co.CountryName
ORDER BY TotalRevenue DESC;

---------------------------------------------------------------
-- 6. How much money did customers save through discounts?
---------------------------------------------------------------
SELECT
    CAST(ROUND(SUM(TotalPriceBeforeDiscount - ActualTotalPrice), 2) AS DECIMAL(18,2)) AS DiscountAmount
FROM sales;

---------------------------------------------------------------
-- 7. What is the average revenue generated per order?
---------------------------------------------------------------
SELECT 
    CAST(ROUND(AVG(ActualTotalPrice), 2) AS DECIMAL(18,2)) AS AverageSpent
FROM sales;


/* ============================================================
   SECTION 2 — STRING FUNCTIONS & TEXT CLEANING
   ============================================================ */

---------------------------------------------------------------
-- 8. Extract the first letter of each allergy label
---------------------------------------------------------------
SELECT 
    IsAllergic,
    LEFT(IsAllergic, 1) AS Result
FROM products;

---------------------------------------------------------------
-- 9. Construct full customer names (simple version)
---------------------------------------------------------------
SELECT
    CONCAT_WS(' ', FirstName, NULLIF(MiddleInitial, 'NULL'), LastName) AS FullName
FROM customers;

---------------------------------------------------------------
-- 10. Convert literal string 'NULL' in MiddleInitial to actual NULL
---------------------------------------------------------------
SELECT 
    NULLIF(MiddleInitial, 'NULL') AS RealMiddleInitial
FROM customers
ORDER BY RealMiddleInitial;

---------------------------------------------------------------
-- 11. Remove leading/trailing spaces
---------------------------------------------------------------
SELECT 
    TRIM('    Eggs    ') AS Trimmed,
    LTRIM('    Eggs   ') AS LeftTrim,
    RTRIM('    Eggs   ') AS RightTrim;

---------------------------------------------------------------
-- 12. Convert strings to upper/lower case
---------------------------------------------------------------
SELECT
    UPPER(FirstName) AS UpperName,
    LOWER(FirstName) AS LowerName
FROM customers;

---------------------------------------------------------------
-- 13. Replace part of a string using STUFF
---------------------------------------------------------------
SELECT STUFF('Shell fish', 7, 4, 'food') AS NewFood;

---------------------------------------------------------------
-- 14. Convert M/F to full gender names
---------------------------------------------------------------
SELECT
    Gender,
    IIF(Gender = 'M', 'Male', 'Female') AS FullGender
FROM employees;

---------------------------------------------------------------
-- 15. Wrap string in double quotes
---------------------------------------------------------------
SELECT QUOTENAME('Customer Name', '"');


/* ============================================================
   SECTION 3 — DATE & TIME FUNCTIONS
   ============================================================ */

---------------------------------------------------------------
-- 16. Return parts of the current date
---------------------------------------------------------------
SELECT
    CAST(GETDATE() AS date) AS CurrentDate,
    DATEPART(YEAR, GETDATE()) AS Year,
    DATEADD(YEAR, 1, GETDATE()) AS NextYear;

---------------------------------------------------------------
-- 17. Split a date into YYYY, MM, DD
---------------------------------------------------------------
SELECT
    SalesDate,
    FORMAT(SalesDate, 'yyyy') AS YYYY,
    FORMAT(SalesDate, 'MM') AS MM,
    FORMAT(SalesDate, 'dd') AS DD
FROM sales;

---------------------------------------------------------------
-- 18. Retrieve last day of the month
---------------------------------------------------------------
SELECT
    SalesDate,
    EOMONTH(SalesDate) AS EndOfMonth
FROM sales;

---------------------------------------------------------------
-- 19. Return the names of the current month/day/year
---------------------------------------------------------------
SELECT
    DATENAME(month, GETDATE()) AS MonthName,
    DATENAME(day, GETDATE()) AS DayName,
    DATENAME(year, GETDATE()) AS YearName;

---------------------------------------------------------------
-- 20. Check if values are valid dates
---------------------------------------------------------------
SELECT 
    ISDATE('2025-11-10') AS Valid1,
    ISDATE('10/31/2025') AS Valid2,
    ISDATE('2025-13-10') AS Invalid1,
    ISDATE('banana') AS Invalid2;

---------------------------------------------------------------
-- 21. Construct full dates and datetimes
---------------------------------------------------------------
SELECT
    DATEFROMPARTS(2025, 12, 9) AS ConstructedDate,
    DATETIMEFROMPARTS(2025, 12, 9, 8, 30, 10, 100) AS ConstructedDateTime;

---------------------------------------------------------------
-- 22. Group employees by gender and order by ID
---------------------------------------------------------------
SELECT
    *,
    ROW_NUMBER() OVER(
        PARTITION BY CASE WHEN Gender = 'M' THEN 'Male' ELSE 'Other' END
        ORDER BY EmployeeID
    ) AS RowNum
FROM employees;

---------------------------------------------------------------
-- 23. Simple CTE example
---------------------------------------------------------------
WITH CTE_Employee AS (
    SELECT SalesID, CustomerID, SalesDate, ActualTotalPrice
    FROM sales
)
SELECT * FROM CTE_Employee;


/* ============================================================
   SECTION 4 — NUMERIC FUNCTIONS
   ============================================================ */

---------------------------------------------------------------
-- 24. Round numbers up/down
---------------------------------------------------------------
SELECT
    CEILING(4.2) AS Ceil_Pos,
    CEILING(-4.2) AS Ceil_Neg,
    FLOOR(4.2) AS Floor_Pos,
    FLOOR(-4.2) AS Floor_Neg;

---------------------------------------------------------------
-- 25. Absolute value
---------------------------------------------------------------
SELECT ABS(-4) AS AbsoluteValue;

---------------------------------------------------------------
-- 26. Power function
---------------------------------------------------------------
SELECT POWER(4, 3) AS PowerValue;

---------------------------------------------------------------
-- 27. Square root
---------------------------------------------------------------
SELECT SQRT(25) AS SquareRoot;

---------------------------------------------------------------
-- 28. Return signs of numbers
---------------------------------------------------------------
SELECT
    SIGN(-3) AS SignNeg,
    SIGN(0) AS SignZero,
    SIGN(3) AS SignPos;

---------------------------------------------------------------
-- 29. Convert values between data types
---------------------------------------------------------------
SELECT 
    TRY_CAST('123' AS INT) AS AsInt,
    TRY_CAST('123.45' AS FLOAT) AS AsFloat,
    TRY_CAST('ABC' AS INT) AS InvalidInt;

---------------------------------------------------------------
-- 30. What are the database name, schema, and number of rows?
---------------------------------------------------------------
SELECT 
    DB_NAME() AS DatabaseName,
    SCHEMA_NAME() AS SchemaName,
    COUNT(*) AS TotalRows
FROM sales;


/* ============================================================
   SECTION 5 — AGGREGATIONS & WINDOW FUNCTIONS
   ============================================================ */

---------------------------------------------------------------
-- 31. Divide employees into 4 tenure groups with NTILE
---------------------------------------------------------------
SELECT
    FirstName,
    MiddleInitial,
    LastName,
    NTILE(4) OVER (ORDER BY HireDate DESC) AS HireDateQuartile
FROM employees;

---------------------------------------------------------------
-- 32. Running total of sales by product
---------------------------------------------------------------

SELECT
    s.SalesID,
    s.SalesDate,
    s.ProductID,
    p.ProductName,
    s.ActualTotalPrice,
    SUM(s.ActualTotalPrice) OVER (
        PARTITION BY s.ProductID
        ORDER BY s.SalesDate
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotal
FROM sales AS s
LEFT JOIN products AS p
    ON s.ProductID = p.ProductID
ORDER BY s.ProductID, s.SalesDate;


---------------------------------------------------------------
-- 33. Running total by salesperson
---------------------------------------------------------------
SELECT
    SalesPersonID,
    ActualTotalPrice,
    SUM(ActualTotalPrice) OVER (
        PARTITION BY SalesPersonID
        ORDER BY ActualTotalPrice DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotal
FROM sales
ORDER BY SalesPersonID, ActualTotalPrice DESC;

---------------------------------------------------------------
-- 34. Moving average (cumulative) by salesperson
---------------------------------------------------------------
SELECT
    SalesPersonID,
    ActualTotalPrice,
    AVG(ActualTotalPrice) OVER (
        PARTITION BY SalesPersonID
        ORDER BY ActualTotalPrice
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS MovingAvg
FROM sales;

---------------------------------------------------------------
-- 35. Cumulative count of high-value orders (> $50)
---------------------------------------------------------------
SELECT
    SalesPersonID,
    ActualTotalPrice,
    SUM(CASE WHEN ActualTotalPrice > 50 THEN 1 ELSE 0 END)
        OVER (
            PARTITION BY SalesPersonID
            ORDER BY ActualTotalPrice
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS CumulativeHighValueOrders
FROM sales
WHERE ActualTotalPrice > 49
ORDER BY SalesPersonID;


/* ============================================================
   SECTION 6 — ADVANCED STRING & GROUPING
   ============================================================ */

---------------------------------------------------------------
-- 36. Group categories and list their products
---------------------------------------------------------------
SELECT 
    c.CategoryName,
    STRING_AGG(p.ProductName, ', ')
        WITHIN GROUP (ORDER BY p.ProductName) AS Products
FROM products AS p
JOIN categories AS c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName;


/* ============================================================
   SECTION 7 — TEMP TABLES, METADATA, AND UTILITY
   ============================================================ */

---------------------------------------------------------------
-- 37. Temp tables example
---------------------------------------------------------------
CREATE TABLE #temp_table (
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

INSERT INTO #temp_table VALUES ('Ryan', 'Leon');

SELECT * FROM #temp_table;

---------------------------------------------------------------
-- 38. Temp table populated from Countries table
---------------------------------------------------------------
CREATE TABLE #temp_table_countries (
    CountryID INT,
    CountryName VARCHAR(50),
    CountryCode VARCHAR(50)
);

INSERT INTO #temp_table_countries
SELECT *
FROM countries
WHERE CountryID < 20;

SELECT * FROM #temp_table_countries;

---------------------------------------------------------------
-- 39. Retrieve object ID for a table
---------------------------------------------------------------
SELECT OBJECT_ID('dbo.sales') AS ObjectID;
