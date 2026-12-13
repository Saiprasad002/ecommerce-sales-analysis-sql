
-- E-COMMERCE SALES ANALYSIS
-- Tool: SQLite
-- Dataset: UCI Online Retail Dataset

-- 1. Total Revenue
SELECT ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM orders;

-- 2. Total Transaction Records
SELECT COUNT(*) AS Total_Transactions
FROM orders;

-- 3. Unique Customers
SELECT COUNT(DISTINCT CustomerID) AS Unique_Customers
FROM orders;

-- 4. Unique Countries
SELECT COUNT(DISTINCT Country) AS Total_Countries
FROM orders;

-- 5. Total Quantity Recorded
SELECT SUM(Quantity) AS Total_Quantity_Sold
FROM orders;

-- 6. Top 10 Countries by Clean Revenue
SELECT Country, ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM orders
WHERE InvoiceNo NOT LIKE 'C%'
AND Quantity > 0 AND UnitPrice > 0
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 7. Top 10 Products by Quantity Sold
SELECT Description, SUM(Quantity) AS Total_Quantity
FROM orders
WHERE Quantity > 0 AND UnitPrice > 0
AND Description IS NOT NULL
AND TRIM(Description) <> ''
GROUP BY Description
ORDER BY Total_Quantity DESC
LIMIT 10;

-- 8. Monthly Revenue
SELECT strftime('%Y-%m', InvoiceDate) AS Sales_Month,
       ROUND(SUM(Quantity * UnitPrice), 2) AS Monthly_Revenue
FROM orders
WHERE InvoiceNo NOT LIKE 'C%'
AND Quantity > 0 AND UnitPrice > 0
GROUP BY Sales_Month
ORDER BY Sales_Month;

-- 9. Top 10 Customers by Clean Revenue
SELECT CustomerID, ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM orders
WHERE CustomerID IS NOT NULL
AND TRIM(CustomerID) <> ''
AND InvoiceNo NOT LIKE 'C%'
AND Quantity > 0 AND UnitPrice > 0
GROUP BY CustomerID
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 10. Missing Product Descriptions
SELECT COUNT(*) AS Missing_Descriptions
FROM orders
WHERE Description IS NULL OR TRIM(Description) = '';

-- 11. Missing Customer IDs
SELECT COUNT(*) AS Missing_CustomerIDs
FROM orders
WHERE CustomerID IS NULL OR TRIM(CustomerID) = '';

-- 12. Cancelled Records
SELECT COUNT(*) AS Cancelled_Records
FROM orders
WHERE InvoiceNo LIKE 'C%';

-- 13. Negative Quantity Records
SELECT COUNT(*) AS Negative_Quantity_Records
FROM orders
WHERE Quantity < 0;

-- 14. Invalid Unit Prices
SELECT COUNT(*) AS Invalid_UnitPrices
FROM orders
WHERE UnitPrice <= 0;

-- 15. Duplicate Groups
SELECT COUNT(*) AS Duplicate_Groups
FROM (
    SELECT InvoiceNo, StockCode, Description, Quantity,
           InvoiceDate, UnitPrice, CustomerID, Country
    FROM orders
    GROUP BY InvoiceNo, StockCode, Description, Quantity,
             InvoiceDate, UnitPrice, CustomerID, Country
    HAVING COUNT(*) > 1
);

-- 16. Date Range
SELECT MIN(InvoiceDate) AS First_Date,
       MAX(InvoiceDate) AS Last_Date
FROM orders;

-- 17. Average Order Value
SELECT ROUND(AVG(Invoice_Total), 2) AS Average_Order_Value
FROM (
    SELECT InvoiceNo, SUM(Quantity * UnitPrice) AS Invoice_Total
    FROM orders
    WHERE InvoiceNo NOT LIKE 'C%'
    AND Quantity > 0 AND UnitPrice > 0
    GROUP BY InvoiceNo
);

-- 18. Top 10 Products by Clean Revenue
SELECT Description,
       ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM orders
WHERE InvoiceNo NOT LIKE 'C%'
AND Quantity > 0 AND UnitPrice > 0
AND Description IS NOT NULL
AND TRIM(Description) <> ''
AND UPPER(Description) NOT LIKE '%POSTAGE%'
AND UPPER(Description) NOT LIKE '%MANUAL%'
GROUP BY Description
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 19. Sales by Day of Week
SELECT
    CASE strftime('%w', InvoiceDate)
        WHEN '0' THEN 'Sunday'
        WHEN '1' THEN 'Monday'
        WHEN '2' THEN 'Tuesday'
        WHEN '3' THEN 'Wednesday'
        WHEN '4' THEN 'Thursday'
        WHEN '5' THEN 'Friday'
        WHEN '6' THEN 'Saturday'
    END AS Day_Name,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM orders
WHERE InvoiceNo NOT LIKE 'C%'
AND Quantity > 0 AND UnitPrice > 0
GROUP BY Day_Name
ORDER BY Total_Orders DESC;

-- 20. Sales by Hour
SELECT strftime('%H', InvoiceDate) AS Sales_Hour,
       COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM orders
WHERE InvoiceNo NOT LIKE 'C%'
AND Quantity > 0 AND UnitPrice > 0
GROUP BY Sales_Hour
ORDER BY Total_Orders DESC;

-- 21. Top 10 Repeat Customers
SELECT CustomerID,
       COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM orders
WHERE CustomerID IS NOT NULL
AND TRIM(CustomerID) <> ''
AND InvoiceNo NOT LIKE 'C%'
AND Quantity > 0 AND UnitPrice > 0
GROUP BY CustomerID
HAVING COUNT(DISTINCT InvoiceNo) > 10
ORDER BY Total_Orders DESC
LIMIT 10;

-- 22. Final Data Quality Summary
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN CustomerID IS NULL OR TRIM(CustomerID) = '' THEN 1 ELSE 0 END) AS Missing_CustomerIDs,
    SUM(CASE WHEN Description IS NULL OR TRIM(Description) = '' THEN 1 ELSE 0 END) AS Missing_Descriptions,
    SUM(CASE WHEN Quantity < 0 THEN 1 ELSE 0 END) AS Negative_Quantity_Records,
    SUM(CASE WHEN UnitPrice <= 0 THEN 1 ELSE 0 END) AS Invalid_UnitPrices,
    SUM(CASE WHEN InvoiceNo LIKE 'C%' THEN 1 ELSE 0 END) AS Cancelled_Records
FROM orders;
